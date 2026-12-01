<a id="top"></a>

<div align="center">

# 💻 Linux Terminal & Vim Setup

### Automated Ubuntu/Debian Workspace · Ambiente Automatizado para Ubuntu/Debian

<p>
  <a href="#english"><kbd>🇺🇸&nbsp; English Version</kbd></a>
  &nbsp;&nbsp;
  <a href="#portugues"><kbd>🇧🇷&nbsp; Versão em Português</kbd></a>
</p>

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=20&duration=3200&pause=1000&color=A855F7&center=true&vCenter=true&width=780&lines=Zsh+%2B+Powerlevel10k+%2B+eza+%2B+fzf+%2B+Vim+in+One+Script;Colorized+ls+-ll+Table%2C+Recursive+lsf+%26+Glob+Ctrl%2BR;Ergonomic+Vim+with+SGR+Mouse+%26+Modern+Shortcuts" alt="Linux Terminal & Vim Setup Typing Animation" />

<p>
  <kbd>🐚 Bash · Zsh</kbd>&nbsp;
  <kbd>⚡ Powerlevel10k</kbd>&nbsp;
  <kbd>🎨 eza · awk</kbd>&nbsp;
  <kbd>🔎 fzf Glob History</kbd>&nbsp;
  <kbd>📝 Ergonomic Vim</kbd>&nbsp;
  <kbd>📄 MIT License</kbd>
</p>

<p>
  <img src="https://skillicons.dev/icons?i=ubuntu,linux,bash,vim,git,github&theme=dark" alt="Core Stack Icons: Ubuntu, Linux, Bash, Vim, Git, GitHub" />
</p>

</div>

---

<a id="english"></a>

<div align="center">

## 🇺🇸 English Documentation

> **A visually clear, fast, and ergonomic Linux terminal & Vim workspace — provisioned in a single Bash command.**

**Linux Terminal & Vim Setup** (`configurar_terminal_vim.sh`) is an automated shell script for Ubuntu/Debian environments that configures **Zsh**, **Oh My Zsh**, **Powerlevel10k**, **MesloLGS NF** fonts, **fast-syntax-highlighting**, **eza**, **fzf**, and an ergonomic **Vim** setup — complete with timestamped backups of your existing dotfiles before any change is applied.

<p>
  <a href="#en-problem"><kbd>Overview</kbd></a>
  <a href="#en-features"><kbd>Features</kbd></a>
  <a href="#en-stack"><kbd>Stack</kbd></a>
  <a href="#en-architecture"><kbd>Architecture</kbd></a>
  <a href="#en-quickstart"><kbd>Quick Start</kbd></a>
  <a href="#en-usage"><kbd>Commands &amp; Vim</kbd></a>
  <a href="#en-safety"><kbd>Safety</kbd></a>
  <a href="#en-license"><kbd>License</kbd></a>
</p>

</div>

---

<a id="en-problem"></a>

### 🎯 Problem Solved & Target Audience

Spending hours inside a default Linux terminal slows down daily navigation: plain monochrome `ls` output hides file types and permissions, linear `Ctrl+R` history search struggles with long commands, and default Vim lacks system clipboard integration, mouse precision, and familiar editing shortcuts.

<table>
  <tr>
    <td width="55%" valign="top">
      <h4>🔍 What This Setup Solves</h4>
      <ul>
        <li>Replaces manual, repetitive dotfile configuration with a <strong>single reproducible Bash script</strong>.</li>
        <li>Improves visual scanning with icon-based listing (<code>eza</code>), a custom colorized <code>ls -ll</code> table, and recursive <code>lsf</code> filtering.</li>
        <li>Upgrades command recall via interactive <code>Ctrl+R</code> history search powered by <code>fzf</code> with wildcard (<code>*</code>) glob support.</li>
        <li>Makes Vim immediately productive for quick edits with automatic Insert mode, SGR mouse support, right-click popup menu, and system clipboard shortcuts.</li>
      </ul>
    </td>
    <td width="45%" valign="top">
      <h4>👥 Target Audience</h4>
      <ul>
        <li>Software developers and students working daily on Ubuntu/Debian.</li>
        <li>Users who want modern terminal productivity without losing native Unix tools.</li>
        <li>Anyone who formats machines or spins up new Linux workstations and wants an instant, documented setup.</li>
      </ul>
    </td>
  </tr>
