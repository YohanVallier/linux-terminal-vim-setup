<a id="top"></a>

<div align="center">

# 🐧 Linux Terminal & Vim Setup

### A readable Ubuntu shell in one script · Um shell Ubuntu legível em um script

<p>
  <a href="#english"><kbd>🇺🇸 English Version</kbd></a>
  &nbsp;&nbsp;
  <a href="#portugues"><kbd>🇧🇷 Versão em Português</kbd></a>
</p>

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=20&duration=3200&pause=1000&color=A855F7&center=true&vCenter=true&width=760&lines=Zsh+%2B+Powerlevel10k+pronto;Listagem+com+%C3%ADcone+e+recursiva;Busca+de+hist%C3%B3rico+com+fzf;Vim+com+mouse+e+clipboard" alt="Project Typing Banner" />

<p>
  <kbd>🛠️ Script de ambiente pessoal</kbd>&nbsp;<kbd>🐧 Ubuntu / Debian</kbd>&nbsp;<kbd>📄 MIT License</kbd>
</p>

<p>
  <img src="https://skillicons.dev/icons?i=bash,linux,vim,git&theme=dark" alt="Tech Stack" />
</p>

</div>

---

<a id="english"></a>

## 🇺🇸 English Documentation

> **Less time fighting the terminal, more time reading the output.**

A single Bash script that turns a fresh Ubuntu or Debian shell into a readable workspace: Zsh with Powerlevel10k, `eza` listing with icons and recursive views, `fzf` history search, and a Vim configured for mouse and system clipboard. Existing `~/.zshrc` and `~/.vimrc` are backed up with a timestamp before being replaced.

> [!NOTE]
> A **personal environment script**. It is not a hosted service and has no client work behind it.

<p align="center">
  <kbd><a href="#en-overview">🎯 Overview</a></kbd>
  <kbd><a href="#en-features">✨ Features</a></kbd>
  <kbd><a href="#en-architecture">🏗️ Architecture</a></kbd>
  <kbd><a href="#en-install">🚀 Install</a></kbd>
  <kbd><a href="#en-usage">💻 Commands</a></kbd>
  <kbd><a href="#en-security">🛡️ Safety</a></kbd>
  <kbd><a href="#en-license">📄 License</a></kbd>
</p>

<a id="en-overview"></a>
### 🎯 Overview

<table>
<tr>
<td width="50%" valign="top">
<h4>Problem</h4>
<ul>
<li>A fresh Linux shell is hard to read: no icons, no tree, no colors by permission.</li>
<li>Finding an old command means scrolling through history.</li>
<li>Copy and paste in Vim needs manual setup.</li>
</ul>
</td>
<td width="50%" valign="top">
<h4>Who it is for</h4>
<ul>
<li>Developers setting up a new Ubuntu or Debian machine.</li>
<li>People who live in the terminal and want a repeatable setup.</li>
<li>Anyone learning Vim who wants mouse and clipboard to work out of the box.</li>
</ul>
</td>
</tr>
</table>

<a id="en-key-features"></a>
### ✨ Key Features

<table>
<tr>
<td width="50%" valign="top">
<h4>Shell</h4>
<ul>
<li>Installs base packages with <code>apt</code> (including <code>zsh</code>, <code>vim-gtk3</code>, <code>xclip</code>, <code>fzf</code>).</li>
<li>Installs <code>eza</code> and MesloLGS NF fonts.</li>
<li>Installs Oh My Zsh, Powerlevel10k and fast-syntax-highlighting when missing.</li>
<li>Writes <code>~/.zshrc</code> and tries to set Zsh as default shell with <code>chsh</code>.</li>
</ul>
</td>
<td width="50%" valign="top">
<h4>Editor & terminal UI</h4>
<ul>
<li>Writes <code>~/.vimrc</code> with mouse SGR support and clipboard shortcuts.</li>
<li>Tries to apply the font in GNOME Terminal through <code>dconf</code>.</li>
<li><code>fzf</code> history search with optional wildcard patterns.</li>
<li>Color-coded permission letters in the recursive listing.</li>
</ul>
</td>
</tr>
</table>

<a id="en-technology-stack"></a>
### 🧰 Technology Stack

| Layer | Technology |
| --- | --- |
| Script | Bash (`configurar_terminal_vim.sh`) |
| Shell | Zsh, Oh My Zsh, Powerlevel10k |
| Listing | eza |
| History search | fzf |
| Editor | Vim (vim-gtk3) |
| Fonts | MesloLGS NF |
| Target OS | Ubuntu / Debian |

