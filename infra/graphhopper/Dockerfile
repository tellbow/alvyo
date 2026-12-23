# GraphHopper's released jar, and Alvyo's endpoint (src/) compiled against it.
FROM eclipse-temurin:25-jdk@sha256:a3004be8af9de358fb952d3535a3c3475d16d32430b9dff29f91a6fb8f9c8677 AS build
ARG GH_VERSION=11.0
ARG GH_SHA1=4cba3d3bbdc8572f7bc6ecd6ffebf8ff6d394ce4
RUN apt-get update \
 && apt-get install -y --no-install-recommends curl \
 && rm -rf /var/lib/apt/lists/* \
 && curl -fsSL -o /opt/graphhopper.jar \
    "https://repo1.maven.org/maven2/com/graphhopper/graphhopper-web/${GH_VERSION}/graphhopper-web-${GH_VERSION}.jar" \
 && echo "${GH_SHA1}  /opt/graphhopper.jar" | sha1sum -c -
COPY src /src
RUN javac --release 25 -cp /opt/graphhopper.jar -d /classes $(find /src -name '*.java') \
 && jar cf /opt/alvyo-graphhopper.jar -C /classes .

FROM eclipse-temurin:25-jre@sha256:daac5882d913911e9e6a8636545b89fa774963a97a2f18f57825d288246ff15a
# curl for the health check and the agent below.
RUN apt-get update \
 && apt-get install -y --no-install-recommends curl \
 && rm -rf /var/lib/apt/lists/*
COPY --from=build /opt/graphhopper.jar /opt/alvyo-graphhopper.jar /opt/
# OpenTelemetry agent: GraphHopper itself times nothing per request. Off
# unless JAVA_OPTS adds -javaagent:/opt/opentelemetry-javaagent.jar (production).
ARG OTEL_AGENT_VERSION=2.31.1
ARG OTEL_AGENT_SHA1=1980f46fddc489e5c989d8369e655999455643ea
RUN curl -fsSL -o /opt/opentelemetry-javaagent.jar \
    "https://repo1.maven.org/maven2/io/opentelemetry/javaagent/opentelemetry-javaagent/${OTEL_AGENT_VERSION}/opentelemetry-javaagent-${OTEL_AGENT_VERSION}.jar" \
 && echo "${OTEL_AGENT_SHA1}  /opt/opentelemetry-javaagent.jar" | sha1sum -c -
COPY config.yml /opt/graphhopper/config.yml
COPY custom_models /opt/graphhopper/custom_models
WORKDIR /opt/graphhopper
# Not root: GraphHopper writes only below /data (graph, elevation cache);
# uid 1000 (the base image's «ubuntu») owns that volume, as for data-import.
USER 1000:1000
EXPOSE 8989 8990
# `server` imports the OSM file on first start when no graph exists yet.
ENTRYPOINT ["sh", "-c", "exec java $JAVA_OPTS -cp /opt/graphhopper.jar:/opt/alvyo-graphhopper.jar ch.alvyo.graphhopper.AlvyoApplication server /opt/graphhopper/config.yml"]
