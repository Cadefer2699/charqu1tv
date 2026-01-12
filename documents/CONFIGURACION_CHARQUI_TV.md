# Guia de Configuracion - Charqui TV

Esta guia documenta todos los cambios necesarios para configurar una nueva version de la aplicacion Streamit y convertirla en **Charqui TV**.

---

## 1. Configuracion Principal (lib/configs.dart)

Archivo: `lib/configs.dart`

### Valores a modificar:

```dart
const APP_NAME = 'Charqui TV';
const APP_MINI_LOGO_URL = Assets.assetsAppMiniLogo;
const APP_LOGO_URL = Assets.assetsAppLogo;
const APP_FONT_FAMILY = 'Roboto';
const DEFAULT_LANGUAGE = 'en';

const API_VERSION = 3;

const DOMAIN_URL = "https://charquitv.com";
const BASE_URL = '$DOMAIN_URL/api/';

const APP_APPSTORE_URL = '';
const APP_PLAY_STORE_URL = 'https://play.google.com/store/apps/details?id=com.charquitv.charquitv';

const LOCAL_VIDEO_DOMAIN_URL = '$DOMAIN_URL/storage/streamit-laravel/';

const FIREBASE_SERVER_CLIENT_ID = '193933707768-jee8e3deh2kg82nfn55377v49rqr6kqo.apps.googleusercontent.com';
```

### Configuracion de Pais por defecto (Peru):

```dart
Country get defaultCountry => Country(
      phoneCode: '51',
      countryCode: 'PE',
      e164Sc: 51,
      geographic: true,
      level: 1,
      name: 'Peru',
      example: '970885131',
      displayName: 'Peru (PE) [+51]',
      displayNameNoCountryCode: 'Peru (PE)',
      e164Key: '51-PE-0',
      fullExampleWithPlusSign: '+51970885131',
    );
```

---

## 2. Configuracion Android

### 2.1 android/app/build.gradle

```groovy
android {
    namespace "com.charquitv.charquitv"
    compileSdkVersion 36
    ndkVersion "27.0.12077973"

    defaultConfig {
        applicationId "com.charquitv.charquitv"
        minSdkVersion flutter.minSdkVersion
        targetSdkVersion 36
        versionCode 37
        versionName "1.6.4"
    }
}
```

### 2.2 android/app/src/main/AndroidManifest.xml

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:tools="http://schemas.android.com/tools"
    package="com.charquitv.charquitv">
    
    <application
        android:label="Charqui TV"
        ...>
```

### 2.3 android/key.properties

```properties
storePassword=streamit2024
keyPassword=streamit2024
keyAlias=upload
storeFile=../upload-keystore.jks
```

**IMPORTANTE**: Asegurar que el archivo `upload-keystore.jks` este en la carpeta `android/`.

---

## 3. Configuracion iOS

### 3.1 ios/Runner/Info.plist

```xml
<key>CFBundleDisplayName</key>
<string>Charqui TV</string>

<key>CFBundleName</key>
<string>Charqui TV</string>
```

### 3.2 ios/Runner.xcodeproj/project.pbxproj

Buscar y reemplazar todas las instancias de:
- `PRODUCT_BUNDLE_IDENTIFIER` = `com.charquitv.charquitv`
- `PRODUCT_BUNDLE_IDENTIFIER` (ImageNotification) = `com.charquitv.charquitv.ImageNotification`

---

## 4. Firebase - google-services.json

Archivo: `google-services.json` (raiz del proyecto y `android/app/`)

### Datos de Firebase Charqui TV:

```json
{
  "project_info": {
    "project_number": "193933707768",
    "project_id": "charqui-tv",
    "storage_bucket": "charqui-tv.firebasestorage.app"
  },
  "client": [
    {
      "client_info": {
        "mobilesdk_app_id": "1:193933707768:android:eb1eb81fa6cf04e535ae0d",
        "android_client_info": {
          "package_name": "com.charquitv.charquitv"
        }
      }
    }
  ]
}
```

### FIREBASE_SERVER_CLIENT_ID

Buscar en google-services.json el objeto con `"client_type": 3` y copiar el `client_id`:

```dart
const FIREBASE_SERVER_CLIENT_ID = '193933707768-jee8e3deh2kg82nfn55377v49rqr6kqo.apps.googleusercontent.com';
```

---

## 5. Firebase - GoogleService-Info.plist (iOS)

Archivo: `GoogleService-Info.plist` (raiz del proyecto y `ios/Runner/`)

Descargar desde Firebase Console para iOS con Bundle ID: `com.charquitv.charquitv`

---

## 6. Imagenes y Logos

### 6.1 Assets Flutter

Copiar los siguientes archivos a `assets/`:

| Archivo | Descripcion |
|---------|-------------|
| `assets/app_logo.jpg` | Logo principal de la app (copiar desde logo.jpg de streamint-flutter) |
| `assets/app_mini_logo.jpg` | Mini logo de la app (copiar desde logo.jpg de streamint-flutter) |

**IMPORTANTE**: El logo debe estar en formato JPG. Actualizar `lib/generated/assets.dart`:
```dart
static const String assetsAppLogo = 'assets/app_logo.jpg';
static const String assetsAppMiniLogo = 'assets/app_mini_logo.jpg';
```

### 6.2 Carpeta logo_app

Crear estructura:
```
assets/logo_app/
    android/
        drawable-hdpi/logo.png
        drawable-mdpi/logo.png
        drawable-xhdpi/logo.png
        drawable-xxhdpi/logo.png
        drawable-xxxhdpi/logo.png
    ios/
        logo.png
        logo@2x.png
        logo@3x.png