<a id="en-architecture-flows"></a>
### 🏗️ Architecture & Flows

```mermaid
flowchart LR
    S[configurar_terminal_vim.sh] --> A[apt packages]
    S --> E[eza]
    S --> F[MesloLGS NF fonts]
    S --> O[Oh My Zsh + p10k]
    S --> B[Backup .zshrc and .vimrc]
    B --> Z[Write ~/.zshrc]
    B --> V[Write ~/.vimrc]
    Z --> D[dconf font]
    Z --> C[chsh -s zsh]
```

```mermaid
flowchart TD
    Start[Run script] --> Check{Existing dotfiles?}
    Check -->|yes| Bak[Copy to .bak.timestamp]
    Check -->|no| Next[Continue]
    Bak --> Next
    Next --> Install[Install packages and plugins]
    Install --> Write[Write dotfiles]
    Write --> Reload[exec zsh]
```

<a id="en-prerequisites-installation-configuration"></a>
### 🚀 Prerequisites, Installation & Configuration

<details>
<summary><strong>Requirements</strong></summary>

- Ubuntu or Debian
- `sudo` access and internet
- `/bin/bash`
</details>

<details>
<summary><strong>Installation</strong></summary>

```bash
git clone https://github.com/YohanVallier/linux-terminal-vim-setup.git
cd linux-terminal-vim-setup
chmod +x configurar_terminal_vim.sh
./configurar_terminal_vim.sh
exec zsh
```

If the Powerlevel10k wizard does not open, run `p10k configure`.
</details>

<a id="en-usage-commands-examples"></a>
### 💻 Usage, Commands & Examples

<details>
<summary><strong>Aliases written to ~/.zshrc</strong></summary>

```zsh
ls                  # eza with icons, directories first
ls -a               # includes hidden files
ls -ll              # recursive color table
ls -ll ".pdf"       # filters that table
lsf                 # file paths only, recursive
lsf ".c"            # filters lsf
ll                  # grid with readable size
la                  # details with hidden files
lt                  # icon tree
```
</details>

<details>
<summary><strong>Vim shortcuts written to ~/.vimrc</strong></summary>

| Action | Behavior |
| --- | --- |
| Open file | Starts in Insert mode |
| Click and drag | SGR mouse (`mouse=a`, `ttymouse=sgr`) |
| Right click | Vim menu; Shift + right click opens the GNOME Terminal menu |
| Ctrl+A | Select all |
| Ctrl+C / Ctrl+X | Copy or cut to the system clipboard |
| Ctrl+V | Paste; in a selection, replaces without overwriting the clipboard |
| Delete on selection | Deletes the line without touching the clipboard |
| Ctrl+Z | Undo |
</details>

<details>
<summary><strong>History search</strong></summary>

In the terminal, Ctrl+R opens `fzf`. Plain text is a simple search; text with `*` (for example `*pdf*`) uses a wildcard. Enter puts the command on the line.
</details>

<a id="en-safety-limitations"></a>
### 🛡️ Safety & Limitations

<table>
<tr>
<td width="50%" valign="top">
<h4>Safety</h4>
<ul>
<li>Backs up <code>~/.zshrc</code> and <code>~/.vimrc</code> with a timestamp before writing.</li>
<li><code>set -e</code> stops the script when a step fails.</li>
<li>Read the script before running it: it changes your login shell.</li>
</ul>
</td>
<td width="50%" valign="top">
<h4>Limitations</h4>
<ul>
<li>Ubuntu/Debian only.</li>
<li>Kitty, Alacritty and Konsole font must be selected manually.</li>
<li>GNOME Terminal font and default shell steps are best effort.</li>
</ul>
</td>
</tr>
</table>

> [!WARNING]
> This script writes to your home directory and runs `sudo apt`. Review it before executing.

<a id="en-license"></a>
### 📄 License

MIT — see [`LICENSE`](LICENSE).

<p align="center">
  <a href="mailto:yohanvallier01@gmail.com">✉️ yohanvallier01@gmail.com</a> ·
  <a href="https://www.linkedin.com/in/yohan-vallier-895a342b7">💼 LinkedIn</a> ·
  <a href="https://yohanvallier.github.io/VALLIERFLUX/">🌐 Site</a>
