# ============================================================
#  Perito · Laudo — COMPILAR O APLICATIVO DO PC (Windows)
#  Gera o INSTALADOR (Setup) e a versao PORTATIL, com o
#  servidor de sincronizacao WiFi embutido (uso offline).
#  Rode no Windows: botao direito > "Executar com PowerShell"
#  ou:  powershell -ExecutionPolicy Bypass -File build\build-pc-windows.ps1
# ============================================================
$ErrorActionPreference = "Stop"
Set-Location (Split-Path $PSScriptRoot -Parent)   # raiz do projeto

Write-Host "== Perito.Laudo :: compilando o app do PC ==" -ForegroundColor Green

# 1) Node.js instalado?
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
  Write-Host "ERRO: Node.js nao encontrado." -ForegroundColor Red
  Write-Host "Instale o Node.js LTS em https://nodejs.org (versao 18 ou 20) e rode de novo."
  Read-Host "Enter para sair"; exit 1
}
Write-Host ("Node: " + (node -v))

# 2) Versao comercial (com trava de licenca) ou pessoal (sem trava)?
$comercial = Read-Host "Gerar versao COMERCIAL com trava de licenca de 12 meses? (s/N)"
if ($comercial -match '^[sS]') {
  "window.VP_ENFORCE=true; /* pacote comercial */" | Set-Content -Encoding UTF8 licenca-config.js
  Write-Host "-> Versao COMERCIAL (com trava de licenca)." -ForegroundColor Yellow
} else {
  "window.VP_ENFORCE=false; /* uso proprio: sem trava */" | Set-Content -Encoding UTF8 licenca-config.js
  Write-Host "-> Versao PESSOAL (sem trava)." -ForegroundColor Yellow
}

# 3) Dependencias
Write-Host "Instalando dependencias (pode demorar na 1a vez)..."
npm install

# 4) Compilar instalador + portatil
Write-Host "Compilando o executavel e o instalador..."
npx electron-builder --win nsis portable --publish never

# 5) Mostrar resultado
Write-Host ""
Write-Host "== PRONTO! Arquivos gerados na pasta dist\ ==" -ForegroundColor Green
Get-ChildItem dist\*.exe | ForEach-Object { Write-Host (" - " + $_.Name + "  (" + [math]::Round($_.Length/1MB,1) + " MB)") }
Write-Host ""
Write-Host "O arquivo com 'Setup' no nome e o INSTALADOR (cria atalho no Menu Iniciar)."
Write-Host "O outro e a versao PORTATIL (roda sem instalar)."
Read-Host "Enter para sair"
