#!/usr/bin/env bash
# ============================================================
#  Perito · Laudo — COMPILAR O APK DO CELULAR (Android)
#  Gera o app de CAMPO (fotos, medicoes, vistoria) que
#  sincroniza com o PC por WiFi e funciona offline.
#  Rode no Linux, Mac ou Windows+WSL:
#     bash build/build-apk.sh
#  Requisitos: Node 18/20, Java (JDK) 17, Android SDK.
# ============================================================
set -e
cd "$(dirname "$0")/.."   # raiz do projeto

echo "== Perito.Laudo :: compilando o APK de campo =="

command -v node >/dev/null || { echo "ERRO: Node.js nao encontrado. Instale o Node 18/20 (https://nodejs.org)."; exit 1; }
command -v java >/dev/null || { echo "ERRO: Java (JDK) nao encontrado. Instale o JDK 17 (Temurin: https://adoptium.net)."; exit 1; }
SDK="${ANDROID_SDK_ROOT:-$ANDROID_HOME}"
if [ -z "$SDK" ] || [ ! -d "$SDK" ]; then
  echo "ERRO: Android SDK nao encontrado."
  echo "Defina ANDROID_SDK_ROOT apontando para o SDK (ex.: ~/Android/Sdk) e rode de novo."
  echo "Sem Android Studio? Use os 'Command line tools' e instale: platform-tools, build-tools e platforms;android-34."
  exit 1
fi
echo "Node: $(node -v) | Java: ok | SDK: $SDK"

echo "Montando a pasta web (www) = app de campo..."
rm -rf www && mkdir -p www
cp campo.html www/index.html
cp manifest.webmanifest sw.js icon-192.png icon-512.png www/

echo "Instalando Capacitor..."
npm install --no-save @capacitor/core@6 @capacitor/cli@6 @capacitor/android@6

[ -d android ] || npx cap add android

echo "Liberando HTTP local (cleartext) para a sincronizacao WiFi..."
MAN=android/app/src/main/AndroidManifest.xml
grep -q usesCleartextTraffic "$MAN" || sed -i 's/<application/<application android:usesCleartextTraffic="true"/' "$MAN"

echo "sdk.dir=$SDK" > android/local.properties
yes | "$SDK/cmdline-tools/latest/bin/sdkmanager" --licenses >/dev/null 2>&1 || true

npx cap sync android

echo "Compilando o APK (debug)..."
cd android
chmod +x gradlew
./gradlew assembleDebug --no-daemon
cd ..

OUT="android/app/build/outputs/apk/debug/app-debug.apk"
cp "$OUT" Perito-Campo.apk
echo ""
echo "== PRONTO! APK gerado: ./Perito-Campo.apk =="
ls -la Perito-Campo.apk
echo "Envie este arquivo ao celular e instale (permita 'fontes desconhecidas')."
