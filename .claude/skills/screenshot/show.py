#!/usr/bin/env python3
"""Shows PNG images with the Kitty graphics protocol. In Rex they open in a
floating window over Claude Code's tab, one pane per image, which the user
moves, resizes and minimizes; the image follows the pane's size and q or Enter
closes it. Elsewhere (Ghostty) they are pinned to the top right of the terminal
Claude Code runs in, leaving its bottom rows free for a question box; with
--window in a new Ghostty window, closed with Enter. The shell of a tool call
has no terminal of its own, so a pinned image goes to the first ancestor
process that has one.

    show.py shot.png [more.png ...] [--window] [--keep-rows 20]
    show.py --clear      removes the images shown before

Each show first removes the images shown before, so at most one set stays
on the screen. Several images sit side by side, the first on the right.

The terminal reads the images from files (Kitty's t=f): a show is one small
write. Claude Code redraws the same terminal; megabytes of image data
written in pieces got mixed with its output, broke into text and landed in
the wrong place.
"""

import argparse
import base64
import fcntl
import json
import os
import shutil
import signal
import struct
import subprocess
import sys
import tempfile
import termios
import tty as ttymode


def terminal() -> str:
    pid = os.getppid()
    while pid > 1:
        ppid, tty = subprocess.check_output(["ps", "-o", "ppid=,tty=", "-p", str(pid)], text=True).split()
        if tty not in ("??", "-"):
            return "/dev/" + tty
        pid = int(ppid)
    raise SystemExit("no terminal found among the parent processes")


def size_of(tty) -> tuple[int, int, float]:
    """Rows, columns, and a cell's height over its width (2 if unknown)."""
    rows, cols, xpix, ypix = struct.unpack("HHHH", fcntl.ioctl(tty.fileno(), termios.TIOCGWINSZ, b"\0" * 8))
    aspect = (ypix / rows) / (xpix / cols) if xpix and ypix else 2.0
    return rows, cols, aspect


def pixels(path: str) -> tuple[int, int]:
    out = subprocess.check_output(["sips", "-g", "pixelWidth", "-g", "pixelHeight", path], text=True).split()
    return int(out[out.index("pixelWidth:") + 1]), int(out[out.index("pixelHeight:") + 1])


def clear(tty) -> None:
    """Deletes every image in the terminal, with its data (Kitty protocol)."""
    tty.write("\x1b_Ga=d,d=A,q=2\x1b\\")


CACHE = os.path.join(tempfile.gettempdir(), "alvyo-show")


def placed(path: str, cols: int, n: int) -> str:
    """The escape sequence that shows path, shrunk into a copy the terminal
    reads itself, cols wide, without moving the cursor."""
    os.makedirs(CACHE, exist_ok=True)
    copy = os.path.join(CACHE, f"{n}.png")
    subprocess.run(["sips", "-Z", "1400", path, "--out", copy], check=True, capture_output=True)
    name = base64.b64encode(copy.encode()).decode()
    return f"\x1b_Gf=100,t=f,a=T,c={cols},C=1,q=2;{name}\x1b\\"


def send(path: str, cols: int, tty, move_cursor: bool = True) -> None:
    # Large screenshots shrunk (sips, macOS): a smaller transfer, same look.
    with tempfile.TemporaryDirectory() as tmp:
        small = os.path.join(tmp, "shot.png")
        subprocess.run(["sips", "-Z", "1400", path, "--out", small], check=True, capture_output=True)
        data = base64.b64encode(open(small, "rb").read()).decode()
    chunks = [data[i : i + 4096] for i in range(0, len(data), 4096)]
    for i, chunk in enumerate(chunks):
        head = f"f=100,a=T,c={cols},q=2,{'' if move_cursor else 'C=1,'}" if i == 0 else ""
        tty.write(f"\x1b_G{head}m={int(i < len(chunks) - 1)};{chunk}\x1b\\")