```

### 6.3 Android Launcher Icons

Copiar a `android/app/src/main/res/`:

| Carpeta | Archivos |
|---------|----------|
| mipmap-hdpi/ | ic_launcher.png, ic_launcher_round.png, launcher_icon.png, launch_image.png |
| mipmap-mdpi/ | ic_launcher.png, ic_launcher_round.png, launcher_icon.png, launch_image.png |
| mipmap-xhdpi/ | ic_launcher.png, ic_launcher_round.png, launcher_icon.png, launch_image.png |
| mipmap-xxhdpi/ | ic_launcher.png, ic_launcher_round.png, launcher_icon.png, launch_image.png |
| mipmap-xxxhdpi/ | ic_launcher.png, ic_launcher_round.png, launcher_icon.png, launch_image.png |
| mipmap-anydpi-v26/ | launch_image.png |
| drawable-hdpi/ | ic_launcher_foreground.png |
| drawable-xhdpi/ | ic_launcher_foreground.png |
| drawable-xxhdpi/ | ic_launcher_foreground.png |
| drawable-xxxhdpi/ | ic_launcher_foreground.png |

**MUY IMPORTANTE - SPLASH SCREEN**: Los archivos `launch_image.png` en **TODAS** las carpetas mipmap deben ser el logo correcto (92738 bytes). Estos son los que se muestran en el splash screen al iniciar la app y están referenciados en:
- `android/app/src/main/res/drawable/launch_background.xml`
- `android/app/src/main/res/drawable-v21/launch_background.xml`

**Comando para actualizar launch_image.png:**
```powershell
$densities = @("mipmap-hdpi", "mipmap-mdpi", "mipmap-xhdpi", "mipmap-xxhdpi", "mipmap-xxxhdpi", "mipmap-anydpi-v26")
foreach ($d in $densities) {
    [System.IO.File]::Copy("ruta\logo.jpg", "ruta\android\app\src\main\res\$d\launch_image.png", $true)
}
```

**IMPORTANTE**: El archivo `logo.jpg` de streamint-flutter es el logo correcto de Charqui TV. Debe copiarse como:
- `assets/app_logo.jpg`
- `assets/app_mini_logo.jpg`
- `assets/logo.png`
- `assets/logo.jpg`

**Comando para copiar correctamente (PowerShell):**
```powershell
Copy-Item "ruta\streamint-flutter\assets\logo.jpg" "ruta\flutter-v2.0.0\assets\app_logo.jpg"
Copy-Item "ruta\streamint-flutter\assets\logo.jpg" "ruta\flutter-v2.0.0\assets\app_mini_logo.jpg"
```

Luego actualizar `lib/generated/assets.dart` con extension `.jpg`.

### 6.4 iOS App Icons

Copiar a `ios/Runner/Assets.xcassets/`:

**AppIcon.appiconset/**
- Icon-App-1024x1024@1x.png
- Icon-App-20x20@1x.png, @2x.png, @3x.png
- Icon-App-29x29@1x.png, @2x.png, @3x.png
- Icon-App-40x40@1x.png, @2x.png, @3x.png
- Icon-App-50x50@1x.png, @2x.png
- Icon-App-57x57@1x.png, @2x.png
- Icon-App-60x60@2x.png, @3x.png
- Icon-App-72x72@1x.png, @2x.png
- Icon-App-76x76@1x.png, @2x.png
- Icon-App-83.5x83.5@2x.png

**LaunchImage.imageset/**
- LaunchImage.png
- LaunchImage@2x.png
- LaunchImage@3x.png

---

## 7. pubspec.yaml

### Agregar assets de logo_app:

```yaml
flutter:
  assets:
    - assets/
    - assets/images/
    - assets/icons/
    - assets/flags/
    - assets/icons/top_10_icon/
    - assets/lottie/
    - assets/icons/social_media/
    - assets/icons/quality/
    - assets/images/walkthrough_images/
    - assets/images/watching_profile/
    - assets/logos/payment_logo/
    - assets/logo_app/android/drawable-hdpi/
    - assets/logo_app/android/drawable-mdpi/
    - assets/logo_app/android/drawable-xhdpi/
    - assets/logo_app/android/drawable-xxhdpi/
    - assets/logo_app/android/drawable-xxxhdpi/
    - assets/logo_app/ios/
