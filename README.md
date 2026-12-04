<a id="top"></a>
<div align="center">

# 🐧 Linux Terminal & Vim Setup
### Terminal Workflow Script · Script de terminal e Vim

<p>
  <a href="#english"><kbd>🇺🇸 English Version</kbd></a>
  &nbsp;&nbsp;
  <a href="#portugues"><kbd>🇧🇷 Versão em Português</kbd></a>
</p>

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=20&duration=3200&pause=1000&color=A855F7&center=true&vCenter=true&width=760&lines=Set+up+the+terminal+in+one+script;Install+Zsh+and+Vim+defaults;Back+up+what+already+exists;Make+daily+work+more+comfortable" alt="Project Typing Banner" />

<p>
  <kbd>🐚 Bash</kbd>&nbsp;
  <kbd>🟢 Zsh</kbd>&nbsp;
  <kbd>✍️ Vim</kbd>&nbsp;
  <kbd>📄 MIT License</kbd>
</p>

<p>
  <img src="https://skillicons.dev/icons?i=bash,linux,vim,ubuntu,zsh,git,github&theme=dark" alt="Tech Stack" />
</p>

</div>

---

<a id="english"></a>
## 🇺🇸 English Documentation

> **A shell script that turns a fresh Ubuntu terminal into a more comfortable working setup.**

`configurar_terminal_vim.sh` installs shell and editor tools, writes a new `~/.zshrc` and `~/.vimrc`, backs up the old files first, and tries to leave the machine ready for everyday terminal work.

<p align="center">
  <a href="#en-overview">Overview</a> ·
  <a href="#en-features">Features</a> ·
  <a href="#en-stack">Stack</a> ·
  <a href="#en-architecture">Architecture</a> ·
  <a href="#en-setup">Setup</a> ·
  <a href="#en-usage">Usage</a> ·
  <a href="#en-security">Security</a> ·
  <a href="#en-license">License</a>
</p>

<a id="en-overview"></a>
### 🎯 Overview

<table>
  <tr>
    <td width="50%" valign="top">
      <h4>What it solves</h4>
      <ul>
        <li>Standardizes a Linux terminal with Zsh, friendly listing commands, and history search.</li>
        <li>Configures Vim with mouse support and system clipboard behavior.</li>
        <li>Creates backups before overwriting the shell and editor config files.</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h4>Who it's for</h4>
      <ul>
        <li>People setting up a new Ubuntu or Debian machine.</li>
        <li>Users who want a repeatable shell and editor baseline.</li>
        <li>Anyone who prefers a script instead of manual dotfile setup.</li>
      </ul>
    </td>
  </tr>
</table>

<a id="en-features"></a>
### ✨ Key Features

<table>
  <tr>
    <td width="50%" valign="top">
      <h4>Shell setup</h4>
      <ul>
        <li>Installs base packages with `apt`, including `zsh`, `vim-gtk3`, `xclip`, and `fzf`.</li>
        <li>Installs MesloLGS NF fonts, Oh My Zsh, Powerlevel10k, and fast-syntax-highlighting when needed.</li>
        <li>Attempts to set Zsh as the default shell and apply terminal font preferences.</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h4>Editor and safety behavior</h4>
      <ul>
        <li>Writes a custom `~/.zshrc` and `~/.vimrc`.</li>
        <li>Backs up the previous config files with a timestamp before replacing them.</li>
        <li>Stops immediately on failure because the script uses `set -e`.</li>
      </ul>
    </td>
  </tr>
</table>

<a id="en-stack"></a>
### 🧰 Technology Stack

| Area | What is used |
| --- | --- |
| Shell scripting | Bash |
| Interactive shell | Zsh |
| Editor | Vim |
| Packaging | apt |
| Shell UX | Oh My Zsh, Powerlevel10k, fast-syntax-highlighting, fzf, eza |
| Platform targets | Ubuntu and Debian |

<a id="en-architecture"></a>
### 🏗️ Architecture & Flows

```mermaid
flowchart LR
  A[Start script] --> B[Install packages]
  B --> C[Install fonts and shell plugins]
  C --> D[Back up dotfiles]
  D --> E[Write ~/.zshrc and ~/.vimrc]
  E --> F[Apply shell and terminal preferences]
  F --> G[Ready for daily use]
```

<a id="en-setup"></a>
### 🚀 Prerequisites, Installation & Configuration

> [!IMPORTANT]
> Read the script before running it. It uses `sudo`, modifies your login shell, and overwrites `~/.zshrc` and `~/.vimrc` after creating backups.

