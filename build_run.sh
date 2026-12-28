#!/bin/bash
cd "$HOME/Documents/WorkBuddy/InstallerX-Revived-HyperOS-Module"
export JAVA_HOME="$HOME/Documents/WorkBuddy/tools/jdk25"
export ANDROID_HOME="$HOME/Documents/WorkBuddy/tools/android-sdk"
export PATH="$JAVA_HOME/bin:$ANDROID_HOME/platform-tools:$PATH"
export SIGNING_STORE_PASSWORD="$(cat .signing_pass)"
export SIGNING_KEY_ALIAS=installerx
export SIGNING_KEY_PASSWORD="$(cat .signing_pass)"
export SIGNING_KEY_STORE_BASE64="$(openssl base64 -A -in module.jks)"
export TAG=26.12.02dca3c
export GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0="http.https://github.com.proxy" GIT_CONFIG_VALUE_0=""
exec ./local-build.sh
