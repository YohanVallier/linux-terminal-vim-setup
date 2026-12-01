# Linux Terminal & Vim Setup (`configurar_terminal_vim.sh`)

Automação completa em Shell Script para configurar um ambiente de terminal moderno, visual e altamente produtivo no **Ubuntu / Debian**, combinando **Zsh**, **Oh My Zsh**, **Powerlevel10k**, **eza**, **fzf**, **fast-syntax-highlighting** e um **Vim** adaptado com suporte a mouse e atalhos familiares sem abrir mão dos seus comandos nativos.

---

## Sumário

- [Visão Geral](#-visão-geral)
- [O que o Script Instala e Configura](#-o-que-o-script-instala-e-configura)
- [Pré-requisitos](#-pré-requisitos)
- [Instalação Rápida](#-instalação-rápida)
- [Comandos e Atalhos Adicionados no Terminal](#-comandos-e-atalhos-adicionados-no-terminal)
- [Atalhos e Comportamentos no Vim](#-atalhos-e-comportamentos-no-vim)
- [Estrutura do Repositório](#-estrutura-do-repositório)
- [Restauração de Backup](#-restauração-de-backup)

---

## Visão Geral

Manter um ambiente consistente entre máquinas ou após uma formatação costuma exigir dezenas de passos manuais. O `configurar_terminal_vim.sh` automatiza todo o processo em uma única execução, criando backups com carimbo de data e hora antes de alterar qualquer arquivo de configuração.

Principais ganhos no dia a dia:
- **Leitura visual imediata:** ícones e paleta de cores diferenciada por extensão, tipo de arquivo, diretório e itens ocultos.
- **Modo verbose colorido (`ls -ll`):** cabeçalho alinhado e cores individuais para cada coluna e cada letra de permissão (`d`, `r`, `w`, `x`, `-`).
- **Feedback em tempo real:** destaque de sintaxe enquanto você digita comandos no terminal.
- **Busca rápida no histórico (`Ctrl+R`):** filtro interativo com `fzf` e suporte a curingas (`*`).
- **Edição ágil no Vim:** entrada automática no modo `Insert`, clique/arraste preciso com o mouse, menu de contexto no botão direito e atalhos `Ctrl+A`, `Ctrl+C`, `Ctrl+X`, `Ctrl+V` e `Delete`.

---

## O que o Script Instala e Configura

Ao executar `./configurar_terminal_vim.sh`, o script realiza 11 etapas automaticamente:

1. **Pacotes base via `apt`:** instala `zsh`, `git`, `curl`, `vim`, `vim-gtk3` (suporte ao clipboard do sistema), `xclip`, `fzf` e `fonts-powerline`.
2. **Listagem moderna (`eza`):** adiciona o repositório oficial do `eza` e realiza a instalação caso ainda não esteja presente.
3. **Fontes `MesloLGS NF`:** baixa as 4 variantes (*Regular*, *Bold*, *Italic* e *Bold Italic*) para `~/.local/share/fonts` e atualiza o cache de fontes (`fc-cache`).
4. **Framework `Oh My Zsh`:** instala o Oh My Zsh em `~/.oh-my-zsh` em modo não-interativo.
5. **Tema `Powerlevel10k`:** clona o tema oficial em `~/.oh-my-zsh/custom/themes/powerlevel10k`.
6. **Plugin `fast-syntax-highlighting`:** instala o realce de sintaxe em tempo real para o Zsh.
7. **Backup automático de segurança:** salva cópias dos arquivos existentes em `~/.zshrc.bak.AAAAMMDDHHMMSS` e `~/.vimrc.bak.AAAAMMDDHHMMSS`.
8. **Configuração do `~/.zshrc`:** grava `EZA_COLORS`, `_colorir_caminho` (compatível com `mawk` e `gawk`), `ls`, `ls -ll`, `lsf`, aliases (`ll`, `la`, `lt`), estilos de realce e a busca `__hist_glob_search` em `Ctrl+R`.
9. **Configuração do `~/.vimrc`:** habilita numeração de linhas, clipboard compartilhado (`unnamedplus`), mouse SGR, menu de contexto no botão direito, abertura direta no modo `Insert` e atalhos modernos.
10. **Fonte do GNOME Terminal:** aplica `MesloLGS NF 12` no perfil padrão via `dconf` (quando disponível).
11. **Shell padrão (`chsh`):** define o `zsh` como shell padrão do usuário atual.

---

## Pré-requisitos

- Sistema operacional baseado em **Ubuntu** ou **Debian** com acesso a `sudo`.
- Conexão com a internet para download dos pacotes, fontes e repositórios do Oh My Zsh / Powerlevel10k.

---

## Instalação Rápida

1. **Clone este repositório (ou baixe os arquivos):**
   ```bash
   git clone https://github.com/SEU-USUARIO/SEU-REPOSITORIO.git
   cd SEU-REPOSITORIO
   ```

2. **Conceda permissão de execução ao script:**
   ```bash
   chmod +x configurar_terminal_vim.sh
   ```

3. **Execute o instalador:**
   ```bash
   ./configurar_terminal_vim.sh
   ```

4. **Recarregue o Zsh na sessão atual:**
   ```bash
   exec zsh
   ```

> **Dica:** Caso seja a primeira vez usando o Powerlevel10k e o assistente de configuração visual não inicie automaticamente, execute `p10k configure`.

---

## Comandos e Atalhos Adicionados no Terminal

### `ls` (Listagem Padrão com Ícones)
Substitui o `ls` tradicional por `eza --icons --group-directories-first`, agrupando diretórios no topo e colorindo cada arquivo de acordo com `EZA_COLORS`.
```bash
ls              # Lista a pasta atual com ícones e cores
ls -a           # Exibe também diretórios ocultos (roxo) e arquivos ocultos (rosa)
ls Documents    # Lista um diretório específico
```

### `ls -ll` e `ls -ll "filtro"` (Modo Verbose Colorido Recursivo)
Exibe um cabeçalho alinhado em ciano (`INODE`, `BLOCOS`, `PERMISSOES`, `LINKS`, `USUARIO`, `GRUPO`, `TAMANHO`, `DATA/HORA`, `CAMINHO`) e lista recursivamente diretórios e arquivos (incluindo ocultos) com cores individuais por coluna e por caractere de permissão (`d` em azul, `r` em verde, `w` em laranja, `x` em vermelho e `-` em cinza escuro).
```bash
ls -ll            # Lista tudo recursivamente em modo verbose colorido
ls -ll ".pdf"     # Filtra apenas itens contendo ".pdf" (case-insensitive)
ls -ll "shell"    # Filtra apenas itens contendo "shell" no caminho
```

### `lsf` e `lsf "filtro"` (Busca Limpa de Arquivos)
Lista apenas os caminhos dos arquivos da pasta atual e subdiretórios (sem metadados verbose), colorindo pastas intermediárias, itens ocultos e extensões.
```bash
lsf               # Lista todos os arquivos recursivamente
lsf ".pdf"        # Lista apenas arquivos PDF
lsf ".c"          # Lista apenas arquivos com ".c" no caminho
```

### `Ctrl + R` (Busca Interativa no Histórico com Curingas `*`)
Abre uma janela interativa do `fzf` com os comandos únicos do histórico em ordem reversa:
- **Texto simples** (ex.: `git`): filtra comandos que contenham o termo (ignorando maiúsculas/minúsculas).
- **Curinga glob `*`** (ex.: `*pdf*` ou `ls*c10*`): aplica correspondência de padrão com curingas.
- Pressione **Enter** para inserir o comando selecionado diretamente na linha de comando.

### Aliases Úteis
| Alias | Comando Equivalente | Descrição |
| :--- | :--- | :--- |
| `ll` | `eza -lh --icons --grid --group-directories-first` | Listagem detalhada em grade com tamanhos legíveis |
| `la` | `eza -lah --icons --group-directories-first` | Listagem detalhada incluindo arquivos e pastas ocultas |
| `lt` | `eza --tree --icons` | Visualização em árvore da estrutura de diretórios |

---

## Atalhos e Comportamentos no Vim

| Ação / Atalho | Comportamento Configurado (`~/.vimrc`) |
| :--- | :--- |
| **Abertura de arquivo** | Inicia automaticamente no modo `-- INSERT --` (`autocmd VimEnter * startinsert`) |
| **Clique / Arraste do mouse** | Posiciona o cursor na linha/coluna exata e seleciona texto com precisão SGR (`mouse=a`, `ttymouse=sgr`) |
| **Botão direito do mouse** | Abre o menu flutuante (*Undo*, *Cut*, *Copy*, *Paste*, *Delete*, *Select All*). Use `Shift + Botão Direito` para o menu do terminal |
| `Ctrl + A` | Seleciona todo o conteúdo do arquivo (`ggVG`) |
| `Ctrl + C` | Copia a seleção visual (ou a linha atual) para o clipboard do sistema |
| `Ctrl + X` | Recorta a seleção visual (ou a linha atual) para o clipboard do sistema |
| `Ctrl + V` | Cola do clipboard; se houver texto selecionado, substitui a seleção sem sujar o clipboard |
| `Delete` *(com seleção)* | Apaga toda a linha selecionada sem sobrescrever o clipboard |
| `Ctrl + Z` | Desfaz a última alteração (`u`) |

---

## Estrutura do Repositório

```text
.
├── configurar_terminal_vim.sh      # Script principal de instalação e configuração
├── manual_script_e_comandos.txt    # Documentação detalhada em texto puro
├── post_linkedin_terminal.txt      # Texto de divulgação do projeto
└── README.md                       # Documentação principal do repositório
```

---

## Restauração de Backup

Caso queira reverter para suas configurações anteriores, restaure os arquivos de backup gerados automaticamente na etapa 7:

```bash
cp ~/.zshrc.bak.AAAAMMDDHHMMSS ~/.zshrc
cp ~/.vimrc.bak.AAAAMMDDHHMMSS ~/.vimrc
exec zsh
```