<details>
<summary><strong>Run the setup</strong></summary>

```bash
git clone https://github.com/YohanVallier/linux-terminal-vim-setup.git
cd linux-terminal-vim-setup
chmod +x configurar_terminal_vim.sh
./configurar_terminal_vim.sh
exec zsh
```

If the Powerlevel10k setup wizard does not open, run `p10k configure` manually.

</details>

<a id="en-usage"></a>
### 💻 Usage, Commands & Examples

```zsh
ls
ls -a
ls -ll
lsf
ll
la
lt
```

<details>
<summary><strong>Commands defined in the generated ~/.zshrc</strong></summary>

| Command | Behavior |
| --- | --- |
| `ls` | `eza` with icons and directories first. |
| `ls -a` | Includes hidden files. |
| `ls -ll` | Recursive colored table. |
| `ls -ll ".pdf"` | Filters that table. |
| `lsf` | Recursive file-only paths. |
| `lsf ".c"` | Filters the `lsf` output. |
| `ll` | Human-readable grid view. |
| `la` | Detailed listing including hidden files. |
| `lt` | Tree view with icons. |

</details>

<details>
<summary><strong>Vim shortcuts written to ~/.vimrc</strong></summary>

| Action | Behavior |
| --- | --- |
| Open a file | Starts in Insert mode. |
| Click and drag | Uses SGR mouse support. |
| Right click | Opens the Vim menu. |
| Shift + right click | Opens the GNOME Terminal menu. |
| Ctrl+A | Selects all. |
| Ctrl+C / Ctrl+X | Copies or cuts to the system clipboard. |
| Ctrl+V | Pastes, or replaces the selection without overwriting the clipboard. |
| Delete with a selection | Deletes the selected line without changing the clipboard. |
| Ctrl+Z | Undoes the last change. |

</details>

<a id="en-security"></a>
### 🛡️ Security & Limitations

> [!WARNING]
> The script is not a harmless cosmetic tweak. It touches login-shell settings, writes dotfiles, and uses privileged package installation.

- The setup is validated for Ubuntu and Debian only.
- Other terminals such as Kitty, Alacritty, and Konsole still need manual font configuration.
- The backups are timestamped and local, so restoring them is a manual step.
- There is no automated test suite in this repository.

<a id="en-license"></a>
### 📄 License

MIT License (`LICENSE`).

