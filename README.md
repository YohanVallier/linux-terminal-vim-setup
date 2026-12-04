# Linux Terminal & Vim Setup

Um script para deixar o meu Ubuntu mais legível enquanto eu estudo: Zsh, lista com ícone, busca no histórico e um Vim com mouse e clipboard.

**Status:** em desenvolvimento, para uso pessoal de estudo.  
**Quem faz:** Yohan Vallier, desenvolvedor full stack iniciante (front-end e back-end). O script foi escrito com o Cursor.  
**Cliente:** nenhum. Eu não configuro máquina de outras pessoas como serviço.

O arquivo é `configurar_terminal_vim.sh`. Antes de trocar `~/.zshrc` e `~/.vimrc`, ele copia os atuais com data e hora no nome (`~/.zshrc.bak.AAAAMMDDHHMMSS` e o equivalente do Vim).

## O que o script instala e grava

Em Ubuntu ou Debian, com `sudo` e internet, o script:

1. Instala pacotes base com `apt` (incluindo `zsh`, `vim-gtk3`, `xclip`, `fzf`).
2. Instala `eza` se ainda não estiver presente.
3. Baixa as fontes MesloLGS NF e atualiza o cache de fontes.
4. Instala Oh My Zsh, Powerlevel10k e fast-syntax-highlighting se as pastas ainda não existirem.
5. Grava `~/.zshrc` e `~/.vimrc`.
6. Tenta apontar a fonte do GNOME Terminal via `dconf`.
7. Tenta definir o Zsh como shell padrão com `chsh`.

`set -e` interrompe se um passo falhar. Kitty, Alacritty e Konsole não recebem a fonte automaticamente: neles eu escolho MesloLGS NF na configuração do programa.

Leia o script antes de rodar. Ele mexe no seu shell de login.

## Como rodar

```bash
git clone https://github.com/YohanVallier/linux-terminal-vim-setup.git
cd linux-terminal-vim-setup
chmod +x configurar_terminal_vim.sh
./configurar_terminal_vim.sh
exec zsh
```

Se o assistente do Powerlevel10k não abrir, rode `p10k configure`.

Conferência rápida:

```zsh
ls -ll
lsf ".sh"
vim /tmp/teste.txt
```

No Vim, Ctrl+R do histórico é do Zsh, não do editor. No terminal, Ctrl+R abre a busca com `fzf`. Texto sem `*` faz busca simples, sem diferenciar maiúscula. Texto com `*` (por exemplo `*pdf*`) usa curinga. Enter coloca o comando na linha.

## Comandos que o `~/.zshrc` define

```zsh
ls                  # eza com ícone, diretório primeiro
ls -a               # inclui ocultos
ls -ll              # tabela recursiva colorida
ls -ll ".pdf"       # filtra essa tabela
lsf                 # só caminhos de arquivo, recursivo
lsf ".c"            # filtra o lsf
ll                  # grade com tamanho legível
la                  # detalhe com ocultos
lt                  # árvore com ícone
```

Cabeçalho do `ls -ll`: `INODE`, `BLOCOS`, `PERMISSOES`, `LINKS`, `USUARIO`, `GRUPO`, `TAMANHO`, `DATA/HORA`, `CAMINHO`. Permissão por letra: `d` azul, `r` verde, `w` laranja, `x` vermelho, `-` cinza.

## Atalhos gravados no `~/.vimrc`

| Ação | Comportamento |
| --- | --- |
| Abrir arquivo | Já entra em modo Insert |
| Clique e arraste | Mouse SGR (`mouse=a`, `ttymouse=sgr`) |
| Botão direito | Menu do Vim. Shift + botão direito abre o menu do GNOME Terminal |
| Ctrl+A | Seleciona tudo |
| Ctrl+C / Ctrl+X | Copia ou recorta para o clipboard do sistema |
| Ctrl+V | Cola. Em seleção, troca o trecho sem gravar por cima do clipboard |
| Delete na seleção | Apaga a linha selecionada sem mexer no clipboard |
| Ctrl+Z | Desfaz |

O manual em texto puro continua em `manual_script_e_comandos.txt`.

Licença: MIT.

## Mapa do meu estudo

| Repositório | Função agora |
| --- | --- |
| [AutomatedDataPipeline](https://github.com/YohanVallier/AutomatedDataPipeline) | Frente principal: juntar planilhas de vendas e estoque em um Excel |
| [DataForge](https://github.com/YohanVallier/DataForge) | Frente principal: praticar limpeza, ETL e um modelo simples |
| [BeaconOps](https://github.com/YohanVallier/BeaconOps) | Exploração: verificar se uma API responde |
| [Fábrica n8n de dados](https://github.com/YohanVallier/n8n-multi-agent-software-factory-data-science) | Exploração. O JSON publicado não executa |
| [Fábrica n8n full stack](https://github.com/YohanVallier/n8n-multi-agent-fullstack-factory) | Desenho de fluxo multiagente full stack. O JSON publicado não executa |
| [VALLIERFLUX](https://github.com/YohanVallier/VALLIERFLUX) | Site de estudo |
| [freelance_hunter](https://github.com/YohanVallier/freelance_hunter) | Ferramenta pessoal: guardar só o que eu declarar |
| [linux-terminal-vim-setup](https://github.com/YohanVallier/linux-terminal-vim-setup) | Este repositório. Ambiente pessoal |

## English summary

Personal Ubuntu/Debian setup script for Zsh, eza, fzf history search, and a mouse-friendly Vim. It backs up existing `~/.zshrc` and `~/.vimrc` before writing. Yohan Vallier is a beginner using Cursor. This is not a client service. Read the script before running it with sudo. Command details are in Portuguese above.
