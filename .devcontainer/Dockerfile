FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

# Install baseline dependencies and Java 21
RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get -y install --no-install-recommends \
        curl \
        unzip \
        bash \
        ca-certificates \
        openjdk-21-jdk \
    && rm -rf /var/lib/apt/lists/*

# Set up Android Home environment variables (for runtime inside container)
ENV ANDROID_HOME="/opt/android-sdk"
ENV PATH="${PATH}:${ANDROID_HOME}/cmdline-tools/latest/bin:${ANDROID_HOME}/platform-tools"

# Download Command-Line Tools, accept licenses, and install SDK items
RUN mkdir -p ${ANDROID_HOME} && \
    curl -s https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip -o /tmp/commandlinetools.zip && \
    unzip -q /tmp/commandlinetools.zip -d /tmp/cmdline-tools && \
    mkdir -p ${ANDROID_HOME}/cmdline-tools/latest && \
    mv /tmp/cmdline-tools/cmdline-tools/* ${ANDROID_HOME}/cmdline-tools/latest/ && \
    rm -rf /tmp/commandlinetools.zip /tmp/cmdline-tools && \
    yes | ${ANDROID_HOME}/cmdline-tools/latest/bin/sdkmanager --licenses > /dev/null && \
    ${ANDROID_HOME}/cmdline-tools/latest/bin/sdkmanager "platform-tools" "platforms;android-35" "build-tools;35.0.0" && \
    chmod -R 777 ${ANDROID_HOME}