[⬆️ Back to top](#top) · [🇧🇷 Ir para a versão em Português](#portugues)

---

<a id="portugues"></a>
## 🇧🇷 Documentação em Português

> **Um script de shell que transforma um terminal novo no Ubuntu em um ambiente mais confortável.**

`configurar_terminal_vim.sh` instala ferramentas de shell e editor, grava um novo `~/.zshrc` e `~/.vimrc`, faz backup dos arquivos antigos antes e tenta deixar a máquina pronta para o uso diário do terminal.

<p align="center">
  <a href="#pt-visao-geral">Visão Geral</a> ·
  <a href="#pt-funcionalidades">Funcionalidades</a> ·
  <a href="#pt-stack">Stack</a> ·
  <a href="#pt-arquitetura">Arquitetura</a> ·
  <a href="#pt-configuracao">Pré-requisitos e Configuração</a> ·
  <a href="#pt-uso">Uso</a> ·
  <a href="#pt-seguranca">Segurança</a> ·
  <a href="#pt-licenca">Licença</a>
</p>

<a id="pt-visao-geral"></a>
### 🎯 Visão Geral

<table>
  <tr>
    <td width="50%" valign="top">
      <h4>O que resolve</h4>
      <ul>
        <li>Padroniza um terminal Linux com Zsh, comandos de listagem legíveis e busca no histórico.</li>
        <li>Configura o Vim com suporte a mouse e comportamento de clipboard do sistema.</li>
        <li>Faz backup antes de sobrescrever os arquivos de configuração do shell e do editor.</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h4>Para quem é</h4>
      <ul>
        <li>Pessoas montando uma máquina nova com Ubuntu ou Debian.</li>
        <li>Usuários que querem uma base repetível para shell e editor.</li>
        <li>Quem prefere um script em vez de configurar dotfiles manualmente.</li>
      </ul>
    </td>
  </tr>
</table>

<a id="pt-funcionalidades"></a>
### ✨ Principais Funcionalidades

<table>
  <tr>
    <td width="50%" valign="top">
      <h4>Configuração do shell</h4>
      <ul>
        <li>Instala pacotes base com `apt`, incluindo `zsh`, `vim-gtk3`, `xclip` e `fzf`.</li>
        <li>Instala fontes MesloLGS NF, Oh My Zsh, Powerlevel10k e fast-syntax-highlighting quando necessário.</li>
        <li>Tenta definir o Zsh como shell padrão e aplicar preferências de fonte do terminal.</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h4>Comportamento do editor e segurança</h4>
      <ul>
        <li>Grava um `~/.zshrc` e um `~/.vimrc` personalizados.</li>
        <li>Faz backup dos arquivos antigos com timestamp antes de substituir.</li>
        <li>Para imediatamente em caso de falha porque o script usa `set -e`.</li>
      </ul>
    </td>
  </tr>
</table>

<a id="pt-stack"></a>
### 🧰 Stack Tecnológica

| Área | O que é usado |
| --- | --- |
| Scripting de shell | Bash |
| Shell interativo | Zsh |
| Editor | Vim |
| Pacotes | apt |
| Experiência do shell | Oh My Zsh, Powerlevel10k, fast-syntax-highlighting, fzf, eza |
| Plataformas alvo | Ubuntu e Debian |

<a id="pt-arquitetura"></a>
### 🏗️ Arquitetura e Fluxos

```mermaid
flowchart LR
  A[Iniciar script] --> B[Instalar pacotes]
  B --> C[Instalar fontes e plugins do shell]
  C --> D[Fazer backup dos dotfiles]
  D --> E[Gravar ~/.zshrc e ~/.vimrc]
  E --> F[Aplicar preferências do shell e do terminal]
  F --> G[Pronto para o uso diário]
```

<a id="pt-configuracao"></a>
### 🚀 Pré-requisitos, Instalação & Configuração

> [!IMPORTANT]
> Leia o script antes de rodar. Ele usa `sudo`, altera o shell de login e sobrescreve `~/.zshrc` e `~/.vimrc` depois de criar backups.

<details>
<summary><strong>Executar a configuração</strong></summary>

```bash
git clone https://github.com/YohanVallier/linux-terminal-vim-setup.git
cd linux-terminal-vim-setup
chmod +x configurar_terminal_vim.sh
./configurar_terminal_vim.sh
exec zsh
```

Se o assistente do Powerlevel10k não abrir, rode `p10k configure` manualmente.

</details>

<a id="pt-uso"></a>
### 💻 Uso, Comandos & Exemplos

```zsh
ls
ls -a
ls -ll
lsf
ll
la
lt
```

<details>
<summary><strong>Comandos definidos no ~/.zshrc gerado</strong></summary>

| Comando | Comportamento |
| --- | --- |
| `ls` | `eza` com ícones e diretórios primeiro. |
| `ls -a` | Inclui arquivos ocultos. |
| `ls -ll` | Tabela recursiva colorida. |
| `ls -ll ".pdf"` | Filtra essa tabela. |
| `lsf` | Caminhos de arquivos apenas, de forma recursiva. |
| `lsf ".c"` | Filtra a saída do `lsf`. |
| `ll` | Grade com tamanho legível. |
| `la` | Listagem detalhada com arquivos ocultos. |
| `lt` | Árvore com ícones. |

</details>

<details>
<summary><strong>Atalhos escritos no ~/.vimrc</strong></summary>

| Ação | Comportamento |
| --- | --- |
| Abrir arquivo | Já entra em modo Insert. |
| Clique e arraste | Usa suporte a mouse SGR. |
| Botão direito | Abre o menu do Vim. |
| Shift + botão direito | Abre o menu do GNOME Terminal. |
| Ctrl+A | Seleciona tudo. |
| Ctrl+C / Ctrl+X | Copia ou recorta para o clipboard do sistema. |
| Ctrl+V | Cola, ou substitui a seleção sem sobrescrever o clipboard. |
| Delete com seleção | Apaga a linha selecionada sem mexer no clipboard. |
| Ctrl+Z | Desfaz a última alteração. |

</details>

<a id="pt-seguranca"></a>
### 🛡️ Segurança & Limitações

> [!WARNING]
> O script não é um ajuste cosmético inocente. Ele mexe em configurações do shell de login, escreve dotfiles e usa instalação privilegiada de pacotes.

- A configuração é validada apenas para Ubuntu e Debian.
- Terminais como Kitty, Alacritty e Konsole ainda precisam de configuração manual de fonte.
- Os backups são locais e com timestamp, então restaurar é um passo manual.
- Não existe suíte automática de testes neste repositório.

<a id="pt-licenca"></a>
### 📄 Licença

Licença MIT (`LICENSE`).

[⬆️ Voltar ao topo](#top) · [🇺🇸 Switch to English](#english)
