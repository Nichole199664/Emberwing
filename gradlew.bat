@rem
@rem Gradle startup script for Windows (Emberwing Android Project).
@rem Note: gradle/wrapper/gradle-wrapper.jar is NOT bundled because the build
@rem sandbox is offline. Open in Android Studio (auto-syncs Gradle 8.9), run
@rem `gradle wrapper`, or push to GitHub to build via build-apk.yml.
@rem
@if "%DEBUG%"=="" @echo off
setlocal enabledelayedexpansion

set "APP_HOME=%~dp0"
set "DEFAULT_JVM_OPTS=-Xmx64m -Xms64m"
set "CLASSPATH=%APP_HOME%gradle\wrapper\gradle-wrapper.jar"

if not exist "%CLASSPATH%" (
    where gradle >nul 2>&1
    if !ERRORLEVEL! equ 0 (
        echo gradle-wrapper.jar not found yet; falling back to system gradle.
        gradle %*
        exit /b !ERRORLEVEL!
    ) else (
        echo ERROR: gradle\wrapper\gradle-wrapper.jar is not present yet. 1>&2
        echo Open this project in Android Studio, run "gradle wrapper", or use GitHub Actions. 1>&2
        exit /b 1
    )
)

if defined JAVA_HOME (
    set "JAVA_EXE=%JAVA_HOME%\bin\java.exe"
) else (
    set "JAVA_EXE=java.exe"
)

"%JAVA_EXE%" %DEFAULT_JVM_OPTS% %JAVA_OPTS% %GRADLE_OPTS% -classpath "%CLASSPATH%" org.gradle.wrapper.GradleWrapperMain %*
exit /b %ERRORLEVEL%