def pinned(images: list[str], tty, keep_rows: int) -> None:
    """The images at the top right, side by side, at most keep_rows from the
    bottom and half the width; the cursor stays where Claude Code left it."""
    rows, cols, aspect = size_of(tty)
    height = max(5, rows - keep_rows - 1)
    width = max(10, cols // 2) // len(images)
    right = cols
    out = "\x1b_Ga=d,d=A,q=2\x1b\\\x1b7"  # the images before gone; save the cursor
    for n, path in enumerate(images):
        w, h = pixels(path)
        c = max(5, min(width, int(height * aspect * w / h)))
        right -= c
        out += f"\x1b[1;{right + 1}H" + placed(path, c, n)
        right -= 1
    # One write: nothing of Claude Code's comes between moving the cursor
    # and putting it back.
    tty.write(out + "\x1b8")
    tty.flush()


def fitting(path: str, size: os.terminal_size) -> int:
    """The columns that fit the image into a window of [size], a cell being
    about twice as high as wide."""
    w, h = pixels(path)
    return max(10, min(size.columns - 2, int((size.lines - 3) * 2 * w / h)))


def rex(*args: str) -> dict:
    return json.loads(subprocess.check_output(["rex", *args], text=True))


def rex_state() -> str:
    """The file with the panes shown for this Claude Code pane."""
    return os.path.join(CACHE, os.environ["REX_BLOCK"].replace(":", "-") + ".json")


def close_panes() -> None:
    """Closes the panes shown before, wherever the user has moved them."""
    try:
        with open(rex_state()) as f:
            blocks = json.load(f)
    except FileNotFoundError:
        return
    for block in blocks:
        # Fails for a pane the user has already closed.
        subprocess.run(["rex", "block", "close", block], capture_output=True)
    os.remove(rex_state())


def floating(images: list[str]) -> None:
    """The images side by side in a floating window at the top right, without
    taking the focus from Claude Code."""
    layout = None
    for n, path in enumerate(reversed(images), 1):
        command = [sys.executable, os.path.abspath(__file__), "--view", path]
        options = {"shell": "none", "command": command}
        pane = {"block": {"flavor": "com.superlogical.terminal.shell", "label": os.path.basename(path), "options": options}}
        layout = {"split": {"direction": "horizontal", "ratio": 1 / n, "before": pane, "after": layout}} if layout else pane
    me = rex("whoami", "--json")
    call = {"window_id": me["window_id"], "bounds": [0.45, 0.03, 0.53, 0.6], "layout": layout}
    shown = rex("api", "call", "-s", me["session_id"], "session.new_layer", json.dumps(call))
    os.makedirs(CACHE, exist_ok=True)
    with open(rex_state(), "w") as f:
        json.dump(shown["block_ids"], f)


def view(path: str) -> None:
    """Fills this terminal with the image, again after every resize."""
    w, h = pixels(path)
    name = base64.b64encode(path.encode()).decode()

    def draw(*_) -> None:
        rows, cols, aspect = size_of(sys.stdout)
        c = max(1, min(cols, int(rows * aspect * w / h)))
        os.write(1, f"\x1b[?25l\x1b_Ga=d,d=A,q=2\x1b\\\x1b[2J\x1b[H\x1b_Gf=100,t=f,a=T,c={c},C=1,q=2;{name}\x1b\\".encode())

    ttymode.setcbreak(0)
    signal.signal(signal.SIGWINCH, draw)
    draw()
    while os.read(0, 1) not in (b"q", b"\n", b""):
        pass


def main() -> None:
    p = argparse.ArgumentParser()
    p.add_argument("images", nargs="*")
    p.add_argument("--clear", action="store_true", help="remove the images shown before")
    p.add_argument("--window", action="store_true", help="in a new Ghostty window")
    p.add_argument("--keep-rows", type=int, default=20, help="rows left free below pinned images, for a question box")
    p.add_argument("--here", action="store_true", help=argparse.SUPPRESS)  # inside the new window
    p.add_argument("--view", help=argparse.SUPPRESS)  # inside a Rex pane
    a = p.parse_args()
    if a.view:
        view(a.view)
        return
    in_rex = "REX_BLOCK" in os.environ
    if a.clear and in_rex:
        close_panes()
        print("screenshot panes closed")
        return
    if a.clear:
        dev = terminal()
        with open(dev, "w") as tty:
            clear(tty)
        print(f"images removed on {dev}")
        return
    if not a.images:
        p.error("no images")
    images = [os.path.abspath(i) for i in a.images]
    if a.here:
        for path in images:
            print(os.path.basename(path))
            send(path, fitting(path, shutil.get_terminal_size()), sys.stdout)
            print()
        sys.stdout.flush()
        input("Enter closes the window ")
    elif a.window:
        cmd = [sys.executable, os.path.abspath(__file__), "--here", *images]
        subprocess.run(["open", "-na", "Ghostty.app", "--args", "--window-width=170", "--window-height=60", "-e", *cmd], check=True)
        print(f"shown in a new Ghostty window: {', '.join(images)}")
    elif in_rex:
        close_panes()
        floating(images)
        print(f"shown in a floating Rex window, left to right: {', '.join(images)}")
    else:
        dev = terminal()
        with open(dev, "w") as tty:
            pinned(images, tty, a.keep_rows)
        print(f"shown at the top right of {dev}: {', '.join(images)}")


if __name__ == "__main__":
    main()