</table>

> [!NOTE]
> Before overwriting `~/.zshrc` or `~/.vimrc`, the script automatically creates timestamped backups (`~/.zshrc.bak.YYYYMMDDHHMMSS` and `~/.vimrc.bak.YYYYMMDDHHMMSS`) so you can safely revert at any time.

---

<a id="en-features"></a>

### ✨ Key Features

<table>
  <tr>
    <td width="50%" valign="top">
      <h4>🎨 Smart Listing (<code>eza</code> + Custom Zsh Functions)</h4>
      <ul>
        <li><code>ls</code> mapped to <code>eza --icons --group-directories-first</code> with a custom 256-color <code>EZA_COLORS</code> palette.</li>
        <li><code>ls -ll [filter]</code>: recursive verbose table with a cyan header and individual colors per column — including per-character permission coloring (<code>d</code>, <code>r</code>, <code>w</code>, <code>x</code>, <code>-</code>).</li>
        <li><code>lsf [filter]</code>: clean recursive file-only search with case-insensitive filtering and path colorization (<code>mawk</code> &amp; <code>gawk</code> compatible).</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h4>⚡ Prompt &amp; Real-Time Syntax Feedback</h4>
      <ul>
        <li><strong>Oh My Zsh + Powerlevel10k</strong> with instant prompt enabled.</li>
        <li>Automatic installation of <strong>MesloLGS NF</strong> fonts and GNOME Terminal profile configuration via <code>dconf</code>.</li>
        <li><strong>fast-syntax-highlighting</strong> with custom styles for commands, flags, paths, directories, and separators while you type.</li>
      </ul>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h4>🔎 Interactive Glob History (<code>Ctrl+R</code> + <code>fzf</code>)</h4>
      <ul>
        <li>Custom ZLE widget <code>__hist_glob_search</code> bound to <code>Ctrl+R</code>.</li>
        <li>Deduplicates command history from newest to oldest.</li>
        <li>Supports both case-insensitive substring search (<code>grep -iF</code>) and Bash wildcard glob patterns (<code>*pdf*</code>, <code>ls*c10*</code>).</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h4>📝 Ergonomic Vim Configuration</h4>
      <ul>
        <li>Opens files automatically in <code>-- INSERT --</code> mode (<code>VimEnter * startinsert</code>).</li>
        <li>Full SGR mouse positioning/selection (<code>mouse=a</code>, <code>ttymouse=sgr</code>) and right-click context menu (<code>mousemodel=popup_setpos</code>).</li>
        <li>System clipboard integration (<code>vim-gtk3</code> + <code>xclip</code>) with <code>Ctrl+A</code>, <code>Ctrl+C</code>, <code>Ctrl+X</code>, <code>Ctrl+V</code> (replacing selection), <code>Delete</code> (removing selected line), and <code>Ctrl+Z</code>.</li>
      </ul>
    </td>
  </tr>
</table>

---

<a id="en-stack"></a>

### 🧰 Technology Stack

| Layer | Technology | Responsibility |
|---|---|---|
| **Automation** | `Bash` (`set -e`) · `apt` · `dconf` · `chsh` | Package installation, font caching, backups, GNOME Terminal font, and default shell switch. |
| **Shell & Prompt** | `Zsh` · `Oh My Zsh` · `Powerlevel10k` · `MesloLGS NF` | Interactive shell, instant prompt, Git/directory context, and Nerd Font glyphs. |
| **Listing & Parsing** | `eza` · `find` · `awk` (`mawk`/`gawk`) | Icon-based listing, colorized `ls -ll` metadata table, and recursive `lsf` search. |
| **History & Syntax** | `fzf` · `fast-syntax-highlighting` | Interactive `Ctrl+R` glob/substring history search and real-time command highlighting. |
| **Editor** | `Vim` · `vim-gtk3` · `xclip` | Clipboard-enabled Vim with SGR mouse precision, popup menu, and modern shortcuts. |

---

<a id="en-architecture"></a>

### 🏗️ Architecture & Execution Flow

