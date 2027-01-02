#!/usr/bin/env bash

#
# Install OpenJDK, as Eclipse Temurin builds, using mise.
#
# https://openjdk.org/
# https://adoptium.net/temurin/releases/
# https://mise.jdx.dev/lang/java.html
#
# Depends on `exec/mise.sh`.
#
#

print_step "Installing OpenJDKs via mise."

# The first version listed is the global default, which also sets `JAVA_HOME` in
# shells where mise is activated. LTS versions 21 and 17 are installed. To add
# v11 or v8, append `java@temurin-11` or `java@temurin-8`.
mise use --global java@temurin-21.0.4+7.0.LTS java@temurin-17.0.12+7

java --version
