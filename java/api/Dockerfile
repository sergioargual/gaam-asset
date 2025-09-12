### BUILD ###
FROM maven:3.8.6-openjdk-8-slim as builder
WORKDIR /app
COPY api/pom.xml .
# Descomentar sólo si no ha cambiado el pom.xml
RUN mvn dependency:go-offline
COPY api/src/ /app/src/
COPY common/ /app/common/
RUN mvn package -Dmaven.test.skip

### RUN ###
FROM eclipse-temurin:8-jdk-focal

USER root

# Install system dependencies
RUN set -e; \
    apt-get update -y && apt-get install -y \
    gnupg2 \
    tini \
    lsb-release; \
    gcsFuseRepo=gcsfuse-`lsb_release -c -s`; \
    echo "deb https://packages.cloud.google.com/apt $gcsFuseRepo main" | \
    tee /etc/apt/sources.list.d/gcsfuse.list; \
    curl https://packages.cloud.google.com/apt/doc/apt-key.gpg | \
    apt-key add -; \
    apt-get update; \
    apt-get install -y gcsfuse && apt-get clean

ENV WEB bmt-autoexport.war

COPY credential-pre.json ./credential.json
ENV GOOGLE_APPLICATION_CREDENTIALS ./credential.json

COPY credential-pre-kiosko.json ./credential-pre-kiosko.json
ENV GOOGLE_COMPOSER_CREDENTIALS ./credential-pre-kiosko.json

COPY credential-prod-bigdata.json ./credential-prod-bigdata.json
ENV GOOGLE_BIGQUERY_CREDENTIAL_PATH ./credential-prod-bigdata.json

# Copy the jar to the production image from the builder stage.
COPY --from=builder /app/target/*.war $WEB

# Set fallback mount directory
ENV MNT_DIR /mnt/bucket
ENV BUCKET lz-bmes-pre-kiosco-autoexport

# Create mount directory for service
RUN mkdir -p $MNT_DIR

# Copy the statup script
COPY gcsfuse_run.sh ./gcsfuse_run.sh
RUN chmod +x ./gcsfuse_run.sh

# Use tini to manage zombie processes and signal forwarding
# https://github.com/krallin/tini
ENTRYPOINT ["/usr/bin/tini", "--"]
EXPOSE 8080

# Run the web service on container startup.
CMD ["/gcsfuse_run.sh"]