```

### Configurar flutter_launcher_icons:

```yaml
flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/logo.jpg"
  adaptive_icon_background: "#FFFFFF"
  adaptive_icon_foreground: "assets/logo.jpg"
```

**IMPORTANTE**: Despues de copiar el logo.jpg a assets/, ejecutar:
```bash
flutter pub run flutter_launcher_icons
```

---

## 8. Generar Iconos de Launcher

Despues de copiar el logo correcto a `assets/logo.jpg`, ejecutar:

```bash
flutter pub run flutter_launcher_icons
```

Esto generara automaticamente:
- Todos los iconos de launcher para Android (ic_launcher.png en todas las densidades)
- Los adaptive icons (ic_launcher_foreground.png)
- Los iconos de launcher para iOS
- La configuracion en mipmap-anydpi-v26/ic_launcher.xml

---

## 9. Compilacion

### 8.1 Limpiar proyecto

```bash
flutter clean
flutter pub get
```

### 8.2 Generar iconos (si no se hizo antes)

```bash
flutter pub run flutter_launcher_icons
```

### 8.3 Generar APK Release

```bash
flutter build apk --release
```

### 8.4 Generar App Bundle (Play Store)

```bash
flutter build appbundle --release
```

### 8.5 Generar iOS (requiere Mac)

```bash
flutter build ios --release
```

---

## 10. Checklist de Verificacion

- [ ] `lib/configs.dart` - APP_NAME, DOMAIN_URL, URLs configuradas
- [ ] `lib/configs.dart` - FIREBASE_SERVER_CLIENT_ID correcto
- [ ] `lib/configs.dart` - defaultCountry configurado para Peru
- [ ] `lib/generated/assets.dart` - assetsAppLogo apunta a 'assets/app_logo.jpg'
- [ ] `android/app/build.gradle` - namespace y applicationId
- [ ] `android/app/build.gradle` - versionCode y versionName actualizados
- [ ] `android/app/src/main/AndroidManifest.xml` - package y label
- [ ] `android/key.properties` - credenciales del keystore
- [ ] `android/upload-keystore.jks` - archivo keystore presente
- [ ] `google-services.json` - Firebase Android configurado
- [ ] `GoogleService-Info.plist` - Firebase iOS configurado
- [ ] `ios/Runner/Info.plist` - CFBundleDisplayName y CFBundleName
- [ ] `ios/Runner.xcodeproj/project.pbxproj` - PRODUCT_BUNDLE_IDENTIFIER
- [ ] `assets/app_logo.jpg` - Logo principal (92738 bytes - logo correcto Charqui TV)
- [ ] `assets/app_mini_logo.jpg` - Mini logo
- [ ] `assets/logo.jpg` - Logo para flutter_launcher_icons
- [ ] `pubspec.yaml` - flutter_launcher_icons configurado con logo.jpg
- [ ] `flutter pub run flutter_launcher_icons` - Iconos generados
- [ ] `android/app/src/main/res/mipmap-*/ic_launcher.png` - Iconos actualizados
- [ ] `android/app/src/main/res/drawable-*/ic_launcher_foreground.png` - Foreground actualizados
- [ ] `ios/Runner/Assets.xcassets/AppIcon.appiconset/` - Iconos iOS actualizados
- [ ] `pubspec.yaml` - Assets de logo_app agregados
- [ ] `flutter clean && flutter pub get` ejecutado

---

## 10. Estructura de Archivos Modificados

```
streamit-laravel-flutter-v2.0.0/
    lib/
        configs.dart                    # Configuracion principal
        generated/
            assets.dart                 # Referencias a assets (auto-generado)
    android/
        app/
            build.gradle                # Package ID, versiones
            google-services.json        # Firebase Android
            src/main/
                AndroidManifest.xml     # Package, label
                res/
                    mipmap-*/           # Launcher icons
                    drawable-*/         # Foreground icons
        key.properties                  # Keystore config
        upload-keystore.jks             # Keystore file
    ios/
        Runner/
            Info.plist                  # Bundle name, display name
            Assets.xcassets/
                AppIcon.appiconset/     # iOS app icons
                LaunchImage.imageset/   # iOS launch images
            GoogleService-Info.plist    # Firebase iOS
        Runner.xcodeproj/
            project.pbxproj             # Bundle identifier
    assets/
        app_logo.png                    # Logo principal
        app_mini_logo.png               # Mini logo
        logo_app/
            android/drawable-*/logo.png # Logos Android
            ios/logo*.png               # Logos iOS
    google-services.json                # Firebase (copia en raiz)
    GoogleService-Info.plist            # Firebase iOS (copia en raiz)
    pubspec.yaml                        # Dependencias y assets