#### Component Overview

```mermaid
flowchart LR
    SCRIPT["configurar_terminal_vim.sh<br/>Automated Installer"] --> APT["System Packages<br/>zsh · vim-gtk3 · xclip · fzf · eza"]
    SCRIPT --> FONTS["MesloLGS NF Fonts<br/>~/.local/share/fonts + dconf"]
    SCRIPT --> OMZ["Oh My Zsh + Powerlevel10k<br/>+ fast-syntax-highlighting"]
    SCRIPT --> BAK["Timestamped Backups<br/>~/.zshrc.bak.* &amp; ~/.vimrc.bak.*"]

    SCRIPT --> ZSHRC["~/.zshrc<br/>EZA_COLORS · ls -ll · lsf · Ctrl+R"]
    SCRIPT --> VIMRC["~/.vimrc<br/>SGR Mouse · Insert Mode · Shortcuts"]

    ZSHRC --> TERM["Interactive Zsh Session"]
    VIMRC --> VIM["Ergonomic Vim Editor"]
```

#### 11-Step Installation Pipeline

```mermaid
flowchart TD
    A["Run ./configurar_terminal_vim.sh"] --> B["1. apt update &amp; install base packages"]
    B --> C["2. Install eza (add GPG repo if missing)"]
    C --> D["3. Download MesloLGS NF fonts &amp; fc-cache"]
    D --> E["4. Install Oh My Zsh (non-interactive)"]
    E --> F["5-6. Clone Powerlevel10k &amp; fast-syntax-highlighting"]
    F --> G["7. Backup existing ~/.zshrc &amp; ~/.vimrc"]
    G --> H["8. Write validated ~/.zshrc"]
    H --> I["9. Write validated ~/.vimrc"]
    I --> J["10. Apply GNOME Terminal font via dconf"]
    J --> K["11. Set Zsh as default shell (chsh)"]
    K --> L["Done! Run exec zsh"]
```

<details>
<summary><strong>📁 Repository Structure (Click to expand)</strong></summary>

```text
linux-terminal-vim-setup/
├── configurar_terminal_vim.sh      # Main automated installer (11 steps)
├── manual_script_e_comandos.txt    # Plain-text manual detailing steps, commands & shortcuts
├── post_linkedin_terminal.txt      # Ready-to-publish LinkedIn post text
└── README.md                       # Bilingual documentation
```

</details>

---

<a id="en-quickstart"></a>

### 🚀 Prerequisites & Quick Start

**Prerequisites:** Ubuntu or Debian-based Linux distribution with `sudo` privileges and an active internet connection.

<table>
  <tr>
    <td width="55%" valign="top">
      <h4>💻 1. Clone &amp; Run the Installer</h4>

```bash
# 1. Clone the repository
git clone https://github.com/SEU-USUARIO/SEU-REPOSITORIO.git
cd SEU-REPOSITORIO

# 2. Grant execution permission
chmod +x configurar_terminal_vim.sh

# 3. Run the automated setup (prompts for sudo password)
./configurar_terminal_vim.sh

# 4. Reload Zsh immediately
exec zsh
```

    </td>
    <td width="45%" valign="top">
      <h4>✅ 2. Quick Verification</h4>

```zsh
# Test colorized verbose table
ls -ll

# Test recursive file filter
lsf ".sh"

# Test interactive glob history
# Press Ctrl+R and type *ls*

# Test Vim auto-Insert & mouse
vim /tmp/test.txt
```

    </td>
  </tr>
</table>

> [!TIP]
> If this is your first time using **Powerlevel10k** and the configuration wizard does not start automatically after `exec zsh`, run `p10k configure`.

---

<a id="en-usage"></a>

### 💻 Usage, Custom Commands & Vim Shortcuts

#### Terminal Commands & Aliases

```zsh
ls                  # Icon-based listing grouped by directories (eza)
ls -a               # Includes hidden directories (purple) and hidden files (pink)
ls -ll              # Recursive verbose table with header & per-column colors
ls -ll ".pdf"       # Case-insensitive filter on ls -ll output
lsf                 # Clean recursive list of file paths only (no metadata)
lsf ".c"            # Case-insensitive filter on lsf output
ll                  # Detailed grid listing with human-readable sizes
la                  # Detailed listing including hidden files
lt                  # Directory tree view with icons
```

