// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('de'), Locale('en'), Locale('fr'), Locale('it')];

  /// No description provided for @appTitle.
  ///
  /// In de, this message translates to:
  /// **'Alvyo'**
  String get appTitle;

  /// No description provided for @loginTitle.
  ///
  /// In de, this message translates to:
  /// **'Anmelden'**
  String get loginTitle;

  /// No description provided for @server.
  ///
  /// In de, this message translates to:
  /// **'Server'**
  String get server;

  /// No description provided for @login.
  ///
  /// In de, this message translates to:
  /// **'E-Mail oder Benutzername'**
  String get login;

  /// No description provided for @password.
  ///
  /// In de, this message translates to:
  /// **'Passwort'**
  String get password;

  /// No description provided for @loginSubmit.
  ///
  /// In de, this message translates to:
  /// **'Anmelden'**
  String get loginSubmit;

  /// No description provided for @loginInvalid.
  ///
  /// In de, this message translates to:
  /// **'E-Mail/Benutzername oder Passwort ist falsch.'**
  String get loginInvalid;

  /// No description provided for @errorGeneric.
  ///
  /// In de, this message translates to:
  /// **'Etwas ist schiefgelaufen. Bitte versuche es nochmals.'**
  String get errorGeneric;

  /// No description provided for @errorNotFound.
  ///
  /// In de, this message translates to:
  /// **'Das gibt es nicht (mehr): vielleicht gelöscht oder privat.'**
  String get errorNotFound;

  /// No description provided for @errorServer.
  ///
  /// In de, this message translates to:
  /// **'Der Server ist nicht erreichbar.'**
  String get errorServer;

  /// No description provided for @routesTitle.
  ///
  /// In de, this message translates to:
  /// **'Meine Routen'**
  String get routesTitle;

  /// No description provided for @routesEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Routen. Plane sie auf der Website.'**
  String get routesEmpty;

  /// No description provided for @logout.
  ///
  /// In de, this message translates to:
  /// **'Abmelden'**
  String get logout;

  /// No description provided for @loginUnverified.
  ///
  /// In de, this message translates to:
  /// **'Bestätige zuerst deine E-Mail-Adresse. Wir haben dir einen neuen Link geschickt.'**
  String get loginUnverified;

  /// No description provided for @appleContinue.
  ///
  /// In de, this message translates to:
  /// **'Mit Apple fortfahren'**
  String get appleContinue;

  /// No description provided for @googleContinue.
  ///
  /// In de, this message translates to:
  /// **'Mit Google fortfahren'**
  String get googleContinue;

  /// No description provided for @appleExists.
  ///
  /// In de, this message translates to:
  /// **'Es gibt schon ein Konto mit dieser E-Mail-Adresse. Melde dich mit deinem Passwort an und verbinde Apple auf der Website unter «Konto».'**
  String get appleExists;

  /// No description provided for @providerLogin.
  ///
  /// In de, this message translates to:
  /// **'Mit {provider} anmelden'**
  String providerLogin(String provider);

  /// No description provided for @providerExists.
  ///
  /// In de, this message translates to:
  /// **'Es gibt schon ein Konto mit dieser E-Mail-Adresse. Melde dich mit deinem Passwort an und verbinde den Anbieter auf der Website unter «Konto».'**
  String get providerExists;

  /// No description provided for @providerNoEmail.
  ///
  /// In de, this message translates to:
  /// **'Der Anbieter hat keine E-Mail-Adresse übermittelt. Registriere dich mit E-Mail und Passwort.'**
  String get providerNoEmail;

  /// No description provided for @providerBanned.
  ///
  /// In de, this message translates to:
  /// **'Dieses Konto ist gesperrt.'**
  String get providerBanned;

  /// No description provided for @providerFailed.
  ///
  /// In de, this message translates to:
  /// **'Die Anmeldung beim Anbieter hat nicht geklappt. Versuche es noch einmal.'**
  String get providerFailed;

  /// No description provided for @logoutOthers.
  ///
  /// In de, this message translates to:
  /// **'Auf allen anderen Geräten abmelden'**
  String get logoutOthers;

  /// No description provided for @logoutOthersDone.
  ///
  /// In de, this message translates to:
  /// **'Die anderen Geräte sind abgemeldet.'**
  String get logoutOthersDone;

  /// No description provided for @offlineSave.
  ///
  /// In de, this message translates to:
  /// **'Offline speichern'**
  String get offlineSave;

  /// No description provided for @offlineSaved.
  ///
  /// In de, this message translates to:
  /// **'Offline gespeichert – entfernen'**
  String get offlineSaved;

  /// No description provided for @offlinePreparing.
  ///
  /// In de, this message translates to:
  /// **'Die Offline-Karte wird vorbereitet …'**
  String get offlinePreparing;

  /// No description provided for @offlineDownloading.
  ///
  /// In de, this message translates to:
  /// **'Die Offline-Karte wird geladen …'**
  String get offlineDownloading;

  /// No description provided for @offlineOutdated.
  ///
  /// In de, this message translates to:
  /// **'Route geändert – Offline-Karte aktualisieren'**
  String get offlineOutdated;

  /// No description provided for @offlineFailed.
  ///
  /// In de, this message translates to:
  /// **'Die Offline-Karte konnte nicht gespeichert werden.'**
  String get offlineFailed;

  /// No description provided for @routesOffline.
  ///
  /// In de, this message translates to:
  /// **'Offline – nur gespeicherte Routen'**
  String get routesOffline;

  /// No description provided for @navStart.
  ///
  /// In de, this message translates to:
  /// **'Wanderung starten'**
  String get navStart;

  /// No description provided for @navResume.
  ///
  /// In de, this message translates to:
  /// **'Wanderung fortsetzen'**
  String get navResume;

  /// No description provided for @navDone.
  ///
  /// In de, this message translates to:
  /// **'Gegangen'**
  String get navDone;

  /// No description provided for @navRemaining.
  ///
  /// In de, this message translates to:
  /// **'Noch'**
  String get navRemaining;

  /// No description provided for @navElapsed.
  ///
  /// In de, this message translates to:
  /// **'Unterwegs'**
  String get navElapsed;

  /// No description provided for @navOffRoute.
  ///
  /// In de, this message translates to:
  /// **'{metres} m neben der Route'**
  String navOffRoute(int metres);

  /// No description provided for @navOffRouteTitle.
  ///
  /// In de, this message translates to:
  /// **'Nicht mehr auf der Route'**
  String get navOffRouteTitle;

  /// No description provided for @navArrived.
  ///
  /// In de, this message translates to:
  /// **'Ziel erreicht'**
  String get navArrived;

  /// No description provided for @navWaiting.
  ///
  /// In de, this message translates to:
  /// **'Warte auf GPS …'**
  String get navWaiting;

  /// No description provided for @navFinish.
  ///
  /// In de, this message translates to:
  /// **'Beenden'**
  String get navFinish;

  /// No description provided for @navFinishQuestion.
  ///
  /// In de, this message translates to:
  /// **'Wanderung beenden und die Aufzeichnung speichern?'**
  String get navFinishQuestion;

  /// No description provided for @navContinue.
  ///
  /// In de, this message translates to:
  /// **'Weitergehen'**
  String get navContinue;

  /// No description provided for @navPause.
  ///
  /// In de, this message translates to:
  /// **'Pause'**
  String get navPause;

  /// No description provided for @navUnpause.
  ///
  /// In de, this message translates to:
  /// **'Weiter'**
  String get navUnpause;

  /// No description provided for @navPaused.
  ///
  /// In de, this message translates to:
  /// **'Pausiert: Es wird nichts aufgezeichnet'**
  String get navPaused;

  /// No description provided for @navNoPermission.
  ///
  /// In de, this message translates to:
  /// **'Dafür braucht die App deinen Standort. Erlaube ihn in den Einstellungen.'**
  String get navNoPermission;

  /// No description provided for @gpsOff.
  ///
  /// In de, this message translates to:
  /// **'Der Standort ist ausgeschaltet: schalte ihn in den Einstellungen ein.'**
  String get gpsOff;

  /// No description provided for @recordSaveFailed.
  ///
  /// In de, this message translates to:
  /// **'Die Aufzeichnung kann nicht gespeichert werden. Ist der Speicher des Telefons voll?'**
  String get recordSaveFailed;

  /// No description provided for @navSaved.
  ///
  /// In de, this message translates to:
  /// **'Aufgezeichnet: {distance} in {duration}. Wird hochgeladen, sobald du online bist.'**
  String navSaved(String distance, String duration);

  /// No description provided for @navFollow.
  ///
  /// In de, this message translates to:
  /// **'Meiner Position folgen'**
  String get navFollow;

  /// No description provided for @navUploaded.
  ///
  /// In de, this message translates to:
  /// **'Gespeichert unter «Meine Routen»: {distance} in {duration}'**
  String navUploaded(String distance, String duration);

  /// No description provided for @routesHiked.
  ///
  /// In de, this message translates to:
  /// **'Gewandert am {date}'**
  String routesHiked(String date);

  /// No description provided for @watchTitle.
  ///
  /// In de, this message translates to:
  /// **'Von der Apple Watch'**
  String get watchTitle;

  /// No description provided for @watchTitleAndroid.
  ///
  /// In de, this message translates to:
  /// **'Von der Uhr'**
  String get watchTitleAndroid;

  /// No description provided for @watchHike.
  ///
  /// In de, this message translates to:
  /// **'Wanderung'**
  String get watchHike;

  /// No description provided for @watchWalk.
  ///
  /// In de, this message translates to:
  /// **'Spaziergang'**
  String get watchWalk;

  /// No description provided for @watchImport.
  ///
  /// In de, this message translates to:
  /// **'Importieren'**
  String get watchImport;

  /// No description provided for @watchImported.
  ///
  /// In de, this message translates to:
  /// **'Importiert – in «Meine Routen»'**
  String get watchImported;

  /// No description provided for @watchImportAgain.
  ///
  /// In de, this message translates to:
  /// **'Nochmals'**
  String get watchImportAgain;

  /// No description provided for @watchAgainTitle.
  ///
  /// In de, this message translates to:
  /// **'Schon importiert'**
  String get watchAgainTitle;

  /// No description provided for @watchAgainBody.
  ///
  /// In de, this message translates to:
  /// **'Nochmals als neue Route importieren? Die bisherige bleibt, wie sie ist.'**
  String get watchAgainBody;

  /// No description provided for @watchNoTrack.
  ///
  /// In de, this message translates to:
  /// **'Dieses Training hat keine GPS-Strecke.'**
  String get watchNoTrack;

  /// No description provided for @watchNoTrackAndroid.
  ///
  /// In de, this message translates to:
  /// **'Dieses Training hat keine GPS-Strecke, oder du hast sie nicht freigegeben.'**
  String get watchNoTrackAndroid;

  /// No description provided for @watchEmpty.
  ///
  /// In de, this message translates to:
  /// **'Keine Wanderungen der letzten 60 Tage in Apple Health. Zeichne sie auf der Apple Watch mit der App «Training» auf («Wandern» oder «Gehen» im Freien). Falls du den Zugriff nicht erlaubt hast: Einstellungen → Apps → Health → Datenzugriff & Geräte → Alvyo.'**
  String get watchEmpty;

  /// No description provided for @watchEmptyAndroid.
  ///
  /// In de, this message translates to:
  /// **'Keine Wanderungen der letzten 60 Tage in Health Connect. Zeichne sie mit deiner Uhr auf («Wandern» oder «Gehen») und lass ihre App mit Health Connect teilen. Falls du den Zugriff nicht erlaubt hast: Einstellungen → Health Connect → App-Berechtigungen → Alvyo.'**
  String get watchEmptyAndroid;

  /// No description provided for @watchUnavailable.
  ///
  /// In de, this message translates to:
  /// **'Apple Health ist auf diesem Gerät nicht verfügbar.'**
  String get watchUnavailable;

  /// No description provided for @watchUnavailableAndroid.
  ///
  /// In de, this message translates to:
  /// **'Health Connect ist auf diesem Gerät nicht verfügbar. Ab Android 14 gehört es zum System, davor gibt es die App «Health Connect» im Play Store.'**
  String get watchUnavailableAndroid;

  /// No description provided for @watchOutside.
  ///
  /// In de, this message translates to:
  /// **'Nicht importiert: {reason}'**
  String watchOutside(String reason);

  /// No description provided for @watchReasonOutside.
  ///
  /// In de, this message translates to:
  /// **'sie führt mehr als 15 km über die Grenze der Schweiz und Liechtensteins.'**
  String get watchReasonOutside;

  /// No description provided for @watchReasonShort.
  ///
  /// In de, this message translates to:
  /// **'sie ist zu kurz.'**
  String get watchReasonShort;

  /// No description provided for @turnSharpLeft.
  ///
  /// In de, this message translates to:
  /// **'Scharf links abbiegen'**
  String get turnSharpLeft;

  /// No description provided for @turnLeft.
  ///
  /// In de, this message translates to:
  /// **'Links abbiegen'**
  String get turnLeft;

  /// No description provided for @turnSlightLeft.
  ///
  /// In de, this message translates to:
  /// **'Leicht links abbiegen'**
  String get turnSlightLeft;

  /// No description provided for @turnKeepLeft.
  ///
  /// In de, this message translates to:
  /// **'Links halten'**
  String get turnKeepLeft;

  /// No description provided for @turnUTurn.
  ///
  /// In de, this message translates to:
  /// **'Umkehren'**
  String get turnUTurn;

  /// No description provided for @turnSlightRight.
  ///
  /// In de, this message translates to:
  /// **'Leicht rechts abbiegen'**
  String get turnSlightRight;

  /// No description provided for @turnRight.
  ///
  /// In de, this message translates to:
  /// **'Rechts abbiegen'**
  String get turnRight;

  /// No description provided for @turnSharpRight.
  ///
  /// In de, this message translates to:
  /// **'Scharf rechts abbiegen'**
  String get turnSharpRight;

  /// No description provided for @turnKeepRight.
  ///
  /// In de, this message translates to:
  /// **'Rechts halten'**
  String get turnKeepRight;

  /// Said about 100 m before a turn; {turn} is one of the turn texts, starting lower case.
  ///
  /// In de, this message translates to:
  /// **'In {metres} Metern {turn}'**
  String turnIn(int metres, String turn);

  /// No description provided for @navVoiceOn.
  ///
  /// In de, this message translates to:
  /// **'Ansagen einschalten'**
  String get navVoiceOn;

  /// No description provided for @navVoiceOff.
  ///
  /// In de, this message translates to:
  /// **'Ansagen ausschalten'**
  String get navVoiceOff;

  /// No description provided for @journeysTitle.
  ///
  /// In de, this message translates to:
  /// **'Etappentouren'**
  String get journeysTitle;

  /// No description provided for @journeysEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Etappentouren. Plane sie auf der Website.'**
  String get journeysEmpty;

  /// No description provided for @journeysOffline.
  ///
  /// In de, this message translates to:
  /// **'Offline – nur gespeicherte Etappentouren'**
  String get journeysOffline;

  /// No description provided for @journeyStagesCount.
  ///
  /// In de, this message translates to:
  /// **'{done} von {total} Etappen'**
  String journeyStagesCount(int done, int total);

  /// No description provided for @journeyStage.
  ///
  /// In de, this message translates to:
  /// **'Etappe {n}'**
  String journeyStage(int n);

  /// No description provided for @journeyNoRoute.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Route'**
  String get journeyNoRoute;

  /// No description provided for @statusDone.
  ///
  /// In de, this message translates to:
  /// **'Gewandert'**
  String get statusDone;

  /// No description provided for @statusSkipped.
  ///
  /// In de, this message translates to:
  /// **'Ausgelassen'**
  String get statusSkipped;

  /// No description provided for @gapWarning.
  ///
  /// In de, this message translates to:
  /// **'{distance} Abstand zum Ende der vorherigen Etappe'**
  String gapWarning(String distance);

  /// {how} is transferPt, transferCablecar or transferOther.
  ///
  /// In de, this message translates to:
  /// **'Überbrückt mit {how}'**
  String gapTransfer(String how);

  /// No description provided for @transferPt.
  ///
  /// In de, this message translates to:
  /// **'öffentlichem Verkehr'**
  String get transferPt;

  /// No description provided for @transferCablecar.
  ///
  /// In de, this message translates to:
  /// **'Seilbahn'**
  String get transferCablecar;

  /// No description provided for @transferOther.
  ///
  /// In de, this message translates to:
  /// **'anders'**
  String get transferOther;

  /// No description provided for @stageAccommodation.
  ///
  /// In de, this message translates to:
  /// **'Unterkunft: {name}'**
  String stageAccommodation(String name);

  /// No description provided for @stageBooked.
  ///
  /// In de, this message translates to:
  /// **'gebucht'**
  String get stageBooked;

  /// No description provided for @journeySaveAll.
  ///
  /// In de, this message translates to:
  /// **'Alle Etappen offline speichern'**
  String get journeySaveAll;

  /// No description provided for @journeySaving.
  ///
  /// In de, this message translates to:
  /// **'Etappe {n} von {total} wird gespeichert …'**
  String journeySaving(int n, int total);

  /// No description provided for @journeySaved.
  ///
  /// In de, this message translates to:
  /// **'Alle Etappen offline gespeichert'**
  String get journeySaved;

  /// No description provided for @navSwitchQuestion.
  ///
  /// In de, this message translates to:
  /// **'Du zeichnest gerade «{title}» auf. Diese Wanderung beenden und hier eine neue beginnen? Die bisherige Aufzeichnung bleibt gespeichert.'**
  String navSwitchQuestion(String title);

  /// No description provided for @navSwitch.
  ///
  /// In de, this message translates to:
  /// **'Beenden und hier beginnen'**
  String get navSwitch;

  /// No description provided for @cancel.
  ///
  /// In de, this message translates to:
  /// **'Abbrechen'**
  String get cancel;

  /// A label and its value; French puts a space before the colon
  ///
  /// In de, this message translates to:
  /// **'{label}: {value}'**
  String labelled(String label, String value);

  /// No description provided for @elevationSummary.
  ///
  /// In de, this message translates to:
  /// **'Höhenprofil: {length}, von {low} bis {high}'**
  String elevationSummary(String length, String low, String high);

  /// No description provided for @stageMarkDone.
  ///
  /// In de, this message translates to:
  /// **'Als gewandert markieren'**
  String get stageMarkDone;

  /// No description provided for @stageMarkPlanned.
  ///
  /// In de, this message translates to:
  /// **'Wieder als geplant markieren'**
  String get stageMarkPlanned;

  /// No description provided for @navMarkStageDone.
  ///
  /// In de, this message translates to:
  /// **'Etappe als gewandert markieren'**
  String get navMarkStageDone;

  /// No description provided for @stageConflict.
  ///
  /// In de, this message translates to:
  /// **'Jemand hat die Etappe inzwischen geändert. Hier ist der neue Stand.'**
  String get stageConflict;

  /// No description provided for @stageMarkedDone.
  ///
  /// In de, this message translates to:
  /// **'Etappe als gewandert markiert'**
  String get stageMarkedDone;

  /// No description provided for @areasAsOf.
  ///
  /// In de, this message translates to:
  /// **'Stand {date}: geo.admin antwortet gerade nicht, Neueres fehlt vielleicht.'**
  String areasAsOf(String date);

  /// No description provided for @areasTitle.
  ///
  /// In de, this message translates to:
  /// **'Schutzgebiete auf dem Weg'**
  String get areasTitle;

  /// No description provided for @areasWildlifeRest.
  ///
  /// In de, this message translates to:
  /// **'Wildruhezone'**
  String get areasWildlifeRest;

  /// No description provided for @areasHuntingReserve.
  ///
  /// In de, this message translates to:
  /// **'Eidg. Jagdbanngebiet'**
  String get areasHuntingReserve;

  /// No description provided for @areasBinding.
  ///
  /// In de, this message translates to:
  /// **'verbindlich'**
  String get areasBinding;

  /// No description provided for @areasRecommended.
  ///
  /// In de, this message translates to:
  /// **'empfohlen'**
  String get areasRecommended;

  /// No description provided for @areasPeriod.
  ///
  /// In de, this message translates to:
  /// **'{from} bis {to}'**
  String areasPeriod(String from, String to);

  /// No description provided for @areasStages.
  ///
  /// In de, this message translates to:
  /// **'Etappe {list}'**
  String areasStages(String list);

  /// No description provided for @liveSharedUntil.
  ///
  /// In de, this message translates to:
  /// **'Standort geteilt · Ende geplant um {time}'**
  String liveSharedUntil(String time);

  /// No description provided for @liveLater.
  ///
  /// In de, this message translates to:
  /// **'Später'**
  String get liveLater;

  /// No description provided for @liveLaterFailed.
  ///
  /// In de, this message translates to:
  /// **'Ohne Verbindung geht das nicht. Versuche es gleich noch einmal.'**
  String get liveLaterFailed;

  /// No description provided for @liveShareTitle.
  ///
  /// In de, this message translates to:
  /// **'Standort teilen'**
  String get liveShareTitle;

  /// No description provided for @liveShareIntro.
  ///
  /// In de, this message translates to:
  /// **'Die gewählten Kontakte bekommen einen Link mit deinem Standort. Ist die Wanderung 30 Minuten nach dem geplanten Ende nicht beendet, bekommen sie eine E-Mail mit dem letzten Standort.'**
  String get liveShareIntro;

  /// No description provided for @liveShareEnd.
  ///
  /// In de, this message translates to:
  /// **'Geplantes Ende'**
  String get liveShareEnd;

  /// No description provided for @liveShareStart.
  ///
  /// In de, this message translates to:
  /// **'Teilen und losgehen'**
  String get liveShareStart;

  /// No description provided for @liveShareSkip.
  ///
  /// In de, this message translates to:
  /// **'Ohne Teilen'**
  String get liveShareSkip;

  /// No description provided for @liveShareFailed.
  ///
  /// In de, this message translates to:
  /// **'Das Teilen hat nicht geklappt; die Wanderung wird trotzdem aufgezeichnet.'**
  String get liveShareFailed;

  /// No description provided for @liveNoContacts.
  ///
  /// In de, this message translates to:
  /// **'Kontakte zum Teilen legst du auf der Website unter «Konto» an.'**
  String get liveNoContacts;

  /// No description provided for @navRecord.
  ///
  /// In de, this message translates to:
  /// **'Aufzeichnen'**
  String get navRecord;

  /// No description provided for @navProfile.
  ///
  /// In de, this message translates to:
  /// **'Profil'**
  String get navProfile;

  /// No description provided for @mapLayers.
  ///
  /// In de, this message translates to:
  /// **'Karten'**
  String get mapLayers;

  /// No description provided for @mapMyLocation.
  ///
  /// In de, this message translates to:
  /// **'Mein Standort'**
  String get mapMyLocation;

  /// No description provided for @mapNorth.
  ///
  /// In de, this message translates to:
  /// **'Nach Norden ausrichten'**
  String get mapNorth;

  /// No description provided for @map3dOn.
  ///
  /// In de, this message translates to:
  /// **'Gelände in 3D zeigen'**
  String get map3dOn;

  /// No description provided for @map3dOff.
  ///
  /// In de, this message translates to:
  /// **'Gelände flach zeigen'**
  String get map3dOff;

  /// No description provided for @mapHuts.
  ///
  /// In de, this message translates to:
  /// **'Hütten'**
  String get mapHuts;

  /// No description provided for @mapLodging.
  ///
  /// In de, this message translates to:
  /// **'Hotels und Campingplätze'**
  String get mapLodging;

  /// No description provided for @placeHut.
  ///
  /// In de, this message translates to:
  /// **'Hütte'**
  String get placeHut;

  /// No description provided for @placeHotel.
  ///
  /// In de, this message translates to:
  /// **'Unterkunft'**
  String get placeHotel;

  /// No description provided for @placeCampsite.
  ///
  /// In de, this message translates to:
  /// **'Camping'**
  String get placeCampsite;

  /// No description provided for @placeWildernessHut.
  ///
  /// In de, this message translates to:
  /// **'Unbewartete Hütte'**
  String get placeWildernessHut;

  /// No description provided for @placePtStop.
  ///
  /// In de, this message translates to:
  /// **'ÖV-Haltestelle'**
  String get placePtStop;

  /// No description provided for @placeAddress.
  ///
  /// In de, this message translates to:
  /// **'Adresse'**
  String get placeAddress;

  /// No description provided for @placeWebsite.
  ///
  /// In de, this message translates to:
  /// **'Website'**
  String get placeWebsite;

  /// No description provided for @placeSearch.
  ///
  /// In de, this message translates to:
  /// **'Ort suchen …'**
  String get placeSearch;

  /// No description provided for @placeNothingFound.
  ///
  /// In de, this message translates to:
  /// **'Nichts gefunden.'**
  String get placeNothingFound;

  /// No description provided for @plannerTitle.
  ///
  /// In de, this message translates to:
  /// **'Route planen'**
  String get plannerTitle;

  /// No description provided for @plannerHint.
  ///
  /// In de, this message translates to:
  /// **'Suche Start und Ziel oder tippe auf die Karte.'**
  String get plannerHint;

  /// No description provided for @plannerProfileHike.
  ///
  /// In de, this message translates to:
  /// **'Wandern (bis T3)'**
  String get plannerProfileHike;

  /// No description provided for @plannerProfileAlpine.
  ///
  /// In de, this message translates to:
  /// **'Alpinwandern (bis T6)'**
  String get plannerProfileAlpine;

  /// No description provided for @plannerPointMap.
  ///
  /// In de, this message translates to:
  /// **'Punkt auf der Karte'**
  String get plannerPointMap;

  /// No description provided for @plannerUp.
  ///
  /// In de, this message translates to:
  /// **'Nach oben'**
  String get plannerUp;

  /// No description provided for @plannerDown.
  ///
  /// In de, this message translates to:
  /// **'Nach unten'**
  String get plannerDown;

  /// No description provided for @plannerRemove.
  ///
  /// In de, this message translates to:
  /// **'Entfernen'**
  String get plannerRemove;

  /// No description provided for @plannerSearchStart.
  ///
  /// In de, this message translates to:
  /// **'Start suchen …'**
  String get plannerSearchStart;

  /// No description provided for @plannerSearchEnd.
  ///
  /// In de, this message translates to:
  /// **'Ziel suchen …'**
  String get plannerSearchEnd;

  /// No description provided for @plannerSearchMore.
  ///
  /// In de, this message translates to:
  /// **'Weiteres Ziel suchen …'**
  String get plannerSearchMore;

  /// No description provided for @plannerLegNoPath.
  ///
  /// In de, this message translates to:
  /// **'Kein Weg in der Nähe. Entferne den Punkt oder setze einen anderen.'**
  String get plannerLegNoPath;

  /// No description provided for @plannerLegFailed.
  ///
  /// In de, this message translates to:
  /// **'Dieser Abschnitt konnte nicht berechnet werden.'**
  String get plannerLegFailed;

  /// No description provided for @plannerRetry.
  ///
  /// In de, this message translates to:
  /// **'Nochmals versuchen'**
  String get plannerRetry;

  /// No description provided for @plannerAddPlace.
  ///
  /// In de, this message translates to:
  /// **'Als Routenpunkt hinzufügen'**
  String get plannerAddPlace;

  /// No description provided for @plannerSave.
  ///
  /// In de, this message translates to:
  /// **'Route speichern'**
  String get plannerSave;

  /// No description provided for @plannerRouteTitle.
  ///
  /// In de, this message translates to:
  /// **'Titel'**
  String get plannerRouteTitle;

  /// No description provided for @plannerSaveConfirm.
  ///
  /// In de, this message translates to:
  /// **'Speichern'**
  String get plannerSaveConfirm;

  /// No description provided for @plannerSaveFailed.
  ///
  /// In de, this message translates to:
  /// **'Speichern fehlgeschlagen.'**
  String get plannerSaveFailed;

  /// No description provided for @discoverAction.
  ///
  /// In de, this message translates to:
  /// **'Entdecken'**
  String get discoverAction;

  /// No description provided for @discoverTitle.
  ///
  /// In de, this message translates to:
  /// **'Touren entdecken'**
  String get discoverTitle;

  /// No description provided for @discoverKindAll.
  ///
  /// In de, this message translates to:
  /// **'Routen und Etappentouren'**
  String get discoverKindAll;

  /// No description provided for @discoverKindRoute.
  ///
  /// In de, this message translates to:
  /// **'Nur Routen'**
  String get discoverKindRoute;

  /// No description provided for @discoverKindJourney.
  ///
  /// In de, this message translates to:
  /// **'Nur Etappentouren'**
  String get discoverKindJourney;

  /// No description provided for @discoverSacAny.
  ///
  /// In de, this message translates to:
  /// **'Jede Schwierigkeit'**
  String get discoverSacAny;

  /// {grade}: a SAC hiking grade, e.g. T3.
  ///
  /// In de, this message translates to:
  /// **'bis {grade}'**
  String discoverSacMax(String grade);

  /// No description provided for @discoverDurationAny.
  ///
  /// In de, this message translates to:
  /// **'Jede Wanderzeit'**
  String get discoverDurationAny;

  /// No description provided for @discoverDurationShort.
  ///
  /// In de, this message translates to:
  /// **'bis 2 h'**
  String get discoverDurationShort;

  /// No description provided for @discoverDurationMedium.
  ///
  /// In de, this message translates to:
  /// **'2–4 h'**
  String get discoverDurationMedium;

  /// No description provided for @discoverDurationLong.
  ///
  /// In de, this message translates to:
  /// **'4–6 h'**
  String get discoverDurationLong;

  /// No description provided for @discoverDurationXlong.
  ///
  /// In de, this message translates to:
  /// **'über 6 h'**
  String get discoverDurationXlong;

  /// No description provided for @discoverDurationHint.
  ///
  /// In de, this message translates to:
  /// **'Bei Etappentouren zählt die längste Etappe.'**
  String get discoverDurationHint;

  /// No description provided for @discoverRoute.
  ///
  /// In de, this message translates to:
  /// **'Route'**
  String get discoverRoute;

  /// No description provided for @discoverJourney.
  ///
  /// In de, this message translates to:
  /// **'Etappentour'**
  String get discoverJourney;

  /// The owner's username.
  ///
  /// In de, this message translates to:
  /// **'von {user}'**
  String discoverBy(String user);

  /// No description provided for @discoverStages.
  ///
  /// In de, this message translates to:
  /// **'{n, plural, =1{1 Etappe} other{{n} Etappen}}'**
  String discoverStages(int n);

  /// {time}: the hiking time of the longest stage.
  ///
  /// In de, this message translates to:
  /// **'längste {time}'**
  String discoverLongest(String time);

  /// No description provided for @discoverEmpty.
  ///
  /// In de, this message translates to:
  /// **'Hier gibt es noch keine öffentlichen Touren. Verschiebe die Karte oder lockere die Filter.'**
  String get discoverEmpty;

  /// No description provided for @discoverMore.
  ///
  /// In de, this message translates to:
  /// **'Es gibt weitere Touren – zoome hinein oder filtere genauer.'**
  String get discoverMore;

  /// No description provided for @discoverFailed.
  ///
  /// In de, this message translates to:
  /// **'Die Suche hat nicht geklappt. Versuche es gleich noch einmal.'**
  String get discoverFailed;

  /// No description provided for @discoverOffline.
  ///
  /// In de, this message translates to:
  /// **'Du bist offline. Zum Entdecken braucht es eine Verbindung.'**
  String get discoverOffline;

  /// No description provided for @discoverRetry.
  ///
  /// In de, this message translates to:
  /// **'Nochmals versuchen'**
  String get discoverRetry;

  /// No description provided for @jplanTitle.
  ///
  /// In de, this message translates to:
  /// **'Etappentour planen'**
  String get jplanTitle;

  /// No description provided for @jplanIntro.
  ///
  /// In de, this message translates to:
  /// **'Wähle Start und Ziel – Alvyo teilt den Weg in Tage, die bei einer Hütte, einem Hotel, einem Campingplatz oder einer Haltestelle für die Heimreise enden.'**
  String get jplanIntro;

  /// No description provided for @jplanMapHint.
  ///
  /// In de, this message translates to:
  /// **'Tippe auf die Karte, um einen Punkt zu setzen, oder suche einen Ort.'**
  String get jplanMapHint;

  /// No description provided for @jplanPointMap.
  ///
  /// In de, this message translates to:
  /// **'Punkt auf der Karte'**
  String get jplanPointMap;

  /// No description provided for @jplanPointRemove.
  ///
  /// In de, this message translates to:
  /// **'Entfernen'**
  String get jplanPointRemove;

  /// No description provided for @jplanSearchStart.
  ///
  /// In de, this message translates to:
  /// **'Start suchen …'**
  String get jplanSearchStart;

  /// No description provided for @jplanSearchEnd.
  ///
  /// In de, this message translates to:
  /// **'Ziel suchen …'**
  String get jplanSearchEnd;

  /// No description provided for @jplanSearchMore.
  ///
  /// In de, this message translates to:
  /// **'Weiteres Ziel suchen …'**
  String get jplanSearchMore;

  /// No description provided for @jplanBy.
  ///
  /// In de, this message translates to:
  /// **'Aufteilen nach'**
  String get jplanBy;

  /// No description provided for @jplanByDays.
  ///
  /// In de, this message translates to:
  /// **'Anzahl Tage'**
  String get jplanByDays;

  /// No description provided for @jplanByHours.
  ///
  /// In de, this message translates to:
  /// **'Stunden pro Tag'**
  String get jplanByHours;

  /// No description provided for @jplanDays.
  ///
  /// In de, this message translates to:
  /// **'Tage'**
  String get jplanDays;

  /// No description provided for @jplanHoursMin.
  ///
  /// In de, this message translates to:
  /// **'Mindestens Stunden pro Tag'**
  String get jplanHoursMin;

  /// No description provided for @jplanHoursMax.
  ///
  /// In de, this message translates to:
  /// **'Höchstens Stunden pro Tag'**
  String get jplanHoursMax;

  /// No description provided for @jplanMax.
  ///
  /// In de, this message translates to:
  /// **'Höchstens (h pro Tag, leer: etwas mehr)'**
  String get jplanMax;

  /// No description provided for @jplanKinds.
  ///
  /// In de, this message translates to:
  /// **'Übernachten am liebsten in'**
  String get jplanKinds;

  /// No description provided for @jplanKindHut.
  ///
  /// In de, this message translates to:
  /// **'Hütten'**
  String get jplanKindHut;

  /// No description provided for @jplanKindHotel.
  ///
  /// In de, this message translates to:
  /// **'Hotels und Gasthäusern'**
  String get jplanKindHotel;

  /// No description provided for @jplanKindCampsite.
  ///
  /// In de, this message translates to:
  /// **'Campingplätzen'**
  String get jplanKindCampsite;

  /// No description provided for @jplanKindPtStop.
  ///
  /// In de, this message translates to:
  /// **'Haltestelle (Heimreise)'**
  String get jplanKindPtStop;

  /// No description provided for @jplanProfile.
  ///
  /// In de, this message translates to:
  /// **'Profil'**
  String get jplanProfile;

  /// No description provided for @jplanProfileHike.
  ///
  /// In de, this message translates to:
  /// **'Wandern (bis T3)'**
  String get jplanProfileHike;

  /// No description provided for @jplanProfileAlpine.
  ///
  /// In de, this message translates to:
  /// **'Alpinwandern (bis T6)'**
  String get jplanProfileAlpine;

  /// No description provided for @jplanSubmit.
  ///
  /// In de, this message translates to:
  /// **'Etappen vorschlagen'**
  String get jplanSubmit;

  /// No description provided for @jplanSuggest.
  ///
  /// In de, this message translates to:
  /// **'Mehrere Wege vorschlagen'**
  String get jplanSuggest;

  /// No description provided for @jplanRunning.
  ///
  /// In de, this message translates to:
  /// **'Wird geplant …'**
  String get jplanRunning;

  /// No description provided for @jplanDay.
  ///
  /// In de, this message translates to:
  /// **'Tag {n}'**
  String jplanDay(int n);

  /// No description provided for @jplanToEnd.
  ///
  /// In de, this message translates to:
  /// **'bis zum Ziel'**
  String get jplanToEnd;

  /// No description provided for @jplanEarlier.
  ///
  /// In de, this message translates to:
  /// **'Früher: {place}'**
  String jplanEarlier(String place);

  /// No description provided for @jplanLater.
  ///
  /// In de, this message translates to:
  /// **'Später: {place}'**
  String jplanLater(String place);

  /// No description provided for @jplanOverMax.
  ///
  /// In de, this message translates to:
  /// **'Länger als gewünscht: vorher gibt es keinen Ort zum Übernachten.'**
  String get jplanOverMax;

  /// No description provided for @jplanUnderMin.
  ///
  /// In de, this message translates to:
  /// **'Kürzer als gewünscht: anders lassen sich die Tage mit den Orten zum Übernachten nicht einteilen.'**
  String get jplanUnderMin;

  /// No description provided for @jplanHutHint.
  ///
  /// In de, this message translates to:
  /// **'Ob die Hütte offen ist und ob du reservieren musst, weiss OpenStreetMap selten – prüfe es vorher.'**
  String get jplanHutHint;

  /// No description provided for @jplanWebsite.
  ///
  /// In de, this message translates to:
  /// **'Website'**
  String get jplanWebsite;

  /// No description provided for @jplanFailed.
  ///
  /// In de, this message translates to:
  /// **'Die Planung hat nicht geklappt. Versuche es gleich noch einmal.'**
  String get jplanFailed;

  /// No description provided for @jplanNoPath.
  ///
  /// In de, this message translates to:
  /// **'Zwischen diesen Punkten gibt es mit diesem Profil keinen Weg.'**
  String get jplanNoPath;

  /// No description provided for @jplanSummary.
  ///
  /// In de, this message translates to:
  /// **'{days, plural, =1{1 Tag} other{{days} Tage}} · {distance}'**
  String jplanSummary(int days, String distance);

  /// No description provided for @jplanWays.
  ///
  /// In de, this message translates to:
  /// **'Wege'**
  String get jplanWays;

  /// No description provided for @jplanWay.
  ///
  /// In de, this message translates to:
  /// **'Weg {n}'**
  String jplanWay(int n);

  /// No description provided for @jplanWayDirect.
  ///
  /// In de, this message translates to:
  /// **'Weg {n}: direkt'**
  String jplanWayDirect(int n);

  /// No description provided for @jplanWayVia.
  ///
  /// In de, this message translates to:
  /// **'Weg {n}: über {place}'**
  String jplanWayVia(int n, String place);

  /// No description provided for @jplanWaysHint.
  ///
  /// In de, this message translates to:
  /// **'Wo zwei Wege am gleichen Ort übernachten, kannst du dort von einem auf den anderen wechseln.'**
  String get jplanWaysHint;

  /// No description provided for @jplanSwitch.
  ///
  /// In de, this message translates to:
  /// **'Ab hier weiter auf Weg {n}'**
  String jplanSwitch(int n);

  /// No description provided for @jplanTitleField.
  ///
  /// In de, this message translates to:
  /// **'Titel'**
  String get jplanTitleField;

  /// No description provided for @jplanCreate.
  ///
  /// In de, this message translates to:
  /// **'Etappentour erstellen'**
  String get jplanCreate;

  /// No description provided for @delete.
  ///
  /// In de, this message translates to:
  /// **'Löschen'**
  String get delete;

  /// No description provided for @routeDeleteConfirm.
  ///
  /// In de, this message translates to:
  /// **'Route löschen? Das lässt sich nicht rückgängig machen.'**
  String get routeDeleteConfirm;

  /// No description provided for @journeyDeleteConfirm.
  ///
  /// In de, this message translates to:
  /// **'Etappentour mit allen Etappen und Routen löschen? Das lässt sich nicht rückgängig machen.'**
  String get journeyDeleteConfirm;

  /// No description provided for @jplanTooLong.
  ///
  /// In de, this message translates to:
  /// **'Mit höchstens {hours} h pro Tag geht das nicht: dafür braucht es mindestens {days} Tage.'**
  String jplanTooLong(String hours, int days);

  /// No description provided for @jplanTooLongNone.
  ///
  /// In de, this message translates to:
  /// **'Mit höchstens {hours} h pro Tag geht das nicht: unterwegs gibt es zu wenige Orte zum Übernachten.'**
  String jplanTooLongNone(String hours);

  /// No description provided for @jplanPlanIn.
  ///
  /// In de, this message translates to:
  /// **'In {days} Tagen planen'**
  String jplanPlanIn(int days);

  /// No description provided for @navFeed.
  ///
  /// In de, this message translates to:
  /// **'Neuigkeiten'**
  String get navFeed;

  /// No description provided for @settingsTitle.
  ///
  /// In de, this message translates to:
  /// **'Einstellungen'**
  String get settingsTitle;

  /// No description provided for @themeTitle.
  ///
  /// In de, this message translates to:
  /// **'Darstellung'**
  String get themeTitle;

  /// No description provided for @themeSystem.
  ///
  /// In de, this message translates to:
  /// **'Automatisch'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In de, this message translates to:
  /// **'Hell'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In de, this message translates to:
  /// **'Dunkel'**
  String get themeDark;

  /// No description provided for @languageTitle.
  ///
  /// In de, this message translates to:
  /// **'Sprache'**
  String get languageTitle;

  /// No description provided for @profileMine.
  ///
  /// In de, this message translates to:
  /// **'Mein Profil'**
  String get profileMine;

  /// No description provided for @accountAvatarChange.
  ///
  /// In de, this message translates to:
  /// **'Profilbild ändern'**
  String get accountAvatarChange;

  /// No description provided for @accountAvatarRemove.
  ///
  /// In de, this message translates to:
  /// **'Profilbild entfernen'**
  String get accountAvatarRemove;

  /// No description provided for @accountNotifications.
  ///
  /// In de, this message translates to:
  /// **'Benachrichtigungen per E-Mail'**
  String get accountNotifications;

  /// No description provided for @accountNotifyComments.
  ///
  /// In de, this message translates to:
  /// **'Wenn jemand meine Routen und Etappentouren kommentiert'**
  String get accountNotifyComments;

  /// No description provided for @accountNotifyFollows.
  ///
  /// In de, this message translates to:
  /// **'Wenn mir jemand folgt'**
  String get accountNotifyFollows;

  /// No description provided for @accountPace.
  ///
  /// In de, this message translates to:
  /// **'Dein Tempo'**
  String get accountPace;

  /// No description provided for @accountPaceHint.
  ///
  /// In de, this message translates to:
  /// **'Wanderzeiten in Prozent der Zeiten auf den gelben Wegweisern: unter 100 % bist du schneller, darüber langsamer.'**
  String get accountPaceHint;

  /// No description provided for @accountPaceSignposts.
  ///
  /// In de, this message translates to:
  /// **'100 % – wie die Wegweiser'**
  String get accountPaceSignposts;

  /// No description provided for @contactsTitle.
  ///
  /// In de, this message translates to:
  /// **'Kontakte für geteilte Wanderungen'**
  String get contactsTitle;

  /// No description provided for @contactsIntro.
  ///
  /// In de, this message translates to:
  /// **'Starte in der App eine Wanderung, kannst du ausgewählten Kontakten deinen Standort zeigen. Ist die Wanderung 30 Minuten nach dem geplanten Ende nicht beendet, bekommen sie eine E-Mail mit dem letzten Standort.'**
  String get contactsIntro;

  /// No description provided for @contactsName.
  ///
  /// In de, this message translates to:
  /// **'Name'**
  String get contactsName;

  /// No description provided for @contactsEmail.
  ///
  /// In de, this message translates to:
  /// **'E-Mail'**
  String get contactsEmail;

  /// No description provided for @contactsAdd.
  ///
  /// In de, this message translates to:
  /// **'Hinzufügen'**
  String get contactsAdd;

  /// No description provided for @contactsRemove.
  ///
  /// In de, this message translates to:
  /// **'Entfernen'**
  String get contactsRemove;

  /// No description provided for @contactsDuplicate.
  ///
  /// In de, this message translates to:
  /// **'Diese Adresse ist schon ein Kontakt.'**
  String get contactsDuplicate;

  /// No description provided for @contactsFull.
  ///
  /// In de, this message translates to:
  /// **'Höchstens 10 Kontakte.'**
  String get contactsFull;

  /// No description provided for @blockedTitle.
  ///
  /// In de, this message translates to:
  /// **'Blockierte Personen'**
  String get blockedTitle;

  /// No description provided for @blockedEmpty.
  ///
  /// In de, this message translates to:
  /// **'Du hast niemanden blockiert.'**
  String get blockedEmpty;

  /// No description provided for @accountDeleteTitle.
  ///
  /// In de, this message translates to:
  /// **'Konto löschen'**
  String get accountDeleteTitle;

  /// No description provided for @accountDeleteText.
  ///
  /// In de, this message translates to:
  /// **'Löscht dein Konto und alle deine Routen endgültig. Geteilte Links funktionieren danach nicht mehr.'**
  String get accountDeleteText;

  /// No description provided for @accountDeleteSubmit.
  ///
  /// In de, this message translates to:
  /// **'Konto endgültig löschen'**
  String get accountDeleteSubmit;

  /// No description provided for @accountDeleteWrong.
  ///
  /// In de, this message translates to:
  /// **'Das Passwort ist falsch.'**
  String get accountDeleteWrong;

  /// No description provided for @accountDeleteRecent.
  ///
  /// In de, this message translates to:
  /// **'Dein Konto hat kein Passwort: Zum Bestätigen musst du dich in den letzten 15 Minuten angemeldet haben.'**
  String get accountDeleteRecent;

  /// No description provided for @accountDeleteLoginAgain.
  ///
  /// In de, this message translates to:
  /// **'Bitte melde dich neu an und versuche es dann gleich noch einmal.'**
  String get accountDeleteLoginAgain;

  /// No description provided for @loginForgot.
  ///
  /// In de, this message translates to:
  /// **'Passwort vergessen?'**
  String get loginForgot;

  /// No description provided for @loginSignup.
  ///
  /// In de, this message translates to:
  /// **'Konto erstellen'**
  String get loginSignup;

  /// No description provided for @myMapTitle.
  ///
  /// In de, this message translates to:
  /// **'Karte meiner Touren'**
  String get myMapTitle;

  /// No description provided for @myMapEmpty.
  ///
  /// In de, this message translates to:
  /// **'In diesem Ausschnitt passt nichts zu den Filtern.'**
  String get myMapEmpty;

  /// No description provided for @feedIntro.
  ///
  /// In de, this message translates to:
  /// **'Was deine Freunde wandern und veröffentlichen, neue Touren der Leute, denen du folgst, und Kommentare zu deinen Touren.'**
  String get feedIntro;

  /// No description provided for @feedEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch nichts. Füge Freunde hinzu oder folge Leuten, deren Touren dich interessieren.'**
  String get feedEmpty;

  /// No description provided for @feedMore.
  ///
  /// In de, this message translates to:
  /// **'Ältere laden'**
  String get feedMore;

  /// No description provided for @feedHiked.
  ///
  /// In de, this message translates to:
  /// **'ist gewandert'**
  String get feedHiked;

  /// No description provided for @feedPublishedRoute.
  ///
  /// In de, this message translates to:
  /// **'hat eine Route veröffentlicht'**
  String get feedPublishedRoute;

  /// No description provided for @feedPublishedJourney.
  ///
  /// In de, this message translates to:
  /// **'hat eine Etappentour veröffentlicht'**
  String get feedPublishedJourney;

  /// No description provided for @feedCommented.
  ///
  /// In de, this message translates to:
  /// **'hat kommentiert'**
  String get feedCommented;

  /// No description provided for @feedHikePrivate.
  ///
  /// In de, this message translates to:
  /// **'Eine eigene Route'**
  String get feedHikePrivate;

  /// No description provided for @profileSince.
  ///
  /// In de, this message translates to:
  /// **'dabei seit {date}'**
  String profileSince(String date);

  /// No description provided for @profileStatFollowers.
  ///
  /// In de, this message translates to:
  /// **'Follower'**
  String get profileStatFollowers;

  /// No description provided for @profileStatFollowing.
  ///
  /// In de, this message translates to:
  /// **'Folgt'**
  String get profileStatFollowing;

  /// No description provided for @profileFollow.
  ///
  /// In de, this message translates to:
  /// **'Folgen'**
  String get profileFollow;

  /// No description provided for @profileUnfollow.
  ///
  /// In de, this message translates to:
  /// **'Nicht mehr folgen'**
  String get profileUnfollow;

  /// No description provided for @profileUnfollowConfirm.
  ///
  /// In de, this message translates to:
  /// **'@{username} nicht mehr folgen?'**
  String profileUnfollowConfirm(String username);

  /// No description provided for @profileBlock.
  ///
  /// In de, this message translates to:
  /// **'Blockieren'**
  String get profileBlock;

  /// No description provided for @profileBlockConfirm.
  ///
  /// In de, this message translates to:
  /// **'@{username} blockieren?'**
  String profileBlockConfirm(String username);

  /// No description provided for @profileUnblock.
  ///
  /// In de, this message translates to:
  /// **'Nicht mehr blockieren'**
  String get profileUnblock;

  /// No description provided for @profileUnblockConfirm.
  ///
  /// In de, this message translates to:
  /// **'@{username} nicht mehr blockieren?'**
  String profileUnblockConfirm(String username);

  /// No description provided for @profileBlockedNote.
  ///
  /// In de, this message translates to:
  /// **'Blockiert: Diese Person kann deine Touren nicht kommentieren und dir nicht folgen, und du siehst ihre Kommentare nicht.'**
  String get profileBlockedNote;

  /// No description provided for @profileRoutes.
  ///
  /// In de, this message translates to:
  /// **'Routen'**
  String get profileRoutes;

  /// No description provided for @profileJourneys.
  ///
  /// In de, this message translates to:
  /// **'Etappentouren'**
  String get profileJourneys;

  /// No description provided for @reportAction.
  ///
  /// In de, this message translates to:
  /// **'Melden'**
  String get reportAction;

  /// No description provided for @reportReason.
  ///
  /// In de, this message translates to:
  /// **'Grund'**
  String get reportReason;

  /// No description provided for @reportReasonSpam.
  ///
  /// In de, this message translates to:
  /// **'Spam oder Werbung'**
  String get reportReasonSpam;

  /// No description provided for @reportReasonOffensive.
  ///
  /// In de, this message translates to:
  /// **'Beleidigend oder unangemessen'**
  String get reportReasonOffensive;

  /// No description provided for @reportReasonDangerous.
  ///
  /// In de, this message translates to:
  /// **'Gefährlich oder falsch'**
  String get reportReasonDangerous;

  /// No description provided for @reportReasonOther.
  ///
  /// In de, this message translates to:
  /// **'Anderes'**
  String get reportReasonOther;

  /// No description provided for @reportNote.
  ///
  /// In de, this message translates to:
  /// **'Was ist los? (freiwillig)'**
  String get reportNote;

  /// No description provided for @reportThanks.
  ///
  /// In de, this message translates to:
  /// **'Danke, wir schauen es uns an.'**
  String get reportThanks;

  /// No description provided for @editAction.
  ///
  /// In de, this message translates to:
  /// **'Bearbeiten'**
  String get editAction;

  /// No description provided for @save.
  ///
  /// In de, this message translates to:
  /// **'Speichern'**
  String get save;

  /// No description provided for @saveConflict.
  ///
  /// In de, this message translates to:
  /// **'Jemand hat das inzwischen geändert. Hier ist der neue Stand – deine Änderung ist nicht gespeichert.'**
  String get saveConflict;

  /// No description provided for @fieldTitle.
  ///
  /// In de, this message translates to:
  /// **'Titel'**
  String get fieldTitle;

  /// No description provided for @fieldDescription.
  ///
  /// In de, this message translates to:
  /// **'Beschreibung'**
  String get fieldDescription;

  /// No description provided for @fieldVisibility.
  ///
  /// In de, this message translates to:
  /// **'Sichtbarkeit'**
  String get fieldVisibility;

  /// No description provided for @visibilityPrivate.
  ///
  /// In de, this message translates to:
  /// **'Privat'**
  String get visibilityPrivate;

  /// No description provided for @visibilityUnlisted.
  ///
  /// In de, this message translates to:
  /// **'Mit Link teilen'**
  String get visibilityUnlisted;

  /// No description provided for @visibilityPublic.
  ///
  /// In de, this message translates to:
  /// **'Öffentlich'**
  String get visibilityPublic;

  /// No description provided for @visibilityByLink.
  ///
  /// In de, this message translates to:
  /// **'Mit Link'**
  String get visibilityByLink;

  /// No description provided for @steepAlong.
  ///
  /// In de, this message translates to:
  /// **'{distance} im Gelände steiler als 30°'**
  String steepAlong(String distance);

  /// No description provided for @steepBand.
  ///
  /// In de, this message translates to:
  /// **'Hangneigung unter dem Höhenprofil:'**
  String get steepBand;

  /// No description provided for @visibilityPrivateHint.
  ///
  /// In de, this message translates to:
  /// **'Nur du und wen du einlädst'**
  String get visibilityPrivateHint;

  /// No description provided for @visibilityUnlistedHint.
  ///
  /// In de, this message translates to:
  /// **'Alle, die den Link haben'**
  String get visibilityUnlistedHint;

  /// No description provided for @visibilityPublicHint.
  ///
  /// In de, this message translates to:
  /// **'Alle, auch ohne Konto, und auffindbar'**
  String get visibilityPublicHint;

  /// No description provided for @visibilityNeedsVerify.
  ///
  /// In de, this message translates to:
  /// **'Bestätige deine E-Mail-Adresse, um Routen zu veröffentlichen.'**
  String get visibilityNeedsVerify;

  /// No description provided for @tagsLabel.
  ///
  /// In de, this message translates to:
  /// **'Tags'**
  String get tagsLabel;

  /// No description provided for @tagsHint.
  ///
  /// In de, this message translates to:
  /// **'Durch Kommas getrennt'**
  String get tagsHint;

  /// No description provided for @ownerBy.
  ///
  /// In de, this message translates to:
  /// **'von {user}'**
  String ownerBy(String user);

  /// No description provided for @shareAction.
  ///
  /// In de, this message translates to:
  /// **'Teilen'**
  String get shareAction;

  /// No description provided for @shareLink.
  ///
  /// In de, this message translates to:
  /// **'Link zum Teilen'**
  String get shareLink;

  /// No description provided for @shareSend.
  ///
  /// In de, this message translates to:
  /// **'Link senden …'**
  String get shareSend;

  /// No description provided for @shareCopied.
  ///
  /// In de, this message translates to:
  /// **'Kopiert'**
  String get shareCopied;

  /// No description provided for @shareLinkHint.
  ///
  /// In de, this message translates to:
  /// **'Wähle «Mit Link teilen» oder «Öffentlich», um einen Link zu senden.'**
  String get shareLinkHint;

  /// No description provided for @shareRotate.
  ///
  /// In de, this message translates to:
  /// **'Neuen Link erzeugen'**
  String get shareRotate;

  /// No description provided for @shareRotateHint.
  ///
  /// In de, this message translates to:
  /// **'Der bisherige Link funktioniert danach nicht mehr.'**
  String get shareRotateHint;

  /// No description provided for @sharePeople.
  ///
  /// In de, this message translates to:
  /// **'Mit Personen teilen'**
  String get sharePeople;

  /// No description provided for @sharePending.
  ///
  /// In de, this message translates to:
  /// **'eingeladen'**
  String get sharePending;

  /// No description provided for @shareRemove.
  ///
  /// In de, this message translates to:
  /// **'Zugriff entfernen'**
  String get shareRemove;

  /// No description provided for @shareRemoveConfirm.
  ///
  /// In de, this message translates to:
  /// **'Zugriff für {name} entfernen?'**
  String shareRemoveConfirm(String name);

  /// No description provided for @shareWho.
  ///
  /// In de, this message translates to:
  /// **'Benutzername oder E-Mail-Adresse'**
  String get shareWho;

  /// No description provided for @shareInvite.
  ///
  /// In de, this message translates to:
  /// **'Einladen'**
  String get shareInvite;

  /// No description provided for @shareHint.
  ///
  /// In de, this message translates to:
  /// **'Eingeladene erhalten eine E-Mail. Wer noch kein Konto hat, registriert sich mit dieser Adresse.'**
  String get shareHint;

  /// No description provided for @shareNeedsVerify.
  ///
  /// In de, this message translates to:
  /// **'Bestätige deine E-Mail-Adresse, um mit anderen zu teilen.'**
  String get shareNeedsVerify;

  /// No description provided for @shareRate.
  ///
  /// In de, this message translates to:
  /// **'Zu viele Einladungen – versuche es später wieder.'**
  String get shareRate;

  /// No description provided for @shareNoUser.
  ///
  /// In de, this message translates to:
  /// **'Diesen Benutzernamen gibt es nicht.'**
  String get shareNoUser;

  /// No description provided for @shareSelf.
  ///
  /// In de, this message translates to:
  /// **'Du kannst dich nicht selbst einladen.'**
  String get shareSelf;

  /// No description provided for @shareTooMany.
  ///
  /// In de, this message translates to:
  /// **'Es haben bereits zu viele Personen Zugriff.'**
  String get shareTooMany;

  /// No description provided for @shareBadEmail.
  ///
  /// In de, this message translates to:
  /// **'Ungültige E-Mail-Adresse.'**
  String get shareBadEmail;

  /// No description provided for @roleViewer.
  ///
  /// In de, this message translates to:
  /// **'Kann ansehen'**
  String get roleViewer;

  /// No description provided for @roleEditor.
  ///
  /// In de, this message translates to:
  /// **'Kann mitplanen'**
  String get roleEditor;

  /// No description provided for @sharedTitle.
  ///
  /// In de, this message translates to:
  /// **'Mit mir geteilt'**
  String get sharedTitle;

  /// No description provided for @gpxRoute.
  ///
  /// In de, this message translates to:
  /// **'GPX teilen …'**
  String get gpxRoute;

  /// No description provided for @gpxJourney.
  ///
  /// In de, this message translates to:
  /// **'Alle Etappen als GPX (ZIP) teilen …'**
  String get gpxJourney;

  /// No description provided for @photosTitle.
  ///
  /// In de, this message translates to:
  /// **'Fotos'**
  String get photosTitle;

  /// No description provided for @commentsTab.
  ///
  /// In de, this message translates to:
  /// **'Kommentare'**
  String get commentsTab;

  /// No description provided for @photosAdd.
  ///
  /// In de, this message translates to:
  /// **'Fotos hinzufügen'**
  String get photosAdd;

  /// No description provided for @photosCamera.
  ///
  /// In de, this message translates to:
  /// **'Foto aufnehmen'**
  String get photosCamera;

  /// No description provided for @photosLibrary.
  ///
  /// In de, this message translates to:
  /// **'Aus der Mediathek'**
  String get photosLibrary;

  /// No description provided for @photosUploading.
  ///
  /// In de, this message translates to:
  /// **'{done} von {total} hochgeladen …'**
  String photosUploading(int done, int total);

  /// No description provided for @photosHint.
  ///
  /// In de, this message translates to:
  /// **'JPEG, PNG, WebP oder HEIC bis 20 MB. Wir entfernen alle Metadaten; Fotos, die entlang der Route aufgenommen wurden, erscheinen auf der Karte.'**
  String get photosHint;

  /// No description provided for @photosProblemFormat.
  ///
  /// In de, this message translates to:
  /// **'kein JPEG-, PNG-, WebP- oder HEIC-Bild'**
  String get photosProblemFormat;

  /// No description provided for @photosProblemSize.
  ///
  /// In de, this message translates to:
  /// **'zu gross (höchstens 20 MB)'**
  String get photosProblemSize;

  /// No description provided for @photosProblemLimit.
  ///
  /// In de, this message translates to:
  /// **'zu viele Fotos (höchstens 100 pro Tour und 1000 pro Person)'**
  String get photosProblemLimit;

  /// No description provided for @photosProblemRate.
  ///
  /// In de, this message translates to:
  /// **'zu viele Uploads – versuche es gleich noch einmal'**
  String get photosProblemRate;

  /// No description provided for @photosProblemOther.
  ///
  /// In de, this message translates to:
  /// **'Hochladen fehlgeschlagen'**
  String get photosProblemOther;

  /// No description provided for @photosCaption.
  ///
  /// In de, this message translates to:
  /// **'Beschreibung'**
  String get photosCaption;

  /// No description provided for @photosBy.
  ///
  /// In de, this message translates to:
  /// **'von {user}'**
  String photosBy(String user);

  /// No description provided for @photosDelete.
  ///
  /// In de, this message translates to:
  /// **'Löschen'**
  String get photosDelete;

  /// No description provided for @photosDeleteConfirm.
  ///
  /// In de, this message translates to:
  /// **'Wirklich löschen?'**
  String get photosDeleteConfirm;

  /// No description provided for @communityLike.
  ///
  /// In de, this message translates to:
  /// **'Merken'**
  String get communityLike;

  /// No description provided for @communityLikes.
  ///
  /// In de, this message translates to:
  /// **'{n} Mal gemerkt'**
  String communityLikes(int n);

  /// No description provided for @communityComments.
  ///
  /// In de, this message translates to:
  /// **'{n} Kommentare'**
  String communityComments(int n);

  /// No description provided for @communityCommentsAllowed.
  ///
  /// In de, this message translates to:
  /// **'Kommentare erlauben'**
  String get communityCommentsAllowed;

  /// No description provided for @communityCommentsOff.
  ///
  /// In de, this message translates to:
  /// **'Kommentare sind ausgeschaltet.'**
  String get communityCommentsOff;

  /// No description provided for @communityCommentPlaceholder.
  ///
  /// In de, this message translates to:
  /// **'Kommentar schreiben …'**
  String get communityCommentPlaceholder;

  /// No description provided for @communityCommentSend.
  ///
  /// In de, this message translates to:
  /// **'Kommentieren'**
  String get communityCommentSend;

  /// No description provided for @communityReply.
  ///
  /// In de, this message translates to:
  /// **'Antworten'**
  String get communityReply;

  /// No description provided for @communityReplyPlaceholder.
  ///
  /// In de, this message translates to:
  /// **'Deine Antwort …'**
  String get communityReplyPlaceholder;

  /// No description provided for @communityEdited.
  ///
  /// In de, this message translates to:
  /// **'bearbeitet'**
  String get communityEdited;

  /// No description provided for @communityRate.
  ///
  /// In de, this message translates to:
  /// **'Das ging zu schnell – versuche es gleich noch einmal.'**
  String get communityRate;

  /// No description provided for @communityVerifyToComment.
  ///
  /// In de, this message translates to:
  /// **'Bestätige deine E-Mail-Adresse, um zu kommentieren.'**
  String get communityVerifyToComment;

  /// No description provided for @stageEdit.
  ///
  /// In de, this message translates to:
  /// **'Etappe bearbeiten'**
  String get stageEdit;

  /// No description provided for @stageDate.
  ///
  /// In de, this message translates to:
  /// **'Datum'**
  String get stageDate;

  /// No description provided for @stageDateNone.
  ///
  /// In de, this message translates to:
  /// **'Kein Datum'**
  String get stageDateNone;

  /// No description provided for @stageStatus.
  ///
  /// In de, this message translates to:
  /// **'Status'**
  String get stageStatus;

  /// No description provided for @statusPlanned.
  ///
  /// In de, this message translates to:
  /// **'Geplant'**
  String get statusPlanned;

  /// No description provided for @stageAccommodationLabel.
  ///
  /// In de, this message translates to:
  /// **'Unterkunft'**
  String get stageAccommodationLabel;

  /// No description provided for @stageAccommodationPlaceholder.
  ///
  /// In de, this message translates to:
  /// **'z. B. Gasthaus Alpenhof'**
  String get stageAccommodationPlaceholder;

  /// No description provided for @stageBookedLabel.
  ///
  /// In de, this message translates to:
  /// **'Gebucht'**
  String get stageBookedLabel;

  /// No description provided for @stageNotes.
  ///
  /// In de, this message translates to:
  /// **'Notizen'**
  String get stageNotes;

  /// No description provided for @stageTransfer.
  ///
  /// In de, this message translates to:
  /// **'Überbrückt mit'**
  String get stageTransfer;

  /// No description provided for @transferNone.
  ///
  /// In de, this message translates to:
  /// **'–'**
  String get transferNone;

  /// No description provided for @sbbToStart.
  ///
  /// In de, this message translates to:
  /// **'SBB-Fahrplan: Anreise'**
  String get sbbToStart;

  /// No description provided for @sbbFromEnd.
  ///
  /// In de, this message translates to:
  /// **'SBB-Fahrplan: Rückreise'**
  String get sbbFromEnd;

  /// No description provided for @sbbTransfer.
  ///
  /// In de, this message translates to:
  /// **'SBB-Fahrplan'**
  String get sbbTransfer;

  /// No description provided for @connectionsShow.
  ///
  /// In de, this message translates to:
  /// **'Verbindungen anzeigen'**
  String get connectionsShow;

  /// No description provided for @connectionsDepart.
  ///
  /// In de, this message translates to:
  /// **'Ab'**
  String get connectionsDepart;

  /// No description provided for @connectionsArrive.
  ///
  /// In de, this message translates to:
  /// **'An'**
  String get connectionsArrive;

  /// No description provided for @connectionsSearch.
  ///
  /// In de, this message translates to:
  /// **'Suchen'**
  String get connectionsSearch;

  /// No description provided for @connectionsNone.
  ///
  /// In de, this message translates to:
  /// **'Keine Verbindung gefunden.'**
  String get connectionsNone;

  /// No description provided for @connectionsHike.
  ///
  /// In de, this message translates to:
  /// **'Wanderung {from} → {to}: {time} · ↑ {up} m ↓ {down} m'**
  String connectionsHike(String from, String to, String time, int up, int down);

  /// No description provided for @travelNoTrips.
  ///
  /// In de, this message translates to:
  /// **'Keine Verbindung gefunden, auch nicht über eine Haltestelle bis 2 h Wanderzeit entfernt.'**
  String get travelNoTrips;

  /// No description provided for @connectionsUnavailable.
  ///
  /// In de, this message translates to:
  /// **'Fahrplanabfrage gerade nicht möglich – nutze den SBB-Fahrplan.'**
  String get connectionsUnavailable;

  /// No description provided for @connectionsTransfers.
  ///
  /// In de, this message translates to:
  /// **'{n} Umst.'**
  String connectionsTransfers(int n);

  /// No description provided for @connectionsWalk.
  ///
  /// In de, this message translates to:
  /// **'{min} min zu Fuss'**
  String connectionsWalk(int min);

  /// No description provided for @connectionsPlatform.
  ///
  /// In de, this message translates to:
  /// **'Gl./Kante {p}'**
  String connectionsPlatform(String p);

  /// No description provided for @connectionsSource.
  ///
  /// In de, this message translates to:
  /// **'Fahrplandaten: opentransportdata.swiss'**
  String get connectionsSource;

  /// No description provided for @collectionsTitle.
  ///
  /// In de, this message translates to:
  /// **'Sammlungen'**
  String get collectionsTitle;

  /// No description provided for @collectionsIntro.
  ///
  /// In de, this message translates to:
  /// **'Routen und Etappentouren zusammenstellen – als Wunschliste, Ideensammlung oder zum Teilen. Eine Sammlung gibt keinen Zugriff: Jede Person sieht nur, was sie ohnehin öffnen darf.'**
  String get collectionsIntro;

  /// No description provided for @collectionsEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Sammlungen.'**
  String get collectionsEmpty;

  /// No description provided for @collectionNew.
  ///
  /// In de, this message translates to:
  /// **'Neue Sammlung'**
  String get collectionNew;

  /// No description provided for @collectionItemsCount.
  ///
  /// In de, this message translates to:
  /// **'{n} Einträge'**
  String collectionItemsCount(int n);

  /// No description provided for @collectionEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch leer. Füge Routen und Etappentouren über ihr Menü hinzu: «Zur Sammlung hinzufügen …».'**
  String get collectionEmpty;

  /// No description provided for @collectionHidden.
  ///
  /// In de, this message translates to:
  /// **'Private Einträge, die du nicht sehen kannst: {n}'**
  String collectionHidden(int n);

  /// No description provided for @collectionAddTo.
  ///
  /// In de, this message translates to:
  /// **'Zur Sammlung hinzufügen …'**
  String get collectionAddTo;

  /// No description provided for @journeyAddTo.
  ///
  /// In de, this message translates to:
  /// **'Zu einer Etappentour hinzufügen …'**
  String get journeyAddTo;

  /// No description provided for @collectionAddItem.
  ///
  /// In de, this message translates to:
  /// **'Route oder Etappentour hinzufügen'**
  String get collectionAddItem;

  /// No description provided for @collectionAdded.
  ///
  /// In de, this message translates to:
  /// **'Hinzugefügt zu «{title}»'**
  String collectionAdded(String title);

  /// No description provided for @collectionAlready.
  ///
  /// In de, this message translates to:
  /// **'Schon in «{title}»'**
  String collectionAlready(String title);

  /// No description provided for @collectionRemoveItem.
  ///
  /// In de, this message translates to:
  /// **'Entfernen'**
  String get collectionRemoveItem;

  /// No description provided for @offlineRemoveConfirm.
  ///
  /// In de, this message translates to:
  /// **'Offline-Karte dieser Route entfernen?'**
  String get offlineRemoveConfirm;

  /// No description provided for @collectionRemoveConfirm.
  ///
  /// In de, this message translates to:
  /// **'«{title}» aus der Sammlung entfernen? Die Route oder Etappentour selbst bleibt.'**
  String collectionRemoveConfirm(String title);

  /// No description provided for @collectionDelete.
  ///
  /// In de, this message translates to:
  /// **'Sammlung löschen'**
  String get collectionDelete;

  /// No description provided for @collectionDeleteConfirm.
  ///
  /// In de, this message translates to:
  /// **'Sammlung löschen? Routen und Etappentouren bleiben.'**
  String get collectionDeleteConfirm;

  /// No description provided for @collectionMap.
  ///
  /// In de, this message translates to:
  /// **'Karte der Sammlung'**
  String get collectionMap;

  /// No description provided for @collectionDone.
  ///
  /// In de, this message translates to:
  /// **'{done} von {n} gewandert'**
  String collectionDone(int done, int n);

  /// No description provided for @collectionStages.
  ///
  /// In de, this message translates to:
  /// **'{n} Etappen'**
  String collectionStages(int n);

  /// No description provided for @myMapKindHike.
  ///
  /// In de, this message translates to:
  /// **'Gewanderte'**
  String get myMapKindHike;

  /// No description provided for @connectionsFromHere.
  ///
  /// In de, this message translates to:
  /// **'Verbindungen von hier zum Start'**
  String get connectionsFromHere;

  /// No description provided for @connectionsNoPosition.
  ///
  /// In de, this message translates to:
  /// **'Dein Standort ist nicht bekannt. Erlaube Alvyo den Standort in den Einstellungen des Telefons.'**
  String get connectionsNoPosition;

  /// No description provided for @stageMore.
  ///
  /// In de, this message translates to:
  /// **'Details und Anreise'**
  String get stageMore;

  /// No description provided for @travelTitle.
  ///
  /// In de, this message translates to:
  /// **'An- und Heimreise'**
  String get travelTitle;

  /// No description provided for @travelTo.
  ///
  /// In de, this message translates to:
  /// **'Anreise'**
  String get travelTo;

  /// No description provided for @travelBack.
  ///
  /// In de, this message translates to:
  /// **'Heimreise'**
  String get travelBack;

  /// No description provided for @travelFrom.
  ///
  /// In de, this message translates to:
  /// **'Von'**
  String get travelFrom;

  /// No description provided for @travelToHome.
  ///
  /// In de, this message translates to:
  /// **'Nach'**
  String get travelToHome;

  /// No description provided for @travelNone.
  ///
  /// In de, this message translates to:
  /// **'– keine –'**
  String get travelNone;

  /// No description provided for @travelOn.
  ///
  /// In de, this message translates to:
  /// **'am {date}'**
  String travelOn(String date);

  /// No description provided for @travelNoDate.
  ///
  /// In de, this message translates to:
  /// **'Die Etappe hat kein Datum: Verbindungen von heute.'**
  String get travelNoDate;

  /// No description provided for @travelNoHomes.
  ///
  /// In de, this message translates to:
  /// **'Ein Zuhause, das du oft brauchst, fügst du in deinem Konto hinzu.'**
  String get travelNoHomes;

  /// No description provided for @travelPrivate.
  ///
  /// In de, this message translates to:
  /// **'Nur du siehst deine An- und Heimreise.'**
  String get travelPrivate;

  /// No description provided for @travelNoRoute.
  ///
  /// In de, this message translates to:
  /// **'Sobald eine Etappe eine Route hat.'**
  String get travelNoRoute;

  /// No description provided for @travelChoose.
  ///
  /// In de, this message translates to:
  /// **'Von wo und wann'**
  String get travelChoose;

  /// No description provided for @homesTitle.
  ///
  /// In de, this message translates to:
  /// **'Zuhause'**
  String get homesTitle;

  /// No description provided for @homesIntro.
  ///
  /// In de, this message translates to:
  /// **'Von hier planst du die Anreise zu deinen Etappentouren und die Heimreise mit dem öffentlichen Verkehr. Höchstens 5; nur du siehst sie.'**
  String get homesIntro;

  /// No description provided for @homesName.
  ///
  /// In de, this message translates to:
  /// **'Name'**
  String get homesName;

  /// No description provided for @homesNamePlaceholder.
  ///
  /// In de, this message translates to:
  /// **'z. B. Zuhause, Büro'**
  String get homesNamePlaceholder;

  /// No description provided for @homesAddress.
  ///
  /// In de, this message translates to:
  /// **'Adresse suchen …'**
  String get homesAddress;

  /// No description provided for @homesAdd.
  ///
  /// In de, this message translates to:
  /// **'Hinzufügen'**
  String get homesAdd;

  /// No description provided for @homesRemove.
  ///
  /// In de, this message translates to:
  /// **'Entfernen'**
  String get homesRemove;

  /// No description provided for @removeNameConfirm.
  ///
  /// In de, this message translates to:
  /// **'{name} entfernen?'**
  String removeNameConfirm(String name);

  /// No description provided for @homesFull.
  ///
  /// In de, this message translates to:
  /// **'Höchstens 5 Zuhause.'**
  String get homesFull;

  /// No description provided for @travelStart.
  ///
  /// In de, this message translates to:
  /// **'Start der Tour'**
  String get travelStart;

  /// No description provided for @travelEnd.
  ///
  /// In de, this message translates to:
  /// **'Ende der Tour'**
  String get travelEnd;

  /// The title of a hike recorded without a route; the date is added.
  ///
  /// In de, this message translates to:
  /// **'Wanderung'**
  String get recordTitle;

  /// No description provided for @recordStart.
  ///
  /// In de, this message translates to:
  /// **'Aufzeichnung starten'**
  String get recordStart;

  /// No description provided for @recordRefused.
  ///
  /// In de, this message translates to:
  /// **'Nicht gespeichert: Die Wanderung ist zu kurz oder führt mehr als 15 km über die Grenze der Schweiz und Liechtensteins.'**
  String get recordRefused;

  /// Short name under the icon in the app's bar (routesTitle).
  ///
  /// In de, this message translates to:
  /// **'Routen'**
  String get barRoutes;

  /// Short name under the icon in the app's bar (journeysTitle).
  ///
  /// In de, this message translates to:
  /// **'Etappen'**
  String get barJourneys;

  /// Button above My routes that opens «Route planen».
  ///
  /// In de, this message translates to:
  /// **'Planen'**
  String get planAction;

  /// No description provided for @routePrivacyOwner.
  ///
  /// In de, this message translates to:
  /// **'Andere sehen diese Wanderung ohne die ersten und letzten 500 m.'**
  String get routePrivacyOwner;

  /// No description provided for @routePrivacyOthers.
  ///
  /// In de, this message translates to:
  /// **'Start und Ende der Wanderung sind verborgen.'**
  String get routePrivacyOthers;

  /// No description provided for @routePrivacyAll.
  ///
  /// In de, this message translates to:
  /// **'Diese Wanderung ist zu kurz, um sie anderen zu zeigen: Start und Ende sind verborgen.'**
  String get routePrivacyAll;

  /// A leg planned with the hiking profile is much longer than with the alpine one.
  ///
  /// In de, this message translates to:
  /// **'Mit «Alpinwandern» nur {alpine} statt {hike}.'**
  String plannerAlpineShorter(String alpine, String hike);

  /// {grade} is an SAC grade such as T4.
  ///
  /// In de, this message translates to:
  /// **'Der kürzere Weg führt über {grade}.'**
  String plannerAlpineGrade(String grade);

  /// No description provided for @plannerAlpineUse.
  ///
  /// In de, this message translates to:
  /// **'Diesen Abschnitt alpin planen'**
  String get plannerAlpineUse;

  /// No description provided for @plannerAlpineUsed.
  ///
  /// In de, this message translates to:
  /// **'Mit «Alpinwandern» geplant.'**
  String get plannerAlpineUsed;

  /// No description provided for @plannerAlpineUndo.
  ///
  /// In de, this message translates to:
  /// **'Wieder als Wanderung'**
  String get plannerAlpineUndo;

  /// A leg has no way with the hiking profile (up to T3), but one with the alpine profile.
  ///
  /// In de, this message translates to:
  /// **'Zwischen diesen Punkten gibt es keinen Weg bis T3, nur einen für «Alpinwandern».'**
  String get plannerAlpineOnly;

  /// As plannerAlpineOnly; {grade} is an SAC grade such as T4.
  ///
  /// In de, this message translates to:
  /// **'Zwischen diesen Punkten gibt es keinen Weg bis T3, nur einen über {grade} («Alpinwandern»).'**
  String plannerAlpineOnlyGrade(String grade);

  /// No description provided for @noticesTitle.
  ///
  /// In de, this message translates to:
  /// **'Sperrungen und Schiessen'**
  String get noticesTitle;

  /// No description provided for @noticesClosure.
  ///
  /// In de, this message translates to:
  /// **'Wanderweg gesperrt'**
  String get noticesClosure;

  /// No description provided for @noticesShooting.
  ///
  /// In de, this message translates to:
  /// **'Schiessen der Armee'**
  String get noticesShooting;

  /// No description provided for @mapPois.
  ///
  /// In de, this message translates to:
  /// **'Unterwegs'**
  String get mapPois;

  /// No description provided for @poiPeak.
  ///
  /// In de, this message translates to:
  /// **'Gipfel'**
  String get poiPeak;

  /// No description provided for @poiViewpoint.
  ///
  /// In de, this message translates to:
  /// **'Aussichtspunkt'**
  String get poiViewpoint;

  /// No description provided for @poiWaterfall.
  ///
  /// In de, this message translates to:
  /// **'Wasserfall'**
  String get poiWaterfall;

  /// No description provided for @poiWater.
  ///
  /// In de, this message translates to:
  /// **'Trinkwasser'**
  String get poiWater;

  /// No description provided for @poiShelter.
  ///
  /// In de, this message translates to:
  /// **'Unterstand'**
  String get poiShelter;

  /// No description provided for @mapBase.
  ///
  /// In de, this message translates to:
  /// **'Hintergrund'**
  String get mapBase;

  /// No description provided for @mapOverlays.
  ///
  /// In de, this message translates to:
  /// **'Überlagerungen'**
  String get mapOverlays;

  /// No description provided for @mapBaseNational.
  ///
  /// In de, this message translates to:
  /// **'Landeskarte'**
  String get mapBaseNational;

  /// No description provided for @mapBaseGrey.
  ///
  /// In de, this message translates to:
  /// **'Landeskarte grau'**
  String get mapBaseGrey;

  /// No description provided for @mapBaseAerial.
  ///
  /// In de, this message translates to:
  /// **'Luftbild'**
  String get mapBaseAerial;

  /// No description provided for @mapOverlayTrails.
  ///
  /// In de, this message translates to:
  /// **'Wanderwege'**
  String get mapOverlayTrails;

  /// No description provided for @mapOverlayWanderland.
  ///
  /// In de, this message translates to:
  /// **'SchweizMobil-Wanderrouten'**
  String get mapOverlayWanderland;

  /// No description provided for @mapOverlaySlope.
  ///
  /// In de, this message translates to:
  /// **'Hangneigung über 30°'**
  String get mapOverlaySlope;

  /// No description provided for @mapOverlayRestAreas.
  ///
  /// In de, this message translates to:
  /// **'Wildruhezonen'**
  String get mapOverlayRestAreas;

  /// No description provided for @mapOverlayHuntingReserves.
  ///
  /// In de, this message translates to:
  /// **'Eidg. Jagdbanngebiete'**
  String get mapOverlayHuntingReserves;

  /// No description provided for @mapOverlayRelief.
  ///
  /// In de, this message translates to:
  /// **'Relief'**
  String get mapOverlayRelief;

  /// No description provided for @mapOverlayPrecip.
  ///
  /// In de, this message translates to:
  /// **'Regen (Radar und Prognose)'**
  String get mapOverlayPrecip;

  /// No description provided for @precipRadar.
  ///
  /// In de, this message translates to:
  /// **'Radar, gemessen'**
  String get precipRadar;

  /// No description provided for @precipForecast.
  ///
  /// In de, this message translates to:
  /// **'Modellprognose'**
  String get precipForecast;

  /// No description provided for @precipPlay.
  ///
  /// In de, this message translates to:
  /// **'Abspielen'**
  String get precipPlay;

  /// No description provided for @precipPause.
  ///
  /// In de, this message translates to:
  /// **'Anhalten'**
  String get precipPause;

  /// No description provided for @precipNone.
  ///
  /// In de, this message translates to:
  /// **'Gerade keine Regendaten.'**
  String get precipNone;

  /// No description provided for @precipLight.
  ///
  /// In de, this message translates to:
  /// **'leicht'**
  String get precipLight;

  /// No description provided for @precipHeavy.
  ///
  /// In de, this message translates to:
  /// **'stark'**
  String get precipHeavy;

  /// No description provided for @mapOverlaySnow.
  ///
  /// In de, this message translates to:
  /// **'Schnee (Satellit)'**
  String get mapOverlaySnow;

  /// No description provided for @snowDate.
  ///
  /// In de, this message translates to:
  /// **'Schneebedeckung am {date}'**
  String snowDate(String date);

  /// No description provided for @snowNone.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Schneedaten.'**
  String get snowNone;

  /// No description provided for @snowNote.
  ///
  /// In de, this message translates to:
  /// **'Satellit, 60 m; bei Wolken bis 7 Tage alt'**
  String get snowNote;

  /// No description provided for @snowPatchy.
  ///
  /// In de, this message translates to:
  /// **'Flecken'**
  String get snowPatchy;

  /// No description provided for @snowMostly.
  ///
  /// In de, this message translates to:
  /// **'überwiegend'**
  String get snowMostly;

  /// No description provided for @snowFull.
  ///
  /// In de, this message translates to:
  /// **'geschlossen'**
  String get snowFull;

  /// No description provided for @snowHint.
  ///
  /// In de, this message translates to:
  /// **'Zeigt, wo Schnee liegt, nicht wie tief er ist oder ob der Weg begehbar ist. Die BFU rät, Wanderungen so zu planen, dass man nicht auf Schneefelder trifft, und im Zweifel umzukehren.'**
  String get snowHint;

  /// No description provided for @snowMore.
  ///
  /// In de, this message translates to:
  /// **'Mehr dazu'**
  String get snowMore;

  /// No description provided for @snowLess.
  ///
  /// In de, this message translates to:
  /// **'Weniger'**
  String get snowLess;

  /// No description provided for @showOnMap.
  ///
  /// In de, this message translates to:
  /// **'Auf der Karte zeigen'**
  String get showOnMap;

  /// No description provided for @snowAlongTitle.
  ///
  /// In de, this message translates to:
  /// **'Schnee unterwegs'**
  String get snowAlongTitle;

  /// No description provided for @snowAlongNote.
  ///
  /// In de, this message translates to:
  /// **'{snow} Schnee'**
  String snowAlongNote(String snow);

  /// No description provided for @snowAlongNoteSteep.
  ///
  /// In de, this message translates to:
  /// **'{snow} Schnee, {steep} steil'**
  String snowAlongNoteSteep(String snow, String steep);

  /// No description provided for @snowAlongSummary.
  ///
  /// In de, this message translates to:
  /// **'Führt über {snow} Schnee.'**
  String snowAlongSummary(String snow);

  /// No description provided for @snowAlongSummarySteep.
  ///
  /// In de, this message translates to:
  /// **'Führt über {snow} Schnee, davon {steep} steiler als 30°.'**
  String snowAlongSummarySteep(String snow, String steep);

  /// No description provided for @snowAlongPatches.
  ///
  /// In de, this message translates to:
  /// **'Dazu Schneeflecken auf {distance}.'**
  String snowAlongPatches(String distance);

  /// No description provided for @snowAlongPatchesOnly.
  ///
  /// In de, this message translates to:
  /// **'Schneeflecken auf {distance}, Stand {date}.'**
  String snowAlongPatchesOnly(String distance, String date);

  /// No description provided for @snowAlongStretch.
  ///
  /// In de, this message translates to:
  /// **'Nach {at}: {length} Schnee'**
  String snowAlongStretch(String at, String length);

  /// No description provided for @snowAlongStretchSteep.
  ///
  /// In de, this message translates to:
  /// **'davon {steep} steiler als 30°'**
  String snowAlongStretchSteep(String steep);

  /// No description provided for @snowAlongLimits.
  ///
  /// In de, this message translates to:
  /// **'Satellit, 60 m; bei Wolken bis 7 Tage alt. Ein kurzes Schneefeld kann fehlen, Tiefe und Härte zeigt es nicht. Steil heisst: Gelände steiler als 30° (swissALTI3D, nur in der Schweiz).'**
  String get snowAlongLimits;

  /// No description provided for @poiFirepit.
  ///
  /// In de, this message translates to:
  /// **'Feuerstelle'**
  String get poiFirepit;

  /// No description provided for @poiPicnic.
  ///
  /// In de, this message translates to:
  /// **'Picknickplatz'**
  String get poiPicnic;

  /// No description provided for @poiRestaurant.
  ///
  /// In de, this message translates to:
  /// **'Restaurant, Café'**
  String get poiRestaurant;

  /// No description provided for @poiToilets.
  ///
  /// In de, this message translates to:
  /// **'Toilette'**
  String get poiToilets;

  /// No description provided for @poiCablecar.
  ///
  /// In de, this message translates to:
  /// **'Seilbahnstation'**
  String get poiCablecar;

  /// No description provided for @poisTitle.
  ///
  /// In de, this message translates to:
  /// **'Unterwegs'**
  String get poisTitle;

  /// No description provided for @routeTabOverview.
  ///
  /// In de, this message translates to:
  /// **'Übersicht'**
  String get routeTabOverview;

  /// No description provided for @routeTabTravel.
  ///
  /// In de, this message translates to:
  /// **'Anreise'**
  String get routeTabTravel;

  /// No description provided for @journeyTabStages.
  ///
  /// In de, this message translates to:
  /// **'Etappen'**
  String get journeyTabStages;

  /// No description provided for @statTime.
  ///
  /// In de, this message translates to:
  /// **'Wanderzeit'**
  String get statTime;

  /// No description provided for @statDistance.
  ///
  /// In de, this message translates to:
  /// **'Distanz'**
  String get statDistance;

  /// No description provided for @statHeights.
  ///
  /// In de, this message translates to:
  /// **'Höhenmeter'**
  String get statHeights;

  /// No description provided for @statSac.
  ///
  /// In de, this message translates to:
  /// **'Schwierigkeit'**
  String get statSac;

  /// No description provided for @poisFilterAll.
  ///
  /// In de, this message translates to:
  /// **'Alle {count}'**
  String poisFilterAll(int count);

  /// No description provided for @weatherTitle.
  ///
  /// In de, this message translates to:
  /// **'Wetter'**
  String get weatherTitle;

  /// No description provided for @weatherStart.
  ///
  /// In de, this message translates to:
  /// **'Start'**
  String get weatherStart;

  /// No description provided for @weatherTop.
  ///
  /// In de, this message translates to:
  /// **'Höchster Punkt'**
  String get weatherTop;

  /// No description provided for @weatherEnd.
  ///
  /// In de, this message translates to:
  /// **'Ziel'**
  String get weatherEnd;

  /// No description provided for @weatherToday.
  ///
  /// In de, this message translates to:
  /// **'Heute'**
  String get weatherToday;

  /// No description provided for @weatherTomorrow.
  ///
  /// In de, this message translates to:
  /// **'Morgen'**
  String get weatherTomorrow;

  /// No description provided for @weatherDry.
  ///
  /// In de, this message translates to:
  /// **'trocken'**
  String get weatherDry;

  /// No description provided for @weatherRain.
  ///
  /// In de, this message translates to:
  /// **'{mm} mm Niederschlag ({lo}–{hi} mm)'**
  String weatherRain(String mm, String lo, String hi);

  /// No description provided for @weatherSource.
  ///
  /// In de, this message translates to:
  /// **'Prognose von MeteoSchweiz für den Ort in der Nähe mit der ähnlichsten Höhe, von {time}.'**
  String weatherSource(String time);

  /// No description provided for @weatherStage.
  ///
  /// In de, this message translates to:
  /// **'Etappe {n}, {date}'**
  String weatherStage(int n, String date);

  /// No description provided for @travelElsewhere.
  ///
  /// In de, this message translates to:
  /// **'Anderer Ort …'**
  String get travelElsewhere;

  /// No description provided for @travelPlaceSearch.
  ///
  /// In de, this message translates to:
  /// **'Ort, Haltestelle oder Adresse'**
  String get travelPlaceSearch;

  /// No description provided for @travelMapHint.
  ///
  /// In de, this message translates to:
  /// **'Einen anderen Ort kannst du auch auf der Karte antippen.'**
  String get travelMapHint;

  /// No description provided for @travelDay.
  ///
  /// In de, this message translates to:
  /// **'Am'**
  String get travelDay;

  /// No description provided for @travelRouteStart.
  ///
  /// In de, this message translates to:
  /// **'Start'**
  String get travelRouteStart;

  /// No description provided for @travelRouteEnd.
  ///
  /// In de, this message translates to:
  /// **'Ziel'**
  String get travelRouteEnd;

  /// No description provided for @areasNow.
  ///
  /// In de, this message translates to:
  /// **'gilt jetzt'**
  String get areasNow;

  /// No description provided for @areasOnDate.
  ///
  /// In de, this message translates to:
  /// **'gilt an einem geplanten Tag'**
  String get areasOnDate;

  /// No description provided for @hintsOpen.
  ///
  /// In de, this message translates to:
  /// **'{count} anzeigen'**
  String hintsOpen(int count);

  /// No description provided for @weatherOtherDay.
  ///
  /// In de, this message translates to:
  /// **'Anderes Datum'**
  String get weatherOtherDay;

  /// No description provided for @weatherClimate.
  ///
  /// In de, this message translates to:
  /// **'Üblich im {month}: {min}–{max} °C, an {days} von {total} Tagen Regen, {mm} mm im Monat'**
  String weatherClimate(String month, String min, String max, String days, String total, String mm);

  /// No description provided for @weatherClimateSource.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Prognose für diesen Tag: Klimanormwerte 1991–2020 von MeteoSchweiz (Temperatur: {station}, auf die Höhe umgerechnet; Niederschlag: {rain}). Die Prognose gibt es für die nächsten 9 Tage.'**
  String weatherClimateSource(String station, String rain);

  /// No description provided for @journeyMap.
  ///
  /// In de, this message translates to:
  /// **'Karte der Etappentour'**
  String get journeyMap;

  /// No description provided for @journeyAddStage.
  ///
  /// In de, this message translates to:
  /// **'Etappe hinzufügen'**
  String get journeyAddStage;

  /// No description provided for @routeEditLine.
  ///
  /// In de, this message translates to:
  /// **'Auf der Karte ändern'**
  String get routeEditLine;

  /// No description provided for @bugOpen.
  ///
  /// In de, this message translates to:
  /// **'Fehler melden'**
  String get bugOpen;

  /// No description provided for @bugWhat.
  ///
  /// In de, this message translates to:
  /// **'Was ist passiert? Was hast du erwartet?'**
  String get bugWhat;

  /// No description provided for @bugWithScreenshot.
  ///
  /// In de, this message translates to:
  /// **'Bildschirmfoto mitsenden'**
  String get bugWithScreenshot;

  /// No description provided for @bugScreenshotAlt.
  ///
  /// In de, this message translates to:
  /// **'Bildschirmfoto dieser Seite'**
  String get bugScreenshotAlt;

  /// No description provided for @bugPrivacy.
  ///
  /// In de, this message translates to:
  /// **'Der Bericht landet als Issue in einem privaten GitHub-Repository, das nur das Alvyo-Team sieht: dein Text, die Adresse ({place}), die Version, dein Benutzername und das Bildschirmfoto.'**
  String bugPrivacy(String place);

  /// No description provided for @bugSend.
  ///
  /// In de, this message translates to:
  /// **'Senden'**
  String get bugSend;

  /// No description provided for @bugSent.
  ///
  /// In de, this message translates to:
  /// **'Danke! Der Fehler ist gemeldet.'**
  String get bugSent;

  /// No description provided for @bugFailed.
  ///
  /// In de, this message translates to:
  /// **'Das hat nicht geklappt. Versuch es später nochmals.'**
  String get bugFailed;

  /// No description provided for @bugBusy.
  ///
  /// In de, this message translates to:
  /// **'Du hast heute schon einige Fehler gemeldet. Versuch es später nochmals.'**
  String get bugBusy;

  /// No description provided for @close.
  ///
  /// In de, this message translates to:
  /// **'Schliessen'**
  String get close;

  /// No description provided for @peopleTitle.
  ///
  /// In de, this message translates to:
  /// **'Wer kommt mit'**
  String get peopleTitle;

  /// No description provided for @peopleTab.
  ///
  /// In de, this message translates to:
  /// **'Leute'**
  String get peopleTab;

  /// No description provided for @peopleWith.
  ///
  /// In de, this message translates to:
  /// **'mit {names}'**
  String peopleWith(String names);

  /// No description provided for @peopleInvite.
  ///
  /// In de, this message translates to:
  /// **'Leute einladen'**
  String get peopleInvite;

  /// No description provided for @peopleNone.
  ///
  /// In de, this message translates to:
  /// **'Noch niemand. Wer mitkommt, sieht die Etappentour und die Etappen, auf denen er oder sie dabei ist.'**
  String get peopleNone;

  /// No description provided for @peopleInvited.
  ///
  /// In de, this message translates to:
  /// **'Eingeladen'**
  String get peopleInvited;

  /// No description provided for @peopleRemove.
  ///
  /// In de, this message translates to:
  /// **'Kommt nicht mit'**
  String get peopleRemove;

  /// No description provided for @peopleRemoveConfirm.
  ///
  /// In de, this message translates to:
  /// **'{name} aus dieser Etappentour entfernen?'**
  String peopleRemoveConfirm(String name);

  /// No description provided for @peopleWho.
  ///
  /// In de, this message translates to:
  /// **'Benutzername oder E-Mail-Adresse'**
  String get peopleWho;

  /// No description provided for @peopleAdd.
  ///
  /// In de, this message translates to:
  /// **'Hinzufügen'**
  String get peopleAdd;

  /// No description provided for @peopleHint.
  ///
  /// In de, this message translates to:
  /// **'Wer noch keinen Zugang hat, wird eingeladen und kann die Etappentour ansehen. Die Zahlen sind die Etappen: antippen, wer wo dabei ist.'**
  String get peopleHint;

  /// No description provided for @peopleUnknown.
  ///
  /// In de, this message translates to:
  /// **'Diese Person gibt es nicht, oder du bist es selbst.'**
  String get peopleUnknown;

  /// No description provided for @peopleVerify.
  ///
  /// In de, this message translates to:
  /// **'Bestätige zuerst deine E-Mail-Adresse.'**
  String get peopleVerify;

  /// No description provided for @peopleFailed.
  ///
  /// In de, this message translates to:
  /// **'Das hat nicht geklappt. Versuch es nochmals.'**
  String get peopleFailed;

  /// No description provided for @peopleOnStage.
  ///
  /// In de, this message translates to:
  /// **'Mit {names}'**
  String peopleOnStage(String names);

  /// No description provided for @peopleStages.
  ///
  /// In de, this message translates to:
  /// **'Etappen von {name}'**
  String peopleStages(String name);

  /// No description provided for @remindersTitle.
  ///
  /// In de, this message translates to:
  /// **'Erinnerungen'**
  String get remindersTitle;

  /// No description provided for @remindersOn.
  ///
  /// In de, this message translates to:
  /// **'Erinnerungen per E-Mail vor dem Start'**
  String get remindersOn;

  /// No description provided for @remindersHint.
  ///
  /// In de, this message translates to:
  /// **'Für dich und alle, die mitkommen; in der App auch auf dem Telefon.'**
  String get remindersHint;

  /// No description provided for @reminderBook.
  ///
  /// In de, this message translates to:
  /// **'In drei Wochen geht es los: Sind alle Übernachtungen gebucht?'**
  String get reminderBook;

  /// No description provided for @reminderWeather.
  ///
  /// In de, this message translates to:
  /// **'Übermorgen geht es los: Schau dir das Wetter an.'**
  String get reminderWeather;

  /// No description provided for @reminderStart.
  ///
  /// In de, this message translates to:
  /// **'Morgen geht es los. Gute Wanderung!'**
  String get reminderStart;

  /// No description provided for @friendsTitle.
  ///
  /// In de, this message translates to:
  /// **'Freunde'**
  String get friendsTitle;

  /// No description provided for @friendsIntro.
  ///
  /// In de, this message translates to:
  /// **'Freunde sehen gegenseitig ihre Profile, auch private, und ihre Wanderungen in den Neuigkeiten. Wem du folgst, von dem siehst du nur die öffentlichen Touren.'**
  String get friendsIntro;

  /// No description provided for @friendsInvite.
  ///
  /// In de, this message translates to:
  /// **'Freunde einladen'**
  String get friendsInvite;

  /// No description provided for @friendsSuggestions.
  ///
  /// In de, this message translates to:
  /// **'Leute, die du kennen könntest'**
  String get friendsSuggestions;

  /// No description provided for @friendsDismiss.
  ///
  /// In de, this message translates to:
  /// **'Nicht vorschlagen'**
  String get friendsDismiss;

  /// No description provided for @friendsDiscover.
  ///
  /// In de, this message translates to:
  /// **'Profile entdecken'**
  String get friendsDiscover;

  /// No description provided for @friendsMutual.
  ///
  /// In de, this message translates to:
  /// **'{n, plural, =1{{n} gemeinsamer Freund} other{{n} gemeinsame Freunde}}'**
  String friendsMutual(int n);

  /// No description provided for @friendsTours.
  ///
  /// In de, this message translates to:
  /// **'{n, plural, =1{{n} Tour} other{{n} Touren}}'**
  String friendsTours(int n);

  /// No description provided for @friendsSearch.
  ///
  /// In de, this message translates to:
  /// **'Personen suchen'**
  String get friendsSearch;

  /// No description provided for @friendsSearchHint.
  ///
  /// In de, this message translates to:
  /// **'Benutzername oder Name. Ohne Suche: wer zuletzt Touren veröffentlicht hat. Nur öffentliche Profile.'**
  String get friendsSearchHint;

  /// No description provided for @friendsNoneFound.
  ///
  /// In de, this message translates to:
  /// **'Niemand gefunden.'**
  String get friendsNoneFound;

  /// No description provided for @friendsIncoming.
  ///
  /// In de, this message translates to:
  /// **'Anfragen an dich'**
  String get friendsIncoming;

  /// No description provided for @friendsOutgoing.
  ///
  /// In de, this message translates to:
  /// **'Deine Anfragen'**
  String get friendsOutgoing;

  /// No description provided for @friendsList.
  ///
  /// In de, this message translates to:
  /// **'Deine Freunde'**
  String get friendsList;

  /// No description provided for @friendsEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Freunde. Lade Leute ein, mit denen du wanderst: über den Link werdet ihr Freunde, auch mit privatem Profil.'**
  String get friendsEmpty;

  /// No description provided for @friendAdd.
  ///
  /// In de, this message translates to:
  /// **'Als Freund hinzufügen'**
  String get friendAdd;

  /// No description provided for @friendRequested.
  ///
  /// In de, this message translates to:
  /// **'Anfrage gesendet'**
  String get friendRequested;

  /// No description provided for @friendWithdraw.
  ///
  /// In de, this message translates to:
  /// **'Zurückziehen'**
  String get friendWithdraw;

  /// No description provided for @friendWithdrawConfirm.
  ///
  /// In de, this message translates to:
  /// **'Anfrage an @{username} zurückziehen?'**
  String friendWithdrawConfirm(String username);

  /// No description provided for @friendAccept.
  ///
  /// In de, this message translates to:
  /// **'Annehmen'**
  String get friendAccept;

  /// No description provided for @friendDecline.
  ///
  /// In de, this message translates to:
  /// **'Ablehnen'**
  String get friendDecline;

  /// No description provided for @friendDeclineConfirm.
  ///
  /// In de, this message translates to:
  /// **'Anfrage von @{username} ablehnen?'**
  String friendDeclineConfirm(String username);

  /// No description provided for @friendFriends.
  ///
  /// In de, this message translates to:
  /// **'Befreundet'**
  String get friendFriends;

  /// No description provided for @friendRemove.
  ///
  /// In de, this message translates to:
  /// **'Freundschaft beenden'**
  String get friendRemove;

  /// No description provided for @commentDeleteConfirm.
  ///
  /// In de, this message translates to:
  /// **'Kommentar löschen?'**
  String get commentDeleteConfirm;

  /// No description provided for @friendRemoveConfirm.
  ///
  /// In de, this message translates to:
  /// **'Freundschaft mit @{username} beenden?'**
  String friendRemoveConfirm(String username);

  /// No description provided for @friendsLinkHint.
  ///
  /// In de, this message translates to:
  /// **'Wer den Link öffnet und annimmt, wird dein Freund – auch wenn dein Profil privat ist. In Alvyo kommt dabei keine Anfrage an: Schick den Link selbst, nur an Leute, die du kennst.'**
  String get friendsLinkHint;

  /// No description provided for @friendsInviteShare.
  ///
  /// In de, this message translates to:
  /// **'Lass uns auf Alvyo Freunde sein. Öffne den Link und tippe auf «Annehmen»:'**
  String get friendsInviteShare;

  /// No description provided for @friendsLinkRenew.
  ///
  /// In de, this message translates to:
  /// **'Neuen Link erzeugen'**
  String get friendsLinkRenew;

  /// No description provided for @profilePublic.
  ///
  /// In de, this message translates to:
  /// **'Öffentliches Profil'**
  String get profilePublic;

  /// No description provided for @profilePublicHint.
  ///
  /// In de, this message translates to:
  /// **'Andere finden dich in der Suche. Ein privates Profil sehen nur deine Freunde.'**
  String get profilePublicHint;

  /// No description provided for @shareHikes.
  ///
  /// In de, this message translates to:
  /// **'Wanderungen mit Freunden teilen'**
  String get shareHikes;

  /// No description provided for @shareHikesHint.
  ///
  /// In de, this message translates to:
  /// **'Deine Freunde sehen in ihren Neuigkeiten, wann du gewandert bist, mit Länge und Zeit.'**
  String get shareHikesHint;

  /// No description provided for @doneMark.
  ///
  /// In de, this message translates to:
  /// **'Als gewandert markieren'**
  String get doneMark;

  /// No description provided for @hikedAchievements.
  ///
  /// In de, this message translates to:
  /// **'Erfolge'**
  String get hikedAchievements;

  /// No description provided for @hikedCantons.
  ///
  /// In de, this message translates to:
  /// **'Kantone'**
  String get hikedCantons;

  /// No description provided for @hikedOfficial.
  ///
  /// In de, this message translates to:
  /// **'Offizielle Routen'**
  String get hikedOfficial;

  /// No description provided for @hikedOfficialNational.
  ///
  /// In de, this message translates to:
  /// **'National'**
  String get hikedOfficialNational;

  /// No description provided for @hikedOfficialRegional.
  ///
  /// In de, this message translates to:
  /// **'Regional'**
  String get hikedOfficialRegional;

  /// No description provided for @hikedOfficialLocal.
  ///
  /// In de, this message translates to:
  /// **'Lokal'**
  String get hikedOfficialLocal;

  /// No description provided for @hikedOfficialHandicap.
  ///
  /// In de, this message translates to:
  /// **'Hindernisfrei'**
  String get hikedOfficialHandicap;

  /// No description provided for @hikedSummits.
  ///
  /// In de, this message translates to:
  /// **'Gipfel'**
  String get hikedSummits;

  /// No description provided for @hikedHuts.
  ///
  /// In de, this message translates to:
  /// **'Hütten'**
  String get hikedHuts;

  /// No description provided for @hikedSharedMap.
  ///
  /// In de, this message translates to:
  /// **'Alle Wanderungen als Linien, ohne Titel und Daten und ohne die ersten und letzten 500 m.'**
  String get hikedSharedMap;

  /// No description provided for @hikedOf.
  ///
  /// In de, this message translates to:
  /// **'{done} von {total}'**
  String hikedOf(int done, int total);

  /// No description provided for @hikedMore.
  ///
  /// In de, this message translates to:
  /// **'und {count} weitere'**
  String hikedMore(int count);

  /// No description provided for @hikedBy.
  ///
  /// In de, this message translates to:
  /// **'Wanderungen von {name}'**
  String hikedBy(String name);

  /// No description provided for @shareHikedTitle.
  ///
  /// In de, this message translates to:
  /// **'Wer sieht, was ich gewandert bin?'**
  String get shareHikedTitle;

  /// No description provided for @shareStats.
  ///
  /// In de, this message translates to:
  /// **'Zahlen'**
  String get shareStats;

  /// No description provided for @shareMap.
  ///
  /// In de, this message translates to:
  /// **'Karte'**
  String get shareMap;

  /// No description provided for @shareNobody.
  ///
  /// In de, this message translates to:
  /// **'Nur ich'**
  String get shareNobody;

  /// No description provided for @shareFriends.
  ///
  /// In de, this message translates to:
  /// **'Freunde'**
  String get shareFriends;

  /// No description provided for @sharePublic.
  ///
  /// In de, this message translates to:
  /// **'Alle'**
  String get sharePublic;

  /// No description provided for @shareMapHint.
  ///
  /// In de, this message translates to:
  /// **'Die Karte zeigt alle deine Wanderungen als Linien, auch private Routen: ohne Titel und Daten und ohne die ersten und letzten 500 m. Sie verrät trotzdem, wo du unterwegs bist.'**
  String get shareMapHint;

  /// No description provided for @sharePrivateHint.
  ///
  /// In de, this message translates to:
  /// **'Bei einem privaten Profil sehen es auch mit «Alle» nur deine Freunde.'**
  String get sharePrivateHint;

  /// No description provided for @hikedTitle.
  ///
  /// In de, this message translates to:
  /// **'Meine Wanderungen'**
  String get hikedTitle;

  /// No description provided for @hikeDoneTitle.
  ///
  /// In de, this message translates to:
  /// **'Geschafft'**
  String get hikeDoneTitle;

  /// No description provided for @hikeDoneClose.
  ///
  /// In de, this message translates to:
  /// **'Fertig'**
  String get hikeDoneClose;

  /// No description provided for @hikedNewCanton.
  ///
  /// In de, this message translates to:
  /// **'Neu dabei: {cantons}'**
  String hikedNewCanton(String cantons);

  /// No description provided for @hikedPrivate.
  ///
  /// In de, this message translates to:
  /// **'Nur du siehst das, ausser du teilst es.'**
  String get hikedPrivate;

  /// No description provided for @hikedEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch nichts gewandert. Markiere eine Route als gewandert oder zeichne eine Wanderung auf.'**
  String get hikedEmpty;

  /// No description provided for @hikedAll.
  ///
  /// In de, this message translates to:
  /// **'Alle'**
  String get hikedAll;

  /// No description provided for @hikedHikes.
  ///
  /// In de, this message translates to:
  /// **'Wanderungen'**
  String get hikedHikes;

  /// No description provided for @hikedDistance.
  ///
  /// In de, this message translates to:
  /// **'Distanz'**
  String get hikedDistance;

  /// No description provided for @hikedAscent.
  ///
  /// In de, this message translates to:
  /// **'Aufstieg'**
  String get hikedAscent;

  /// No description provided for @hikedTime.
  ///
  /// In de, this message translates to:
  /// **'Zeit'**
  String get hikedTime;

  /// No description provided for @hikedHighest.
  ///
  /// In de, this message translates to:
  /// **'Höchster Punkt'**
  String get hikedHighest;

  /// No description provided for @hikedLongest.
  ///
  /// In de, this message translates to:
  /// **'Längste'**
  String get hikedLongest;

  /// No description provided for @doneAgain.
  ///
  /// In de, this message translates to:
  /// **'Nochmals gewandert'**
  String get doneAgain;

  /// No description provided for @doneRemove.
  ///
  /// In de, this message translates to:
  /// **'Nicht gewandert'**
  String get doneRemove;

  /// No description provided for @doneRemoveConfirm.
  ///
  /// In de, this message translates to:
  /// **'Markierung vom {date} entfernen?'**
  String doneRemoveConfirm(String date);

  /// No description provided for @doneByHike.
  ///
  /// In de, this message translates to:
  /// **'aufgezeichnet'**
  String get doneByHike;

  /// No description provided for @doneByStages.
  ///
  /// In de, this message translates to:
  /// **'alle Etappen erledigt'**
  String get doneByStages;

  /// No description provided for @doneFilterAll.
  ///
  /// In de, this message translates to:
  /// **'Alle'**
  String get doneFilterAll;

  /// No description provided for @doneFilterPlanned.
  ///
  /// In de, this message translates to:
  /// **'Geplant'**
  String get doneFilterPlanned;

  /// No description provided for @doneFilterDone.
  ///
  /// In de, this message translates to:
  /// **'Gewandert'**
  String get doneFilterDone;

  /// No description provided for @doneFilterNone.
  ///
  /// In de, this message translates to:
  /// **'Nichts in dieser Auswahl.'**
  String get doneFilterNone;

  /// No description provided for @doneOn.
  ///
  /// In de, this message translates to:
  /// **'Gewandert am {date}'**
  String doneOn(String date);

  /// No description provided for @breakdownTitle.
  ///
  /// In de, this message translates to:
  /// **'Wegbeschaffenheit'**
  String get breakdownTitle;

  /// No description provided for @breakdownTrail.
  ///
  /// In de, this message translates to:
  /// **'Wanderwegnetz'**
  String get breakdownTrail;

  /// No description provided for @breakdownSurface.
  ///
  /// In de, this message translates to:
  /// **'Belag'**
  String get breakdownSurface;

  /// No description provided for @breakdownWay.
  ///
  /// In de, this message translates to:
  /// **'Wegtyp'**
  String get breakdownWay;

  /// No description provided for @breakdownOther.
  ///
  /// In de, this message translates to:
  /// **'Andere'**
  String get breakdownOther;

  /// No description provided for @breakdownDetails.
  ///
  /// In de, this message translates to:
  /// **'Details in km'**
  String get breakdownDetails;

  /// No description provided for @trailWanderweg.
  ///
  /// In de, this message translates to:
  /// **'Wanderweg'**
  String get trailWanderweg;

  /// No description provided for @trailBergwanderweg.
  ///
  /// In de, this message translates to:
  /// **'Bergwanderweg'**
  String get trailBergwanderweg;

  /// No description provided for @trailAlpinwanderweg.
  ///
  /// In de, this message translates to:
  /// **'Alpinwanderweg'**
  String get trailAlpinwanderweg;

  /// No description provided for @trailNone.
  ///
  /// In de, this message translates to:
  /// **'Kein Wanderweg'**
  String get trailNone;

  /// No description provided for @surfacePaved.
  ///
  /// In de, this message translates to:
  /// **'Asphalt, Pflaster'**
  String get surfacePaved;

  /// No description provided for @surfaceGravel.
  ///
  /// In de, this message translates to:
  /// **'Kies, Schotter'**
  String get surfaceGravel;

  /// No description provided for @surfaceNatural.
  ///
  /// In de, this message translates to:
  /// **'Naturbelag'**
  String get surfaceNatural;

  /// No description provided for @surfaceUnknown.
  ///
  /// In de, this message translates to:
  /// **'Unbekannt'**
  String get surfaceUnknown;

  /// No description provided for @wayRoad.
  ///
  /// In de, this message translates to:
  /// **'Strasse'**
  String get wayRoad;

  /// No description provided for @wayTrack.
  ///
  /// In de, this message translates to:
  /// **'Fahrweg'**
  String get wayTrack;

  /// No description provided for @wayPath.
  ///
  /// In de, this message translates to:
  /// **'Pfad'**
  String get wayPath;

  /// No description provided for @waySteps.
  ///
  /// In de, this message translates to:
  /// **'Treppe'**
  String get waySteps;

  /// No description provided for @wayUnknown.
  ///
  /// In de, this message translates to:
  /// **'Unbekannt'**
  String get wayUnknown;

  /// No description provided for @offTrailTitle.
  ///
  /// In de, this message translates to:
  /// **'Kein offizieller Wanderweg'**
  String get offTrailTitle;

  /// No description provided for @offTrailAll.
  ///
  /// In de, this message translates to:
  /// **'Die ganze Route ({distance}) verläuft abseits markierter Wanderwege.'**
  String offTrailAll(String distance);

  /// No description provided for @inviteTitle.
  ///
  /// In de, this message translates to:
  /// **'{name} möchte mit dir befreundet sein'**
  String inviteTitle(String name);

  /// No description provided for @inviteText.
  ///
  /// In de, this message translates to:
  /// **'Werdet Freunde auf Alvyo: ihr seht eure Profile, auch private.'**
  String get inviteText;

  /// No description provided for @inviteAccept.
  ///
  /// In de, this message translates to:
  /// **'Annehmen'**
  String get inviteAccept;

  /// No description provided for @inviteDone.
  ///
  /// In de, this message translates to:
  /// **'Ihr seid jetzt Freunde.'**
  String get inviteDone;

  /// No description provided for @inviteInvalid.
  ///
  /// In de, this message translates to:
  /// **'Dieser Einladungslink gilt nicht mehr.'**
  String get inviteInvalid;

  /// No description provided for @inviteSelf.
  ///
  /// In de, this message translates to:
  /// **'Das ist dein eigener Link.'**
  String get inviteSelf;

  /// No description provided for @reachTitle.
  ///
  /// In de, this message translates to:
  /// **'Wie weit komme ich?'**
  String get reachTitle;

  /// No description provided for @reachBackHint.
  ///
  /// In de, this message translates to:
  /// **'Hin und zurück, bergauf und bergab je mit ihrer Zeit'**
  String get reachBackHint;

  /// No description provided for @routeSplit.
  ///
  /// In de, this message translates to:
  /// **'In Etappen aufteilen'**
  String get routeSplit;

  /// No description provided for @routeSplitIntro.
  ///
  /// In de, this message translates to:
  /// **'Aus dieser Route entsteht eine neue Etappentour. Die Route selbst bleibt, wie sie ist.'**
  String get routeSplitIntro;

  /// No description provided for @stagesPickHint.
  ///
  /// In de, this message translates to:
  /// **'Tippe auf die Karte oder das Höhenprofil, um eine Etappe dort zu teilen.'**
  String get stagesPickHint;

  /// No description provided for @stagesMerge.
  ///
  /// In de, this message translates to:
  /// **'Mit der nächsten Etappe verbinden'**
  String get stagesMerge;

  /// No description provided for @stagesEndAt.
  ///
  /// In de, this message translates to:
  /// **'bei {distance}'**
  String stagesEndAt(String distance);

  /// No description provided for @importAsRoute.
  ///
  /// In de, this message translates to:
  /// **'Als Route'**
  String get importAsRoute;

  /// No description provided for @importAsJoined.
  ///
  /// In de, this message translates to:
  /// **'Zu einer Route zusammenfügen'**
  String get importAsJoined;

  /// No description provided for @importAsRoutes.
  ///
  /// In de, this message translates to:
  /// **'Als einzelne Routen'**
  String get importAsRoutes;

  /// No description provided for @importAsJourney.
  ///
  /// In de, this message translates to:
  /// **'Als Etappentour – eine Etappe pro Track'**
  String get importAsJourney;

  /// No description provided for @importOutside.
  ///
  /// In de, this message translates to:
  /// **'ausserhalb CH/FL'**
  String get importOutside;

  /// No description provided for @importFile.
  ///
  /// In de, this message translates to:
  /// **'Datei (GPX, KML, TCX, FIT)'**
  String get importFile;

  /// No description provided for @importFileHint.
  ///
  /// In de, this message translates to:
  /// **'Mit Vorschau, als Route oder Etappentour'**
  String get importFileHint;

  /// No description provided for @importNotTrack.
  ///
  /// In de, this message translates to:
  /// **'Diese Datei enthält keine Spur, die Alvyo lesen kann (GPX, KML, TCX oder FIT).'**
  String get importNotTrack;

  /// No description provided for @reachWithinBack.
  ///
  /// In de, this message translates to:
  /// **'bis {hours} Stunden, hin und zurück'**
  String reachWithinBack(int hours);

  /// No description provided for @plannerVia.
  ///
  /// In de, this message translates to:
  /// **'Zwischenziel'**
  String get plannerVia;

  /// No description provided for @plannerSearchVia.
  ///
  /// In de, this message translates to:
  /// **'Zwischenziel suchen …'**
  String get plannerSearchVia;

  /// No description provided for @plannerRoundTrip.
  ///
  /// In de, this message translates to:
  /// **'Rundtour'**
  String get plannerRoundTrip;

  /// No description provided for @plannerReturn.
  ///
  /// In de, this message translates to:
  /// **'Zurück zum Start'**
  String get plannerReturn;

  /// No description provided for @plannerHelpTitle.
  ///
  /// In de, this message translates to:
  /// **'So geht\'s'**
  String get plannerHelpTitle;

  /// No description provided for @plannerHelpHide.
  ///
  /// In de, this message translates to:
  /// **'Ausblenden'**
  String get plannerHelpHide;

  /// No description provided for @plannerHelpStart.
  ///
  /// In de, this message translates to:
  /// **'Start'**
  String get plannerHelpStart;

  /// No description provided for @plannerHelpVia.
  ///
  /// In de, this message translates to:
  /// **'Zwischenziel'**
  String get plannerHelpVia;

  /// No description provided for @plannerHelpEnd.
  ///
  /// In de, this message translates to:
  /// **'Ziel'**
  String get plannerHelpEnd;

  /// No description provided for @plannerHelpMidpoint.
  ///
  /// In de, this message translates to:
  /// **'Ziehen: auf einen anderen Weg oder als Zwischenziel'**
  String get plannerHelpMidpoint;

  /// No description provided for @plannerHelpTap.
  ///
  /// In de, this message translates to:
  /// **'Tippe auf die Karte: ein neuer Punkt, er wird zum Ziel.'**
  String get plannerHelpTap;

  /// No description provided for @plannerHelpDrag.
  ///
  /// In de, this message translates to:
  /// **'Punkt ziehen: verschieben. Entfernen mit × in der Liste.'**
  String get plannerHelpDrag;

  /// No description provided for @plannerHelpRound.
  ///
  /// In de, this message translates to:
  /// **'Rundtour: einschalten und ein, zwei Punkte unterwegs setzen; der Weg führt zurück zum Start.'**
  String get plannerHelpRound;

  /// No description provided for @recordFollow.
  ///
  /// In de, this message translates to:
  /// **'Einer Tour folgen (optional)'**
  String get recordFollow;

  /// No description provided for @recordChooseTour.
  ///
  /// In de, this message translates to:
  /// **'Tour wählen'**
  String get recordChooseTour;

  /// No description provided for @recordWithoutTour.
  ///
  /// In de, this message translates to:
  /// **'Ohne Tour'**
  String get recordWithoutTour;

  /// No description provided for @recordNoTours.
  ///
  /// In de, this message translates to:
  /// **'Noch keine geplanten Touren. Plane eine unter «Planen».'**
  String get recordNoTours;

  /// No description provided for @devicesTitle.
  ///
  /// In de, this message translates to:
  /// **'Verbundene Geräte'**
  String get devicesTitle;

  /// No description provided for @devicesSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Apple Watch · Touren automatisch importieren'**
  String get devicesSubtitle;

  /// No description provided for @devicesSubtitleAndroid.
  ///
  /// In de, this message translates to:
  /// **'Uhr · Touren automatisch importieren'**
  String get devicesSubtitleAndroid;

  /// No description provided for @devicesWatch.
  ///
  /// In de, this message translates to:
  /// **'Apple Watch'**
  String get devicesWatch;

  /// No description provided for @devicesWatchAndroid.
  ///
  /// In de, this message translates to:
  /// **'Uhr'**
  String get devicesWatchAndroid;

  /// No description provided for @devicesWatchHint.
  ///
  /// In de, this message translates to:
  /// **'Wanderungen aus der Trainings-App, über Apple Health'**
  String get devicesWatchHint;

  /// No description provided for @devicesWatchHintAndroid.
  ///
  /// In de, this message translates to:
  /// **'Wanderungen von Garmin, Samsung, Wear OS und anderen, über Health Connect'**
  String get devicesWatchHintAndroid;

  /// No description provided for @devicesWatchAuto.
  ///
  /// In de, this message translates to:
  /// **'Neue Wanderungen automatisch importieren'**
  String get devicesWatchAuto;

  /// No description provided for @devicesWatchAutoHint.
  ///
  /// In de, this message translates to:
  /// **'Wenn du die App öffnest – Wanderungen ab jetzt'**
  String get devicesWatchAutoHint;

  /// No description provided for @devicesWatchAutoHintAndroid.
  ///
  /// In de, this message translates to:
  /// **'Wenn du die App öffnest – Wanderungen ab jetzt. Dafür muss Alvyo in Health Connect die Routen immer lesen dürfen.'**
  String get devicesWatchAutoHintAndroid;

  /// No description provided for @devicesWatchPick.
  ///
  /// In de, this message translates to:
  /// **'Wanderungen auswählen und importieren'**
  String get devicesWatchPick;

  /// No description provided for @profileAccount.
  ///
  /// In de, this message translates to:
  /// **'Konto'**
  String get profileAccount;

  /// No description provided for @accountPaceShort.
  ///
  /// In de, this message translates to:
  /// **'Wanderzeiten relativ zu den Wegweisern'**
  String get accountPaceShort;

  /// No description provided for @devicesWatchImported.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Wanderung von der Apple Watch importiert} other{{count} Wanderungen von der Apple Watch importiert}}'**
  String devicesWatchImported(int count);

  /// No description provided for @devicesWatchImportedAndroid.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Wanderung von der Uhr importiert} other{{count} Wanderungen von der Uhr importiert}}'**
  String devicesWatchImportedAndroid(int count);

  /// No description provided for @importTitle.
  ///
  /// In de, this message translates to:
  /// **'Importieren'**
  String get importTitle;

  /// No description provided for @importWatchHint.
  ///
  /// In de, this message translates to:
  /// **'Wanderungen, die du mit der Uhr aufgezeichnet hast'**
  String get importWatchHint;

  /// No description provided for @planDay.
  ///
  /// In de, this message translates to:
  /// **'Tagestour'**
  String get planDay;

  /// No description provided for @planMulti.
  ///
  /// In de, this message translates to:
  /// **'Mehrtägig'**
  String get planMulti;

  /// No description provided for @planReach.
  ///
  /// In de, this message translates to:
  /// **'Reichweite'**
  String get planReach;

  /// No description provided for @discoverSearchHint.
  ///
  /// In de, this message translates to:
  /// **'Ort oder Gipfel suchen'**
  String get discoverSearchHint;

  /// No description provided for @discoverSearchNone.
  ///
  /// In de, this message translates to:
  /// **'Nichts gefunden. Versuche einen anderen Namen.'**
  String get discoverSearchNone;

  /// No description provided for @discoverReachHint.
  ///
  /// In de, this message translates to:
  /// **'Reichweite ab Standort'**
  String get discoverReachHint;

  /// No description provided for @discoverPeaks.
  ///
  /// In de, this message translates to:
  /// **'Gipfel anschauen'**
  String get discoverPeaks;

  /// No description provided for @discoverPeaksHint.
  ///
  /// In de, this message translates to:
  /// **'Kamera auf den Horizont'**
  String get discoverPeaksHint;

  /// No description provided for @discoverFollowing.
  ///
  /// In de, this message translates to:
  /// **'Neuigkeiten'**
  String get discoverFollowing;

  /// No description provided for @discoverAll.
  ///
  /// In de, this message translates to:
  /// **'Alle'**
  String get discoverAll;

  /// No description provided for @discoverFollowingEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch nichts. Füge Freunde hinzu oder folge Leuten, deren Touren dich interessieren.'**
  String get discoverFollowingEmpty;

  /// No description provided for @discoverNearby.
  ///
  /// In de, this message translates to:
  /// **'In deiner Nähe'**
  String get discoverNearby;

  /// No description provided for @discoverNearbyNoPosition.
  ///
  /// In de, this message translates to:
  /// **'Erlaube den Standort, um Touren in deiner Nähe zu sehen.'**
  String get discoverNearbyNoPosition;

  /// No description provided for @discoverNearbyAllow.
  ///
  /// In de, this message translates to:
  /// **'Standort erlauben'**
  String get discoverNearbyAllow;

  /// No description provided for @discoverNearbyUnknown.
  ///
  /// In de, this message translates to:
  /// **'Dein Standort ist gerade nicht bekannt. Draussen oder mit WLAN findet ihn das Telefon meist schneller.'**
  String get discoverNearbyUnknown;

  /// No description provided for @openSettings.
  ///
  /// In de, this message translates to:
  /// **'Einstellungen öffnen'**
  String get openSettings;

  /// No description provided for @discoverNearbyEmpty.
  ///
  /// In de, this message translates to:
  /// **'Rund um dich ist noch keine Tour veröffentlicht. Auf der Karte findest du weitere.'**
  String get discoverNearbyEmpty;

  /// No description provided for @toursTitle.
  ///
  /// In de, this message translates to:
  /// **'Touren'**
  String get toursTitle;

  /// No description provided for @toursMap.
  ///
  /// In de, this message translates to:
  /// **'Karte'**
  String get toursMap;

  /// No description provided for @toursList.
  ///
  /// In de, this message translates to:
  /// **'Liste'**
  String get toursList;

  /// No description provided for @toursJourneys.
  ///
  /// In de, this message translates to:
  /// **'Etappentouren'**
  String get toursJourneys;

  /// No description provided for @toursShared.
  ///
  /// In de, this message translates to:
  /// **'Geteilt'**
  String get toursShared;

  /// No description provided for @toursEmptyPlanned.
  ///
  /// In de, this message translates to:
  /// **'Noch keine geplanten Touren. Plane eine Route oder eine Etappentour – sie erscheint dann hier.'**
  String get toursEmptyPlanned;

  /// No description provided for @toursEmptyHiked.
  ///
  /// In de, this message translates to:
  /// **'Noch nichts gewandert. Zeichne deine nächste Wanderung auf – sie erscheint dann hier.'**
  String get toursEmptyHiked;

  /// No description provided for @toursPlanAction.
  ///
  /// In de, this message translates to:
  /// **'Tour planen'**
  String get toursPlanAction;

  /// No description provided for @barDiscover.
  ///
  /// In de, this message translates to:
  /// **'Entdecken'**
  String get barDiscover;

  /// No description provided for @barPlan.
  ///
  /// In de, this message translates to:
  /// **'Planen'**
  String get barPlan;

  /// No description provided for @barTours.
  ///
  /// In de, this message translates to:
  /// **'Touren'**
  String get barTours;

  /// No description provided for @tourRoute.
  ///
  /// In de, this message translates to:
  /// **'Route'**
  String get tourRoute;

  /// No description provided for @tourJourney.
  ///
  /// In de, this message translates to:
  /// **'Etappentour'**
  String get tourJourney;

  /// No description provided for @tourSharedBy.
  ///
  /// In de, this message translates to:
  /// **'geteilt von'**
  String get tourSharedBy;

  /// No description provided for @tourBy.
  ///
  /// In de, this message translates to:
  /// **'von'**
  String get tourBy;

  /// No description provided for @peaksTitle.
  ///
  /// In de, this message translates to:
  /// **'Berge erkennen'**
  String get peaksTitle;

  /// No description provided for @peaksDownloadText.
  ///
  /// In de, this message translates to:
  /// **'Damit die App die Gipfel in der Kamera benennen kann, braucht sie einmal die Höhendaten der Schweiz und rundherum mit allen Gipfeln (etwa 9 MB). Danach geht es auch ohne Empfang.'**
  String get peaksDownloadText;

  /// No description provided for @peaksDownload.
  ///
  /// In de, this message translates to:
  /// **'Herunterladen'**
  String get peaksDownload;

  /// No description provided for @peaksDownloadFailed.
  ///
  /// In de, this message translates to:
  /// **'Das Herunterladen ging nicht. Versuche es nochmals.'**
  String get peaksDownloadFailed;

  /// No description provided for @peaksPreparing.
  ///
  /// In de, this message translates to:
  /// **'Wird vorbereitet …'**
  String get peaksPreparing;

  /// No description provided for @peaksComputing.
  ///
  /// In de, this message translates to:
  /// **'Berechne, was du von hier siehst …'**
  String get peaksComputing;

  /// No description provided for @peaksNoPosition.
  ///
  /// In de, this message translates to:
  /// **'Wo du stehst, ist nicht bekannt: erlaube den Standort.'**
  String get peaksNoPosition;

  /// No description provided for @peaksNoCamera.
  ///
  /// In de, this message translates to:
  /// **'Alvyo darf die Kamera nicht benutzen: erlaube sie in den Einstellungen.'**
  String get peaksNoCamera;

  /// No description provided for @peaksNoCompass.
  ///
  /// In de, this message translates to:
  /// **'Dieses Gerät hat keinen Kompass.'**
  String get peaksNoCompass;

  /// No description provided for @peaksCompass.
  ///
  /// In de, this message translates to:
  /// **'Kompass ungenau: bewege das Telefon ein paar Mal in einer Acht.'**
  String get peaksCompass;

  /// No description provided for @peaksAlign.
  ///
  /// In de, this message translates to:
  /// **'Passt die Linie nicht zum Horizont, zieh sie mit dem Finger dorthin.'**
  String get peaksAlign;

  /// No description provided for @peaksReset.
  ///
  /// In de, this message translates to:
  /// **'Zurücksetzen'**
  String get peaksReset;

  /// No description provided for @peaksDirection.
  ///
  /// In de, this message translates to:
  /// **'Richtung {azimuth}° · Neigung {elevation}°'**
  String peaksDirection(int azimuth, int elevation);

  /// No description provided for @reachAction.
  ///
  /// In de, this message translates to:
  /// **'Reichweite'**
  String get reachAction;

  /// No description provided for @reachIntro.
  ///
  /// In de, this message translates to:
  /// **'Tippe auf die Karte, suche einen Ort oder nimm deinen Standort: Die Flächen zeigen, wie weit du von dort in 2, 4 und 8 Stunden kommst, bei deinem Tempo und mit allen Auf- und Abstiegen.'**
  String get reachIntro;

  /// No description provided for @reachSearch.
  ///
  /// In de, this message translates to:
  /// **'Start suchen'**
  String get reachSearch;

  /// No description provided for @reachHere.
  ///
  /// In de, this message translates to:
  /// **'Mein Standort'**
  String get reachHere;

  /// No description provided for @reachNoPosition.
  ///
  /// In de, this message translates to:
  /// **'Dein Standort ist nicht bekannt. Erlaube den Standort in den Einstellungen oder tippe auf die Karte.'**
  String get reachNoPosition;

  /// No description provided for @reachStart.
  ///
  /// In de, this message translates to:
  /// **'Start: {place}'**
  String reachStart(String place);

  /// No description provided for @reachMapPoint.
  ///
  /// In de, this message translates to:
  /// **'Punkt auf der Karte'**
  String get reachMapPoint;

  /// No description provided for @reachBusy.
  ///
  /// In de, this message translates to:
  /// **'Berechne, wie weit du kommst …'**
  String get reachBusy;

  /// No description provided for @reachWithin.
  ///
  /// In de, this message translates to:
  /// **'bis {hours} Stunden'**
  String reachWithin(int hours);

  /// No description provided for @reachNote.
  ///
  /// In de, this message translates to:
  /// **'Ungefähr: Eine Fläche umfasst alles Erreichbare, auch Seen und weglose Hänge dazwischen. Die Zeiten folgen der Schweizer Wanderzeit nach Steigung, ohne Pausen.'**
  String get reachNote;

  /// No description provided for @reachPace.
  ///
  /// In de, this message translates to:
  /// **'Bei deinem Tempo: {pace}-mal die Zeit der Wegweiser.'**
  String reachPace(String pace);

  /// No description provided for @reachErrorNoPath.
  ///
  /// In de, this message translates to:
  /// **'Kein Weg in der Nähe dieses Punkts. Wähle einen Punkt auf oder nahe bei einem Weg.'**
  String get reachErrorNoPath;

  /// No description provided for @reachErrorBusy.
  ///
  /// In de, this message translates to:
  /// **'Zu viele Anfragen. Bitte kurz warten.'**
  String get reachErrorBusy;

  /// No description provided for @reachErrorOther.
  ///
  /// In de, this message translates to:
  /// **'Konnte nicht berechnet werden. Versuche es nochmals.'**
  String get reachErrorOther;

  /// No description provided for @reachPlanHere.
  ///
  /// In de, this message translates to:
  /// **'Hierhin planen'**
  String get reachPlanHere;

  /// No description provided for @reachStartHere.
  ///
  /// In de, this message translates to:
  /// **'Von hier aus neu'**
  String get reachStartHere;

  /// No description provided for @reachPlanHint.
  ///
  /// In de, this message translates to:
  /// **'Tippe in eine Fläche, um eine Route dorthin zu planen.'**
  String get reachPlanHint;

  /// No description provided for @reachDirFrom.
  ///
  /// In de, this message translates to:
  /// **'Von hier'**
  String get reachDirFrom;

  /// No description provided for @reachDirTo.
  ///
  /// In de, this message translates to:
  /// **'Hierher'**
  String get reachDirTo;

  /// No description provided for @reachIntroTo.
  ///
  /// In de, this message translates to:
  /// **'Suche ein Ziel oder tippe auf die Karte: Die Flächen zeigen, von wo du es in 2, 4 und 8 Stunden erreichst, bei deinem Tempo. Darin die Haltestellen und Hütten, von denen du losgehen kannst.'**
  String get reachIntroTo;

  /// No description provided for @reachSearchTo.
  ///
  /// In de, this message translates to:
  /// **'Ziel suchen'**
  String get reachSearchTo;

  /// No description provided for @reachTarget.
  ///
  /// In de, this message translates to:
  /// **'Ziel: {place}'**
  String reachTarget(String place);

  /// No description provided for @reachBusyTo.
  ///
  /// In de, this message translates to:
  /// **'Berechne, von wo du hinkommst …'**
  String get reachBusyTo;

  /// No description provided for @reachPlanFrom.
  ///
  /// In de, this message translates to:
  /// **'Von hier planen'**
  String get reachPlanFrom;

  /// No description provided for @reachTargetHere.
  ///
  /// In de, this message translates to:
  /// **'Neues Ziel hier'**
  String get reachTargetHere;

  /// No description provided for @reachPlanHintTo.
  ///
  /// In de, this message translates to:
  /// **'Tippe auf einen Ausgangspunkt oder in eine Fläche, um eine Route von dort zum Ziel zu planen.'**
  String get reachPlanHintTo;

  /// No description provided for @reachStarts.
  ///
  /// In de, this message translates to:
  /// **'Ausgangspunkte'**
  String get reachStarts;

  /// No description provided for @reachStartsHours.
  ///
  /// In de, this message translates to:
  /// **'Höchstens'**
  String get reachStartsHours;

  /// No description provided for @reachStartsGrade.
  ///
  /// In de, this message translates to:
  /// **'Bis'**
  String get reachStartsGrade;

  /// No description provided for @reachStartsKind.
  ///
  /// In de, this message translates to:
  /// **'Art'**
  String get reachStartsKind;

  /// No description provided for @reachStartsAll.
  ///
  /// In de, this message translates to:
  /// **'Alle'**
  String get reachStartsAll;

  /// No description provided for @reachStartsNone.
  ///
  /// In de, this message translates to:
  /// **'Keine Haltestelle oder Hütte passt.'**
  String get reachStartsNone;

  /// No description provided for @reachStartsMore.
  ///
  /// In de, this message translates to:
  /// **'Und {count} weitere auf der Karte.'**
  String reachStartsMore(int count);

  /// No description provided for @reachStartsNote.
  ///
  /// In de, this message translates to:
  /// **'Zeiten ungefähr, nach Steigung. Die genaue Wanderzeit zeigt die geplante Route.'**
  String get reachStartsNote;

  /// No description provided for @officialNational.
  ///
  /// In de, this message translates to:
  /// **'Nationale Route {number}'**
  String officialNational(String number);

  /// No description provided for @officialRegional.
  ///
  /// In de, this message translates to:
  /// **'Regionale Route {number}'**
  String officialRegional(String number);

  /// No description provided for @officialLocal.
  ///
  /// In de, this message translates to:
  /// **'Lokale Route {number}'**
  String officialLocal(String number);

  /// No description provided for @officialHandicap.
  ///
  /// In de, this message translates to:
  /// **'Hindernisfreie Route {number}'**
  String officialHandicap(String number);

  /// No description provided for @officialLink.
  ///
  /// In de, this message translates to:
  /// **'auf SchweizMobil'**
  String get officialLink;

  /// No description provided for @officialSource.
  ///
  /// In de, this message translates to:
  /// **'Offizielle Route von Wanderland Schweiz – Daten: ASTRA und SchweizMobil'**
  String get officialSource;

  /// No description provided for @discoverOriginAll.
  ///
  /// In de, this message translates to:
  /// **'Offizielle Routen und von Leuten'**
  String get discoverOriginAll;

  /// No description provided for @discoverOriginOnly.
  ///
  /// In de, this message translates to:
  /// **'Nur offizielle Routen'**
  String get discoverOriginOnly;

  /// No description provided for @discoverOriginNone.
  ///
  /// In de, this message translates to:
  /// **'Nur von Leuten'**
  String get discoverOriginNone;

  /// No description provided for @routeCopy.
  ///
  /// In de, this message translates to:
  /// **'Als eigene Route bearbeiten'**
  String get routeCopy;

  /// No description provided for @journeyCopy.
  ///
  /// In de, this message translates to:
  /// **'Als eigene Etappentour bearbeiten'**
  String get journeyCopy;

  /// No description provided for @copyFailed.
  ///
  /// In de, this message translates to:
  /// **'Das Kopieren hat nicht geklappt. Versuche es nochmals.'**
  String get copyFailed;

  /// No description provided for @tokensOnWebsite.
  ///
  /// In de, this message translates to:
  /// **'Zugriffstoken für KI-Assistenten verwaltest du auf alvyo.tellbow.ch.'**
  String get tokensOnWebsite;

  /// No description provided for @aboutTitle.
  ///
  /// In de, this message translates to:
  /// **'Über Alvyo'**
  String get aboutTitle;

  /// No description provided for @aboutIntro.
  ///
  /// In de, this message translates to:
  /// **'Alvyo ist eine offene Plattform, um Wanderungen in der Schweiz zu planen und zu teilen.'**
  String get aboutIntro;

  /// No description provided for @aboutDataTitle.
  ///
  /// In de, this message translates to:
  /// **'Daten'**
  String get aboutDataTitle;

  /// No description provided for @aboutDataIntro.
  ///
  /// In de, this message translates to:
  /// **'Alvyo zeigt Daten dieser Quellen; danke allen, die sie offen zur Verfügung stellen:'**
  String get aboutDataIntro;

  /// No description provided for @aboutSrcSwisstopo.
  ///
  /// In de, this message translates to:
  /// **'Bundesamt für Landestopografie swisstopo: Landeskarten, Luftbilder, Basiskarte, Höhenmodell swissALTI3D, Relief, Hangneigung, Wanderwege (swissTLM3D) und Kantonsgrenzen (swissBOUNDARIES3D)'**
  String get aboutSrcSwisstopo;

  /// No description provided for @aboutSrcAstra.
  ///
  /// In de, this message translates to:
  /// **'Bundesamt für Strassen ASTRA und SchweizMobil: die offiziellen Routen von Wanderland Schweiz, Sperrungen und Umleitungen von Wanderwegen'**
  String get aboutSrcAstra;

  /// No description provided for @aboutSrcBafu.
  ///
  /// In de, this message translates to:
  /// **'Bundesamt für Umwelt BAFU und Kantone: Wildruhezonen und eidgenössische Jagdbanngebiete'**
  String get aboutSrcBafu;

  /// No description provided for @aboutSrcVbs.
  ///
  /// In de, this message translates to:
  /// **'Eidgenössisches Departement für Verteidigung, Bevölkerungsschutz und Sport VBS: Schiessanzeigen'**
  String get aboutSrcVbs;

  /// No description provided for @aboutSrcMeteo.
  ///
  /// In de, this message translates to:
  /// **'Quelle: MeteoSchweiz – Wetterprognosen, Regenradar, Niederschlagsprognose (ICON-CH1) und Klimanormwerte'**
  String get aboutSrcMeteo;

  /// No description provided for @aboutSrcCopernicus.
  ///
  /// In de, this message translates to:
  /// **'Erstellt mit Informationen des Copernicus Land Monitoring Service der Europäischen Union: Schneebedeckung (HR-WSI, täglich, 60 m), von uns eingefärbt und auf die Schweiz zugeschnitten'**
  String get aboutSrcCopernicus;

  /// No description provided for @aboutSrcTransport.
  ///
  /// In de, this message translates to:
  /// **'opentransportdata.swiss: Fahrplan und Verbindungen (Open Journey Planner)'**
  String get aboutSrcTransport;

  /// No description provided for @aboutSrcBav.
  ///
  /// In de, this message translates to:
  /// **'Bundesamt für Verkehr BAV: Haltestellen des öffentlichen Verkehrs'**
  String get aboutSrcBav;

  /// No description provided for @aboutSrcOsm.
  ///
  /// In de, this message translates to:
  /// **'© OpenStreetMap-Mitwirkende: das Wegnetz für die Routenberechnung, Hütten, Unterkünfte, Orte und Gipfel'**
  String get aboutSrcOsm;

  /// No description provided for @aboutSrcMapterhorn.
  ///
  /// In de, this message translates to:
  /// **'Mapterhorn (aus Copernicus GLO-30, swissALTI3D und Höhenmodellen der Nachbarländer): Gelände für die 3D-Karte und «Berge erkennen» in der App'**
  String get aboutSrcMapterhorn;

  /// No description provided for @aboutSrcTerrain.
  ///
  /// In de, this message translates to:
  /// **'Terrain Tiles von Mapzen (EU-DEM: mit Daten von Copernicus erstellt, finanziert von der Europäischen Union; SRTM: U.S. Geological Survey): Steigungen für «Wie weit komme ich?»'**
  String get aboutSrcTerrain;

  /// No description provided for @aboutSrcHikingtime.
  ///
  /// In de, this message translates to:
  /// **'Wanderzeiten nach der Formel von SchweizMobil / Schweizer Wanderwege'**
  String get aboutSrcHikingtime;

  /// No description provided for @aboutSafety.
  ///
  /// In de, this message translates to:
  /// **'Wanderzeiten und Schwierigkeiten sind berechnete Richtwerte. Prüfe Wetter, Verhältnisse und die Signalisation vor Ort.'**
  String get aboutSafety;

  /// No description provided for @aboutCodeTitle.
  ///
  /// In de, this message translates to:
  /// **'Quellcode und Lizenzen'**
  String get aboutCodeTitle;

  /// No description provided for @aboutCode.
  ///
  /// In de, this message translates to:
  /// **'Alvyo ist freie Software unter der AGPL-3.0.'**
  String get aboutCode;

  /// No description provided for @aboutSourceLink.
  ///
  /// In de, this message translates to:
  /// **'Quellcode auf GitHub'**
  String get aboutSourceLink;

  /// No description provided for @aboutNoticeLink.
  ///
  /// In de, this message translates to:
  /// **'Quellen und Lizenzen von Code und Daten anderer (NOTICE)'**
  String get aboutNoticeLink;

  /// No description provided for @aboutLicenses.
  ///
  /// In de, this message translates to:
  /// **'Lizenzen der Bausteine dieser App'**
  String get aboutLicenses;

  /// No description provided for @aboutPrivacy.
  ///
  /// In de, this message translates to:
  /// **'Datenschutz'**
  String get aboutPrivacy;

  /// No description provided for @aboutPrivacyHint.
  ///
  /// In de, this message translates to:
  /// **'Was wir speichern und wohin Daten gehen – auf der Website'**
  String get aboutPrivacyHint;

  /// No description provided for @aboutOperator.
  ///
  /// In de, this message translates to:
  /// **'Betreiber und Kontakt'**
  String get aboutOperator;

  /// No description provided for @mapCreditLabel.
  ///
  /// In de, this message translates to:
  /// **'Quellenangaben der Karte'**
  String get mapCreditLabel;

  /// No description provided for @peaksCredit.
  ///
  /// In de, this message translates to:
  /// **'Gelände: Mapterhorn · Gipfel: © OpenStreetMap-Mitwirkende'**
  String get peaksCredit;

  /// No description provided for @gpsServiceTitle.
  ///
  /// In de, this message translates to:
  /// **'Wanderung läuft'**
  String get gpsServiceTitle;

  /// No description provided for @gpsServiceText.
  ///
  /// In de, this message translates to:
  /// **'Alvyo folgt deinem Standort, auch bei gesperrtem Bildschirm.'**
  String get gpsServiceText;

  /// No description provided for @channelReminders.
  ///
  /// In de, this message translates to:
  /// **'Erinnerungen an Etappentouren'**
  String get channelReminders;

  /// No description provided for @signupUsername.
  ///
  /// In de, this message translates to:
  /// **'Benutzername'**
  String get signupUsername;

  /// No description provided for @signupUsernameHint.
  ///
  /// In de, this message translates to:
  /// **'3–30 Zeichen: Kleinbuchstaben, Ziffern und _'**
  String get signupUsernameHint;

  /// No description provided for @signupUsernameTaken.
  ///
  /// In de, this message translates to:
  /// **'Dieser Benutzername ist vergeben.'**
  String get signupUsernameTaken;

  /// No description provided for @signupUsernameChars.
  ///
  /// In de, this message translates to:
  /// **'Nicht erlaubt: {chars}. Nur Kleinbuchstaben a–z, Ziffern und _.'**
  String signupUsernameChars(String chars);

  /// No description provided for @signupUsernameSpace.
  ///
  /// In de, this message translates to:
  /// **'Leerzeichen'**
  String get signupUsernameSpace;

  /// No description provided for @signupUsernameShort.
  ///
  /// In de, this message translates to:
  /// **'Zu kurz: mindestens 3 Zeichen.'**
  String get signupUsernameShort;

  /// No description provided for @signupUsernameLong.
  ///
  /// In de, this message translates to:
  /// **'Zu lang: höchstens 30 Zeichen.'**
  String get signupUsernameLong;

  /// No description provided for @signupEmailRejected.
  ///
  /// In de, this message translates to:
  /// **'Diese Adresse kann keine E-Mails empfangen oder ist eine Wegwerf-Adresse. Bitte nimm eine andere.'**
  String get signupEmailRejected;

  /// No description provided for @signupDisplayName.
  ///
  /// In de, this message translates to:
  /// **'Anzeigename'**
  String get signupDisplayName;

  /// No description provided for @signupDisplayNameMissing.
  ///
  /// In de, this message translates to:
  /// **'Gib einen Namen ein.'**
  String get signupDisplayNameMissing;

  /// No description provided for @signupPasswordHint.
  ///
  /// In de, this message translates to:
  /// **'Mindestens 10 Zeichen'**
  String get signupPasswordHint;

  /// No description provided for @signupSent.
  ///
  /// In de, this message translates to:
  /// **'Fast geschafft: Wir haben dir eine E-Mail an {email} geschickt. Bestätige darin deine Adresse, dann kannst du dich hier anmelden. Hast du schon ein Konto, steht in der E-Mail, wie du hineinkommst.'**
  String signupSent(String email);

  /// No description provided for @errorTooMany.
  ///
  /// In de, this message translates to:
  /// **'Zu viele Versuche. Bitte warte einen Moment.'**
  String get errorTooMany;

  /// No description provided for @statisticsTitle.
  ///
  /// In de, this message translates to:
  /// **'Statistik'**
  String get statisticsTitle;

  /// No description provided for @statisticsAsk.
  ///
  /// In de, this message translates to:
  /// **'Dürfen wir mit Google Analytics messen, welche Bereiche der App genutzt werden? Google erfährt nur die Art des Bildschirms (etwa «Route»), keine Titel, Orte oder Links, und keine Werbe-ID. Ohne deine Zustimmung erhält Google nichts.'**
  String get statisticsAsk;

  /// No description provided for @statisticsAccept.
  ///
  /// In de, this message translates to:
  /// **'Akzeptieren'**
  String get statisticsAccept;

  /// No description provided for @statisticsDecline.
  ///
  /// In de, this message translates to:
  /// **'Ablehnen'**
  String get statisticsDecline;

  /// No description provided for @statisticsGranted.
  ///
  /// In de, this message translates to:
  /// **'Zugestimmt'**
  String get statisticsGranted;

  /// No description provided for @statisticsDenied.
  ///
  /// In de, this message translates to:
  /// **'Abgelehnt'**
  String get statisticsDenied;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en', 'fr', 'it'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