</p>

<p align="center">[⬆️ Back to top](#top) · [🇧🇷 Ir para a versão em Português](#portugues)</p>

---

<a id="portugues"></a>

## 🇧🇷 Documentação em Português

> **Menos tempo brigando com o terminal, mais tempo lendo a saída.**

Um único script Bash que transforma um shell Ubuntu ou Debian novo em um ambiente legível: Zsh com Powerlevel10k, listagem com `eza` com ícone e visão recursiva, busca de histórico com `fzf` e um Vim configurado para mouse e clipboard do sistema. O `~/.zshrc` e o `~/.vimrc` existentes são copiados com data e hora antes de serem substituídos.

> [!NOTE]
> **Script de ambiente pessoal**. Não é um serviço hospedado e não tem trabalho de cliente por trás.

<p align="center">
  <kbd><a href="#pt-overview">🎯 Visão Geral</a></kbd>
  <kbd><a href="#pt-features">✨ Funcionalidades</a></kbd>
  <kbd><a href="#pt-architecture">🏗️ Arquitetura</a></kbd>
  <kbd><a href="#pt-install">🚀 Instalação</a></kbd>
  <kbd><a href="#pt-usage">💻 Comandos</a></kbd>
  <kbd><a href="#pt-security">🛡️ Segurança</a></kbd>
  <kbd><a href="#pt-license">📄 Licença</a></kbd>
</p>

<a id="pt-visão-geral"></a>
### 🎯 Visão Geral

<table>
<tr>
<td width="50%" valign="top">
<h4>Problema</h4>
<ul>
<li>Shell Linux novo é difícil de ler: sem ícone, sem árvore, sem cor por permissão.</li>
<li>Achar um comando antigo vira rolagem de histórico.</li>
<li>Copiar e colar no Vim exige configuração manual.</li>
</ul>
</td>
<td width="50%" valign="top">
<h4>Para quem é</h4>
<ul>
<li>Quem desenvolve e está montando uma máquina Ubuntu ou Debian nova.</li>
<li>Quem vive no terminal e quer configuração repetível.</li>
<li>Quem aprende Vim e quer mouse e clipboard funcionando de início.</li>
</ul>
</td>
</tr>
</table>

<a id="pt-principais-funcionalidades"></a>
### ✨ Principais Funcionalidades

<table>
<tr>
<td width="50%" valign="top">
<h4>Shell</h4>
<ul>
<li>Instala pacotes base com <code>apt</code> (incluindo <code>zsh</code>, <code>vim-gtk3</code>, <code>xclip</code>, <code>fzf</code>).</li>
<li>Instala <code>eza</code> e as fontes MesloLGS NF.</li>
<li>Instala Oh My Zsh, Powerlevel10k e fast-syntax-highlighting quando ausentes.</li>
<li>Grava <code>~/.zshrc</code> e tenta definir Zsh como shell padrão com <code>chsh</code>.</li>
</ul>
</td>
<td width="50%" valign="top">
<h4>Editor e visual do terminal</h4>
<ul>
<li>Grava <code>~/.vimrc</code> com mouse SGR e atalhos de clipboard.</li>
<li>Tenta aplicar a fonte no GNOME Terminal via <code>dconf</code>.</li>
<li>Busca de histórico com <code>fzf</code> e padrão com curinga opcional.</li>
<li>Permissão colorida letra por letra na listagem recursiva.</li>
</ul>
</td>
</tr>
</table>

<a id="pt-stack-tecnológica"></a>
### 🧰 Stack Tecnológica

| Camada | Tecnologia |
| --- | --- |
| Script | Bash (`configurar_terminal_vim.sh`) |
| Shell | Zsh, Oh My Zsh, Powerlevel10k |
| Listagem | eza |
| Busca de histórico | fzf |
| Editor | Vim (vim-gtk3) |
| Fontes | MesloLGS NF |
| Sistema-alvo | Ubuntu / Debian |

<a id="pt-arquitetura-e-fluxos"></a>
### 🏗️ Arquitetura e Fluxos

```mermaid
flowchart LR
    S[configurar_terminal_vim.sh] --> A[Pacotes apt]
    S --> E[eza]
    S --> F[Fontes MesloLGS NF]
    S --> O[Oh My Zsh + p10k]
    S --> B[Backup .zshrc e .vimrc]
    B --> Z[Grava ~/.zshrc]
    B --> V[Grava ~/.vimrc]
    Z --> D[Fonte via dconf]
    Z --> C[chsh -s zsh]
```

```mermaid
flowchart TD
    Start[Executa script] --> Check{Dotfile existente?}
    Check -->|sim| Bak[Copia para .bak.timestamp]
    Check -->|não| Next[Continua]
    Bak --> Next
    Next --> Install[Instala pacotes e plugins]
    Install --> Write[Grava dotfiles]
    Write --> Reload[exec zsh]
```

<a id="pt-pré-requisitos-instalação-e-configuração"></a>
### 🚀 Pré-requisitos, Instalação e Configuração

<details>
<summary><strong>Requisitos</strong></summary>

- Ubuntu ou Debian
- Acesso a `sudo` e internet
- `/bin/bash`
</details>

<details>
<summary><strong>Instalação</strong></summary>

```bash
git clone https://github.com/YohanVallier/linux-terminal-vim-setup.git
cd linux-terminal-vim-setup
chmod +x configurar_terminal_vim.sh
./configurar_terminal_vim.sh
exec zsh
```

Se o assistente do Powerlevel10k não abrir, rode `p10k configure`.
</details>

<a id="pt-uso-comandos-e-exemplos"></a>
### 💻 Uso, Comandos e Exemplos

<details>
<summary><strong>Aliases gravados no ~/.zshrc</strong></summary>

```zsh
ls                  # eza com ícone, diretório primeiro
ls -a               # inclui ocultos
ls -ll              # tabela recursiva colorida
ls -ll ".pdf"       # filtra essa tabela
lsf                 # só caminho de arquivo, recursivo
lsf ".c"            # filtra o lsf
ll                  # grade com tamanho legível
la                  # detalhe com ocultos
lt                  # árvore com ícone
```
</details>

<details>
<summary><strong>Atalhos do Vim gravados no ~/.vimrc</strong></summary>

| Ação | Comportamento |
| --- | --- |
| Abrir arquivo | Já entra em modo Insert |
| Clique e arraste | Mouse SGR (`mouse=a`, `ttymouse=sgr`) |
| Botão direito | Menu do Vim; Shift + botão direito abre o menu do GNOME Terminal |
| Ctrl+A | Seleciona tudo |
| Ctrl+C / Ctrl+X | Copia ou recorta para o clipboard do sistema |
| Ctrl+V | Cola; em seleção, troca o trecho sem gravar por cima do clipboard |
| Delete na seleção | Apaga a linha sem mexer no clipboard |
| Ctrl+Z | Desfaz |
</details>

<details>
<summary><strong>Busca de histórico</strong></summary>

No terminal, Ctrl+R abre o `fzf`. Texto sem `*` faz busca simples; texto com `*` (por exemplo `*pdf*`) usa curinga. Enter coloca o comando na linha.
</details>

<a id="pt-segurança-e-limitações"></a>
### 🛡️ Segurança e Limitações

<table>
<tr>
<td width="50%" valign="top">
<h4>Segurança</h4>
<ul>
<li>Copia <code>~/.zshrc</code> e <code>~/.vimrc</code> com data e hora antes de gravar.</li>
<li><code>set -e</code> interrompe o script quando um passo falha.</li>
<li>Leia o script antes de rodar: ele altera o seu shell de login.</li>
</ul>
</td>
<td width="50%" valign="top">
<h4>Limitações</h4>
<ul>
<li>Só Ubuntu/Debian.</li>
<li>A fonte em Kitty, Alacritty e Konsole precisa ser escolhida manualmente.</li>
<li>Fonte do GNOME Terminal e shell padrão são tentativa, não garantia.</li>
</ul>
</td>
</tr>
</table>

> [!WARNING]
> Este script escreve no seu diretório home e roda `sudo apt`. Revise antes de executar.

<a id="pt-licença"></a>
### 📄 Licença

MIT — veja [`LICENSE`](LICENSE).

<p align="center">
  <a href="mailto:yohanvallier01@gmail.com">✉️ yohanvallier01@gmail.com</a> ·
  <a href="https://www.linkedin.com/in/yohan-vallier-895a342b7">💼 LinkedIn</a> ·
  <a href="https://yohanvallier.github.io/VALLIERFLUX/">🌐 Site</a>
</p>

<p align="center">[⬆️ Voltar ao topo](#top) · [🇺🇸 Switch to English](#english)</p>