<details>
<summary><strong>🎨 <code>ls -ll</code> Color Legend &amp; <code>Ctrl+R</code> Glob Rules (Click to expand)</strong></summary>

- **Header:** Cyan bold (`INODE`, `BLOCOS`, `PERMISSOES`, `LINKS`, `USUARIO`, `GRUPO`, `TAMANHO`, `DATA/HORA`, `CAMINHO`).
- **Permissions (per character):** `d` (blue), `r` (green), `w` (orange), `x`/`s`/`t` (red), `-` (dark gray).
- **Metadata:** `USUARIO` & `GRUPO` (green tones), `TAMANHO` (gold/yellow), `DATA/HORA` (warm beige), `CAMINHO` (colored per directory, hidden item, and file extension).
- **`Ctrl+R` (`__hist_glob_search`):**
  - Typing plain text (e.g., `git`) runs case-insensitive substring matching (`grep -iF`).
  - Typing a pattern with `*` (e.g., `*pdf*` or `ls*c10*`) switches to case-insensitive Bash glob matching.
  - Pressing `Enter` loads the selected command directly into your prompt buffer.

</details>

#### Configured Vim Shortcuts (`~/.vimrc`)

| Action / Shortcut | Configured Behavior |
|---|---|
| **Opening a file** | Starts automatically in `-- INSERT --` mode (`autocmd VimEnter * startinsert`). |
| **Mouse click / drag** | Accurate cursor positioning and visual selection via SGR (`mouse=a`, `ttymouse=sgr`). |
| **Right-click** | Opens Vim's popup context menu (*Undo*, *Cut*, *Copy*, *Paste*, *Delete*, *Select All*). Use `Shift + Right-Click` for the GNOME Terminal menu. |
| `Ctrl + A` | Selects all text in the file (`ggVG`) from any mode. |
| `Ctrl + C` | Copies visual selection (or current line) to the system clipboard (`"+y` / `"+yy`). |
| `Ctrl + X` | Cuts visual selection (or current line) to the system clipboard (`"+x` / `"+dd`). |
| `Ctrl + V` | Pastes from clipboard; in Visual mode, replaces selection without overwriting the clipboard (`"_d"+P`). |
| `Delete` *(Visual mode)* | Deletes the entire selected line without overwriting the clipboard (`"_dd`). |
| `Ctrl + Z` | Undoes the last change (`u`) from any mode. |

---

<a id="en-safety"></a>

### 🛡️ Backup, Safety & Limitations

<table>
  <tr>
    <td width="50%" valign="top">
      <h4>🔒 Built-in Safety</h4>
      <ul>
        <li><strong>Automatic backups:</strong> Existing <code>~/.zshrc</code> and <code>~/.vimrc</code> are copied with timestamps before any write.</li>
        <li><strong>Fail-fast execution:</strong> Uses <code>set -e</code> to stop immediately if a package or download step fails.</li>
        <li><strong>Idempotent checks:</strong> Skips re-cloning Oh My Zsh, Powerlevel10k, plugins, or fonts if already present.</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h4>⚠️ Scope &amp; Limitations</h4>
      <ul>
        <li><strong>Distro target:</strong> Built for Ubuntu/Debian (<code>apt</code>); other distros require adapting the package manager commands.</li>
        <li><strong>Terminal font automation:</strong> The <code>dconf</code> step targets GNOME Terminal; other emulators (Kitty, Alacritty, Konsole) require selecting <code>MesloLGS NF</code> manually.</li>
      </ul>
    </td>
  </tr>
</table>

> [!WARNING]
> Always review shell scripts before running them with `sudo`. This script modifies `~/.zshrc`, `~/.vimrc`, GNOME Terminal's default font profile (if present), and your default login shell (`chsh`).

---

<a id="en-license"></a>

### 📄 License

Distributed under the **MIT License**.

<div align="center">

**Linux Terminal & Vim Setup** — *Modern productivity with native Unix power.*

