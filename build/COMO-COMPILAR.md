# Como compilar o Perito · Laudo (PC + Celular)

Este projeto gera **dois aplicativos** que trabalham juntos:

| App | Arquivo | Para quê |
|-----|---------|----------|
| **PC** (Windows) | `Perito Laudo Setup.exe` (instalador) + versão portátil | Faz a perícia/assistência completa. **Já traz embutido** o servidor de sincronização WiFi. |
| **Celular/Tablet** | `Perito-Campo.apk` | App de **campo**: fotos, medições e vistoria **offline**. |

**Como funciona a atualização por WiFi + offline:** o PC é o *mestre*. Na mesma rede WiFi, ele libera um processo para o celular; o celular **baixa**, trabalha **sem internet** em campo e, ao voltar para a rede, **devolve** tudo (fotos e dados) para o PC. Nada se perde e o processo fica bloqueado no PC enquanto está no celular.

---

## ✅ Opção 1 — SEM instalar nada (recomendada)

Deixe o **GitHub Actions** compilar na nuvem. Você só baixa os arquivos prontos.

1. Acesse o repositório no GitHub → aba **Actions**.
2. Rode (**Run workflow**) ou abra a execução mais recente de:
   - **Build Windows EXE (PC)** → baixe o `.exe` em *Artifacts*.
   - **Build Android APK** → baixe o `app-debug.apk` em *Artifacts*.
   - **Pacote de Venda (venda-pericia)** → baixa tudo junto (EXE + APK + manual) em um `.zip`.
3. Pronto. Nenhum programa precisa ser instalado no seu computador.

> É o caminho mais fácil, principalmente no Windows.

---

## 🛠️ Opção 2 — Compilar no seu computador

### A) App do PC (Windows) → instalador
**Pré-requisito:** [Node.js LTS](https://nodejs.org) (versão 18 ou 20).

```powershell
powershell -ExecutionPolicy Bypass -File build\build-pc-windows.ps1
```
O script pergunta se é versão pessoal (sem trava) ou comercial (com licença), instala tudo e gera na pasta `dist\`:
- **`... Setup ....exe`** → instalador (cria atalho no Menu Iniciar);
- versão **portátil** (roda sem instalar).

### B) APK do celular (Android)
**Pré-requisitos:** Node 18/20 + **JDK 17** ([Temurin](https://adoptium.net)) + **Android SDK** (Android Studio **ou** os *command line tools*). Defina a variável `ANDROID_SDK_ROOT` apontando para o SDK.

No Linux, Mac ou **Windows com WSL**:
```bash
bash build/build-apk.sh
```
Gera **`Perito-Campo.apk`** na raiz do projeto.

### C) Tudo de uma vez (Linux / Mac / WSL)
```bash
bash build/build-tudo.sh
```
Gera o APK e o app de PC (AppImage no Linux / dmg no Mac). *O instalador do Windows só é gerado no Windows (passo A).*

> Observação: o **instalador do Windows** precisa ser compilado **no Windows** (ou com Wine). Por isso, para Windows, use o passo **A** ou a **Opção 1** (nuvem).

---

## 📲 Como usar depois de compilar

1. **PC:** instale o `Setup.exe` (ou rode o portátil). Ao abrir, ele mostra o **endereço** (ex.: `http://192.168.0.10:8787`) e o **PIN** na tela de Admin.
2. **Celular:** instale o `Perito-Campo.apk` (permita *"instalar de fontes desconhecidas"*). Abra → **Configurar** → informe o endereço e o PIN (mesma rede WiFi).
3. **No PC:** em Admin, clique **📲 Liberar para o celular** no processo desejado.
4. **No celular:** **baixe** o processo → trabalhe **offline** em campo (fotos, medições).
5. De volta à rede WiFi, no celular toque **Devolver** → o PC recebe tudo e o processo é liberado.

Detalhes completos no `Manual-de-Instalacao.pdf`.
