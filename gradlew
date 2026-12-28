#!/bin/sh
#
# Gradle start up script for POSIX generated for Emberwing Android Project.
# Note: gradle/wrapper/gradle-wrapper.jar is NOT bundled because this sandbox
# is offline. Open in Android Studio or run `gradle wrapper` once online, or
# use the included GitHub Actions workflow (.github/workflows/build-apk.yml).
#

APP_HOME=$( cd -P "$( dirname "$0" )" >/dev/null 2>&1 && pwd ) || exit
DEFAULT_JVM_OPTS='"-Xmx64m" "-Xms64m"'
CLASSPATH="$APP_HOME/gradle/wrapper/gradle-wrapper.jar"

if [ ! -f "$CLASSPATH" ]; then
    if command -v gradle >/dev/null 2>&1; then
        echo "gradle-wrapper.jar not found yet; falling back to system gradle."
        exec gradle "$@"
    else
        echo "ERROR: gradle/wrapper/gradle-wrapper.jar is not present yet." >&2
        echo "Open this project in Android Studio (auto-syncs Gradle 8.9), run 'gradle wrapper'," >&2
        echo "or push to GitHub to build via .github/workflows/build-apk.yml." >&2
        exit 1
    fi
fi

# Determine the Java command to use
if [ -n "$JAVA_HOME" ]; then
    if [ -x "$JAVA_HOME/jre/sh/java" ]; then
        JAVACMD="$JAVA_HOME/jre/sh/java"
    else
        JAVACMD="$JAVA_HOME/bin/java"
    fi
    if [ ! -x "$JAVACMD" ]; then
        echo "ERROR: JAVA_HOME is set to an invalid directory: $JAVA_HOME" >&2
        exit 1
    fi
else
    JAVACMD="java"
    if ! command -v "$JAVACMD" >/dev/null 2>&1; then
        echo "ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH." >&2
        exit 1
    fi
fi

exec "$JAVACMD" $DEFAULT_JVM_OPTS $JAVA_OPTS $GRADLE_OPTS -classpath "$CLASSPATH" org.gradle.wrapper.GradleWrapperMain "$@"