```

---

## 11. Solucion Definitiva del Problema de Logo

### Problema Identificado:
El icono de la aplicacion (launcher icon) que aparece en la lista de aplicaciones instaladas estaba mostrando el logo antiguo.

### Archivos que controlan el logo de la aplicacion:

1. **Icono principal (Launcher Icon):**
   - `android/app/src/main/res/mipmap-*/ic_launcher.png` (todas las densidades)
   - `android/app/src/main/res/drawable-*/ic_launcher_foreground.png` (para adaptive icons)

2. **Logo en splash screen:**
   - `android/app/src/main/res/mipmap-*/launch_image.png` (todas las densidades)
   - Referenciado en `drawable/launch_background.xml` y `drawable-v21/launch_background.xml`

3. **Logo dentro de la app:**
   - `assets/app_logo.jpg`
   - `assets/app_mini_logo.jpg`

### Solucion Paso a Paso:

1. **Copiar el logo correcto:**
```bash
# Copiar logo.jpg desde streamint-flutter a assets/
Copy-Item "ruta\streamint-flutter\assets\logo.jpg" "ruta\flutter-v2.0.0\assets\logo.jpg"
Copy-Item "ruta\streamint-flutter\assets\logo.jpg" "ruta\flutter-v2.0.0\assets\app_logo.jpg"
Copy-Item "ruta\streamint-flutter\assets\logo.jpg" "ruta\flutter-v2.0.0\assets\app_mini_logo.jpg"
```

2. **Actualizar pubspec.yaml:**
```yaml
flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/logo.jpg"
  adaptive_icon_background: "#FFFFFF"
  adaptive_icon_foreground: "assets/logo.jpg"
```

3. **Regenerar iconos de launcher:**
```bash
dart run flutter_launcher_icons
```

4. **Actualizar launch_image.png manualmente:**
```powershell
$densities = @("mipmap-hdpi", "mipmap-mdpi", "mipmap-xhdpi", "mipmap-xxhdpi", "mipmap-xxxhdpi", "mipmap-anydpi-v26")
foreach ($d in $densities) {
    Copy-Item "ruta\assets\logo.jpg" "ruta\android\app\src\main\res\$d\launch_image.png" -Force
}
```

5. **Limpiar y recompilar:**
```bash
# Eliminar carpetas build
Remove-Item -Path "android/app/build" -Recurse -Force
Remove-Item -Path "build" -Recurse -Force

# Limpiar Flutter
flutter clean
flutter pub get

# Compilar
flutter build apk --release
```

6. **IMPORTANTE - Desinstalar app anterior del dispositivo:**
```bash
# El sistema Android cachea los iconos. Desinstalar completamente la app antigua:
# Desde el dispositivo: Desinstalar manualmente desde Configuracion > Apps
# O usar adb (si está disponible): adb uninstall com.charquitv.charquitv
```

7. **Instalar la nueva version:**
```bash
flutter install
# O instalar el APK manualmente desde el dispositivo
```

### Verificacion Final:

Despues de seguir todos los pasos, verificar que:
- [ ] `assets/logo.jpg` tiene 92738 bytes (logo correcto Charqui TV)
- [ ] `android/app/src/main/res/mipmap-hdpi/ic_launcher.png` se actualizo hoy
- [ ] `android/app/src/main/res/drawable-hdpi/ic_launcher_foreground.png` se actualizo hoy  
- [ ] `android/app/src/main/res/mipmap-hdpi/launch_image.png` tiene 92738 bytes
- [ ] La app anterior fue completamente desinstalada del dispositivo
- [ ] La nueva instalacion muestra el logo correcto de Charqui TV

---

## 12. Notas Importantes

1. **Keystore**: El archivo `upload-keystore.jks` debe ser el mismo usado para firmar versiones anteriores publicadas en Play Store.

2. **Firebase**: Crear proyecto en Firebase Console con package name `com.charquitv.charquitv` y descargar ambos archivos de configuracion.

3. **Version**: Incrementar `versionCode` en cada release.

4. **SHA-1/SHA-256**: Agregar los fingerprints del keystore en Firebase Console para que funcione Google Sign-In.

5. **iOS**: Requiere Mac con Xcode para compilar y firmar.
