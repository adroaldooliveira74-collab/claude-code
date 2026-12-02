#!/usr/bin/env bash
# ============================================================
#  Perito · Laudo — COMPILAR TUDO (Linux / Mac / Windows+WSL)
#  Gera o APK do celular e o app de PC (AppImage no Linux;
#  no Windows use build\build-pc-windows.ps1 para o instalador).
#     bash build/build-tudo.sh
# ============================================================
set -e
cd "$(dirname "$0")/.."

echo "===== 1/2 :: APK do celular ====="
bash build/build-apk.sh

echo ""
echo "===== 2/2 :: App do PC ====="
command -v node >/dev/null || { echo "Node nao encontrado — pulei o app de PC."; exit 0; }
npm install
case "$(uname -s)" in
  Linux)   npx electron-builder --linux AppImage --publish never ;;
  Darwin)  npx electron-builder --mac dmg --publish never ;;
  *)       echo "No Windows, use: powershell -ExecutionPolicy Bypass -File build\\build-pc-windows.ps1" ;;
esac
echo ""
echo "== PRONTO! Veja a pasta dist\\ (PC) e ./Perito-Campo.apk (celular). =="