[⬆️ Back to top](#top) · [🇧🇷 Ir para a versão em Português](#portugues)

</div>

---

<a id="portugues"></a>

<div align="center">

## 🇧🇷 Documentação em Português

> **Um terminal Linux e Vim visualmente limpos, rápidos e ergonômicos — configurados com um único comando Bash.**

O **Linux Terminal & Vim Setup** (`configurar_terminal_vim.sh`) é um script automatizado para ambientes Ubuntu/Debian que instala e configura **Zsh**, **Oh My Zsh**, **Powerlevel10k**, fontes **MesloLGS NF**, **fast-syntax-highlighting**, **eza**, **fzf** e um **Vim** produtivo — criando backups automáticos com data e hora dos seus dotfiles antes de qualquer alteração.

<p>
  <a href="#pt-problema"><kbd>Visão Geral</kbd></a>
  <a href="#pt-funcionalidades"><kbd>Funcionalidades</kbd></a>
  <a href="#pt-stack"><kbd>Tecnologias</kbd></a>
  <a href="#pt-arquitetura"><kbd>Arquitetura</kbd></a>
  <a href="#pt-instalacao"><kbd>Instalação</kbd></a>
  <a href="#pt-uso"><kbd>Comandos &amp; Vim</kbd></a>
  <a href="#pt-seguranca"><kbd>Segurança</kbd></a>
  <a href="#pt-licenca"><kbd>Licença</kbd></a>
</p>

</div>

---

<a id="pt-problema"></a>

### 🎯 Problema Resolvido & Público-Alvo

Passar horas por dia no terminal padrão do Linux reduz a velocidade de leitura e execução: o `ls` monocromático dificulta distinguir permissões e tipos de arquivo, a busca linear do `Ctrl+R` exige esforço para localizar comandos longos e o Vim padrão não traz integração imediata com o clipboard do sistema nem atalhos familiares.

<table>
  <tr>
    <td width="55%" valign="top">
      <h4>🔍 O que Esta Configuração Resolve</h4>
      <ul>
        <li>Substitui configurações manuais repetitivas por um <strong>único script Bash reproduzível</strong>.</li>
        <li>Melhora a leitura visual com ícones (<code>eza</code>), tabela <code>ls -ll</code> colorida por coluna e busca recursiva <code>lsf</code>.</li>
        <li>Acelera a busca no histórico com <code>Ctrl+R</code> interativo via <code>fzf</code> e suporte a curingas (<code>*</code>).</li>
        <li>Torna o Vim produtivo para edições rápidas com modo Insert automático, mouse SGR, menu no botão direito e atalhos de clipboard.</li>
      </ul>
    </td>
    <td width="45%" valign="top">
      <h4>👥 Público-Alvo</h4>
      <ul>
        <li>Desenvolvedores e estudantes que trabalham diariamente em Ubuntu/Debian.</li>
        <li>Usuários que buscam produtividade moderna sem abrir mão das ferramentas nativas do Unix.</li>
        <li>Quem troca de máquina ou formata o sistema e quer replicar o ambiente completo em minutos.</li>
      </ul>
    </td>
  </tr>
</table>

> [!NOTE]
> Antes de sobrescrever `~/.zshrc` ou `~/.vimrc`, o script cria automaticamente backups com data e hora (`~/.zshrc.bak.AAAAMMDDHHMMSS` e `~/.vimrc.bak.AAAAMMDDHHMMSS`) para reversão segura a qualquer momento.

---

<a id="pt-funcionalidades"></a>

### ✨ Principais Funcionalidades

<table>
  <tr>
    <td width="50%" valign="top">
      <h4>🎨 Listagem Inteligente (<code>eza</code> + Funções no Zsh)</h4>
      <ul>
        <li><code>ls</code> mapeado para <code>eza --icons --group-directories-first</code> com paleta personalizada <code>EZA_COLORS</code> de 256 cores.</li>
        <li><code>ls -ll [filtro]</code>: tabela verbose recursiva com cabeçalho em ciano e cores individuais por coluna — incluindo cor por caractere nas permissões (<code>d</code>, <code>r</code>, <code>w</code>, <code>x</code>, <code>-</code>).</li>
        <li><code>lsf [filtro]</code>: listagem recursiva limpa apenas de arquivos, com filtro case-insensitive e colorização de caminhos (compatível com <code>mawk</code> e <code>gawk</code>).</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h4>⚡ Prompt &amp; Feedback de Sintaxe em Tempo Real</h4>
      <ul>
        <li><strong>Oh My Zsh + Powerlevel10k</strong> com prompt instantâneo ativado.</li>
        <li>Instalação automática das fontes <strong>MesloLGS NF</strong> e ajuste do perfil do GNOME Terminal via <code>dconf</code>.</li>
        <li><strong>fast-syntax-highlighting</strong> com cores dedicadas para comandos, flags, caminhos, diretórios e separadores durante a digitação.</li>
      </ul>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h4>🔎 Histórico Interativo com Glob (<code>Ctrl+R</code> + <code>fzf</code>)</h4>
      <ul>
        <li>Widget ZLE <code>__hist_glob_search</code> vinculado ao atalho <code>Ctrl+R</code>.</li>
        <li>Remove duplicatas mantendo a ordem do mais recente para o mais antigo.</li>
        <li>Suporta busca textual case-insensitive (<code>grep -iF</code>) e correspondência glob com curingas (<code>*pdf*</code>, <code>ls*c10*</code>).</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h4>📝 Configuração Ergonômica do Vim</h4>
      <ul>
        <li>Abre arquivos automaticamente no modo <code>-- INSERT --</code> (<code>VimEnter * startinsert</code>).</li>
        <li>Posicionamento e seleção precisos com mouse SGR (<code>mouse=a</code>, <code>ttymouse=sgr</code>) e menu de contexto no botão direito (<code>mousemodel=popup_setpos</code>).</li>
        <li>Integração com o clipboard do sistema (<code>vim-gtk3</code> + <code>xclip</code>) nos atalhos <code>Ctrl+A</code>, <code>Ctrl+C</code>, <code>Ctrl+X</code>, <code>Ctrl+V</code> (substituindo seleção), <code>Delete</code> (apagando a linha selecionada) e <code>Ctrl+Z</code>.</li>
      </ul>
    </td>
  </tr>
</table>

---

<a id="pt-stack"></a>

### 🧰 Stack Tecnológica

| Camada | Tecnologia | Responsabilidade |
|---|---|---|
| **Automação** | `Bash` (`set -e`) · `apt` · `dconf` · `chsh` | Instalação de pacotes, cache de fontes, backups, fonte do GNOME Terminal e troca do shell padrão. |
| **Shell & Prompt** | `Zsh` · `Oh My Zsh` · `Powerlevel10k` · `MesloLGS NF` | Shell interativo, prompt instantâneo, contexto Git/diretório e ícones Nerd Font. |
| **Listagem & Parsing** | `eza` · `find` · `awk` (`mawk`/`gawk`) | Listagem com ícones, tabela `ls -ll` colorida por coluna e busca recursiva `lsf`. |
| **Histórico & Sintaxe** | `fzf` · `fast-syntax-highlighting` | Busca interativa `Ctrl+R` com glob/substring e realce de sintaxe em tempo real. |
| **Editor** | `Vim` · `vim-gtk3` · `xclip` | Vim integrado ao clipboard do sistema com mouse SGR, menu popup e atalhos modernos. |

---

<a id="pt-arquitetura"></a>

### 🏗️ Arquitetura & Fluxo de Execução

#### Visão Geral dos Componentes

```mermaid
flowchart LR
    SCRIPT["configurar_terminal_vim.sh<br/>Instalador Automatizado"] --> APT["Pacotes do Sistema<br/>zsh · vim-gtk3 · xclip · fzf · eza"]
    SCRIPT --> FONTS["Fontes MesloLGS NF<br/>~/.local/share/fonts + dconf"]
    SCRIPT --> OMZ["Oh My Zsh + Powerlevel10k<br/>+ fast-syntax-highlighting"]
    SCRIPT --> BAK["Backups com Data/Hora<br/>~/.zshrc.bak.* e ~/.vimrc.bak.*"]

    SCRIPT --> ZSHRC["~/.zshrc<br/>EZA_COLORS · ls -ll · lsf · Ctrl+R"]
    SCRIPT --> VIMRC["~/.vimrc<br/>Mouse SGR · Modo Insert · Atalhos"]

    ZSHRC --> TERM["Sessão Zsh Interativa"]
    VIMRC --> VIM["Editor Vim Ergonômico"]
```

#### Pipeline de Instalação em 11 Etapas

```mermaid
flowchart TD
    A["Executar ./configurar_terminal_vim.sh"] --> B["1. apt update e pacotes base"]
    B --> C["2. Instalar eza (adiciona repo GPG se ausente)"]
    C --> D["3. Baixar fontes MesloLGS NF e rodar fc-cache"]
    D --> E["4. Instalar Oh My Zsh (não-interativo)"]
    E --> F["5-6. Clonar Powerlevel10k e fast-syntax-highlighting"]
    F --> G["7. Backup de ~/.zshrc e ~/.vimrc atuais"]
    G --> H["8. Gravar ~/.zshrc validado"]
    H --> I["9. Gravar ~/.vimrc validado"]
    I --> J["10. Aplicar fonte no GNOME Terminal via dconf"]
    J --> K["11. Definir Zsh como shell padrão (chsh)"]
    K --> L["Concluído! Rodar exec zsh"]
```

<details>
<summary><strong>📁 Estrutura do Repositório (Clique para expandir)</strong></summary>

```text
linux-terminal-vim-setup/
├── configurar_terminal_vim.sh      # Script principal de instalação (11 etapas)
├── manual_script_e_comandos.txt    # Manual em texto puro com etapas, comandos e atalhos
├── post_linkedin_terminal.txt      # Texto pronto para divulgação no LinkedIn
└── README.md                       # Documentação bilíngue
```

</details>

---

<a id="pt-instalacao"></a>

### 🚀 Pré-requisitos & Instalação Rápida

**Pré-requisitos:** Distribuição Linux baseada em Ubuntu ou Debian com acesso a `sudo` e conexão com a internet.

<table>
  <tr>
    <td width="55%" valign="top">
      <h4>💻 1. Clone e Execute o Instalador</h4>

```bash
# 1. Clone o repositório
git clone https://github.com/SEU-USUARIO/SEU-REPOSITORIO.git
cd SEU-REPOSITORIO

# 2. Dê permissão de execução
chmod +x configurar_terminal_vim.sh

# 3. Execute o instalador (solicitará senha sudo)
./configurar_terminal_vim.sh

# 4. Recarregue o Zsh imediatamente
exec zsh
```

    </td>
    <td width="45%" valign="top">
      <h4>✅ 2. Verificação Rápida</h4>

```zsh
# Testar tabela verbose colorida
ls -ll

# Testar filtro recursivo de arquivos
lsf ".sh"

# Testar histórico com curinga
# Aperte Ctrl+R e digite *ls*

# Testar Vim em modo Insert e mouse
vim /tmp/teste.txt
```

    </td>
  </tr>
</table>

> [!TIP]
> Se for a primeira vez utilizando o **Powerlevel10k** e o assistente visual não abrir automaticamente após `exec zsh`, execute `p10k configure`.

---

<a id="pt-uso"></a>

### 💻 Uso, Comandos Personalizados & Atalhos do Vim

#### Comandos e Aliases do Terminal

```zsh
ls                  # Listagem com ícones agrupando diretórios no topo (eza)
ls -a               # Inclui diretórios ocultos (roxo) e arquivos ocultos (rosa)
ls -ll              # Tabela verbose recursiva com cabeçalho e cores por coluna
ls -ll ".pdf"       # Filtro case-insensitive na saída do ls -ll
lsf                 # Lista recursiva limpa apenas com caminhos de arquivos
lsf ".c"            # Filtro case-insensitive na saída do lsf
ll                  # Listagem detalhada em grade com tamanhos legíveis
la                  # Listagem detalhada incluindo arquivos ocultos
lt                  # Estrutura de diretórios em formato de árvore com ícones
```

<details>
<summary><strong>🎨 Legenda de Cores do <code>ls -ll</code> e Regras do <code>Ctrl+R</code> (Clique para expandir)</strong></summary>

- **Cabeçalho:** Ciano em negrito (`INODE`, `BLOCOS`, `PERMISSOES`, `LINKS`, `USUARIO`, `GRUPO`, `TAMANHO`, `DATA/HORA`, `CAMINHO`).
- **Permissões (por caractere):** `d` (azul), `r` (verde), `w` (laranja), `x`/`s`/`t` (vermelho), `-` (cinza escuro).
- **Metadados:** `USUARIO` e `GRUPO` (tons de verde), `TAMANHO` (amarelo/dourado), `DATA/HORA` (bege), `CAMINHO` (colorido por pasta, item oculto e extensão).
- **`Ctrl+R` (`__hist_glob_search`):**
  - Digitar texto normal (ex.: `git`) filtra por substring ignorando maiúsculas/minúsculas (`grep -iF`).
  - Digitar um padrão contendo `*` (ex.: `*pdf*` ou `ls*c10*`) ativa a correspondência glob do Bash.
  - Pressionar `Enter` insere o comando escolhido diretamente na linha de comando.

</details>

#### Atalhos Configurados no Vim (`~/.vimrc`)

| Ação / Atalho | Comportamento Configurado |
|---|---|
| **Abertura de arquivo** | Inicia automaticamente no modo `-- INSERT --` (`autocmd VimEnter * startinsert`). |
| **Clique / arraste do mouse** | Posicionamento e seleção precisos via SGR (`mouse=a`, `ttymouse=sgr`). |
| **Botão direito do mouse** | Abre o menu popup do Vim (*Undo*, *Cut*, *Copy*, *Paste*, *Delete*, *Select All*). Use `Shift + Botão Direito` para o menu do GNOME Terminal. |
| `Ctrl + A` | Seleciona todo o conteúdo do arquivo (`ggVG`) a partir de qualquer modo. |
| `Ctrl + C` | Copia a seleção visual (ou a linha atual) para o clipboard do sistema (`"+y` / `"+yy`). |
| `Ctrl + X` | Recorta a seleção visual (ou a linha atual) para o clipboard do sistema (`"+x` / `"+dd`). |
| `Ctrl + V` | Cola do clipboard; no modo Visual, substitui a seleção sem sujar o clipboard (`"_d"+P`). |
| `Delete` *(modo Visual)* | Apaga toda a linha selecionada sem sobrescrever o clipboard (`"_dd`). |
| `Ctrl + Z` | Desfaz a última alteração (`u`) a partir de qualquer modo. |

---

<a id="pt-seguranca"></a>

### 🛡️ Backup, Segurança & Limitações

<table>
  <tr>
    <td width="50%" valign="top">
      <h4>🔒 Segurança Integrada</h4>
      <ul>
        <li><strong>Backups automáticos:</strong> <code>~/.zshrc</code> e <code>~/.vimrc</code> existentes são copiados com data e hora antes de qualquer escrita.</li>
        <li><strong>Execução fail-fast:</strong> Utiliza <code>set -e</code> para interromper imediatamente se algum pacote ou download falhar.</li>
        <li><strong>Verificações idempotentes:</strong> Evita clonar novamente Oh My Zsh, Powerlevel10k, plugins ou fontes já presentes.</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h4>⚠️ Escopo &amp; Limitações</h4>
      <ul>
        <li><strong>Distribuições alvo:</strong> Construído para Ubuntu/Debian (<code>apt</code>); outras distros exigem adaptar os comandos de pacote.</li>
        <li><strong>Fonte do terminal:</strong> O ajuste via <code>dconf</code> atua no GNOME Terminal; outros emuladores (Kitty, Alacritty, Konsole) exigem selecionar <code>MesloLGS NF</code> manualmente.</li>
      </ul>
    </td>
  </tr>
</table>

> [!WARNING]
> Sempre revise scripts shell antes de executá-los com `sudo`. Este script modifica `~/.zshrc`, `~/.vimrc`, o perfil de fonte padrão do GNOME Terminal (se disponível) e o shell padrão de login (`chsh`).

---

<a id="pt-licenca"></a>

### 📄 Licença

Distribuído sob a **Licença MIT**.

<div align="center">

**Linux Terminal & Vim Setup** — *Produtividade moderna com o poder nativo do Unix.*

[⬆️ Voltar ao topo](#top) · [🇺🇸 Switch to English](#english)

</div>