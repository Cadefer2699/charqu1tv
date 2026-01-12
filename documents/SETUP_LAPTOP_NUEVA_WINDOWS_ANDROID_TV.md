# Setup desde cero (Windows) - Charqui TV (Flutter / Android TV)

Este documento describe todo lo necesario para preparar una laptop nueva (sin nada instalado) y poder compilar este proyecto Flutter para Android/Android TV, incluyendo APK y AAB en modo release.

## Versiones recomendadas (probadas con este proyecto)

- Flutter (stable): **3.38.6**
  - Link: https://docs.flutter.dev/get-started/install/windows
- Dart (incluido con Flutter): **3.10.7**
- Java (JDK): **17**
  - Link (Temurin / Adoptium 17 LTS): https://adoptium.net/temurin/releases/?version=17
  - Alternativa: usar el JDK embebido que trae Android Studio (recomendado para evitar inconsistencias)
- Gradle Wrapper del proyecto: **8.14.3**
  - Se descarga automáticamente por el wrapper (no necesitas instalar Gradle manualmente).
  - Ref: `android/gradle/wrapper/gradle-wrapper.properties`
- Android SDK:
  - compileSdk/targetSdk del proyecto: **36**
  - Instalar Android SDK Platform API **36** desde Android Studio (SDK Manager)

Notas:
- El proyecto actualmente tiene `ndkVersion "27.0.12077973"` en `android/app/build.gradle`.
- Algunos plugins pueden pedir NDK **28.2.13676358** (warning típico del plugin `speech_to_text`). Si aparece, ver sección “NDK”.

## 1) Instalar herramientas base

### 1.1 Git
- Descargar: https://git-scm.com/download/win

### 1.2 Flutter SDK
- Instalación oficial Windows: https://docs.flutter.dev/get-started/install/windows
- Recomendación de ubicación:
  - `C:\src\flutter`
- Agregar al PATH:
  - `C:\src\flutter\bin`

Verificar:
- `flutter --version`
- `flutter doctor`

### 1.3 Android Studio
- Descargar: https://developer.android.com/studio

Durante/tras instalar, en **SDK Manager** instalar:
- SDK Platforms:
  - Android API **36** (recomendado para este proyecto)
- SDK Tools:
  - Android SDK Platform-Tools
  - Android SDK Command-line Tools (latest)
  - Android SDK Build-Tools (última)
  - Android Emulator (opcional)

### 1.4 Java (JDK 17)
Opción A (recomendada): usar el JDK embebido de Android Studio.

Opción B: instalar JDK 17:
- Temurin 17 LTS: https://adoptium.net/temurin/releases/?version=17

Verificar:
- `java -version`

## 2) Variables de entorno (Windows)

Recomendado configurar:
- `ANDROID_SDK_ROOT` apuntando a tu SDK, ejemplo típico:
  - `C:\Users\<usuario>\AppData\Local\Android\Sdk`

Agregar al PATH:
- `%ANDROID_SDK_ROOT%\platform-tools`
- `%ANDROID_SDK_ROOT%\cmdline-tools\latest\bin`

Luego:
- `flutter doctor --android-licenses`
- `flutter doctor`

## 3) Abrir el proyecto

Clonar o copiar el proyecto, luego:
- Ir a la carpeta del proyecto:
  - `streamit-laravel-flutter-v2.0.0`

Ejecutar:
- `flutter clean`
- `flutter pub get`

## 4) Archivos que debes tener para Release (obligatorio)

Para compilar Release y firmar (APK/AAB) normalmente necesitas:
- `android/app/key.properties`
- El archivo keystore que referencia `key.properties` (por ejemplo `.jks`)
- `android/app/google-services.json` (si usa Firebase)

Recomendación:
- En una laptop nueva, suele fallar release si `key.properties` apunta a una ruta que no existe.
  - Ajustar la ruta `storeFile` dentro de `key.properties` para que coincida con la ubicación real del keystore.

## 5) Compilar

### 5.1 APK Release
- Comando:
  - `flutter build apk --release`
- Salida:
  - `build/app/outputs/flutter-apk/app-release.apk`

### 5.2 AAB Release (Play Console)
- Comando:
  - `flutter build appbundle --release`
- Salida:
  - `build/app/outputs/bundle/release/app-release.aab`

## 6) Android TV (pruebas)

### 6.1 Dispositivo físico
- Activar “Opciones de desarrollador” en la TV
- Activar “Depuración USB” (o depuración por red)

Comandos útiles:
- Ver dispositivos:
  - `adb devices`

### 6.2 Emulador
- Instalar Android Emulator desde Android Studio
- Crear un AVD de TV (Google TV / Android TV) si necesitas emulación

## 7) NDK (si aparece warning del plugin speech_to_text)

Si al compilar ves un mensaje tipo:
- “requires Android NDK 28.2.13676358”

Solución recomendada:
- Instalar NDK 28.2.13676358 desde Android Studio (SDK Manager → SDK Tools → NDK)
- Ajustar `ndkVersion` en `android/app/build.gradle` a:
  - `ndkVersion = "28.2.13676358"`

## 8) Checklist rápido (laptop nueva)

- `flutter --version` devuelve 3.38.6
- `java -version` devuelve Java 17
- `flutter doctor` sin errores en Android toolchain
- Android SDK API 36 instalado
- `android/app/key.properties` y keystore correctos
- `android/app/google-services.json` presente (si aplica)
- `flutter clean` + `flutter pub get` exitosos
- `flutter build apk --release` exitoso
- `flutter build appbundle --release` exitoso
