# Linux Terminal & Vim Setup

Script que deixa o terminal do Ubuntu configurado para trabalhar e estudar, com Zsh, listagem legível, busca no histórico e um Vim com mouse e clipboard.

Quantas vezes a configuração do terminal se perde ao trocar de máquina? Este script refaz o ambiente em um comando e guarda cópia do que já existia.

## O que já funciona hoje

- Instala pacotes base com `apt` (incluindo `zsh`, `vim-gtk3`, `xclip`, `fzf`) e `eza` se ainda não estiver presente.
- Baixa as fontes MesloLGS NF e atualiza o cache de fontes.
- Instala Oh My Zsh, Powerlevel10k e fast-syntax-highlighting se as pastas ainda não existirem.
- Grava `~/.zshrc` e `~/.vimrc` com um conjunto de comandos e atalhos.
- Faz backup de `~/.zshrc` e `~/.vimrc` antes de trocar, com data e hora no nome (`~/.zshrc.bak.AAAAMMDDHHMMSS` e o equivalente do Vim).
- Tenta apontar a fonte do GNOME Terminal via `dconf` e definir o Zsh como shell padrão com `chsh`.
- `set -e` interrompe se um passo falhar.
- Manual em texto puro em `manual_script_e_comandos.txt`.

## Stack

Bash, Zsh, Oh My Zsh, Powerlevel10k, eza, fzf, Vim, Ubuntu e Debian.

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

### Comandos que o `~/.zshrc` define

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

### Atalhos gravados no `~/.vimrc`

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

## Como isso se aplica ao seu caso

| Se o seu caso é | O que aproveitar |
| --- | --- |
| Preparar uma máquina nova de desenvolvimento | Rodar o script e ter o shell padronizado em minutos |
| Padronizar o ambiente de um time | Usar o script como base e versionar o `~/.zshrc` gerado |
| Ter terminal com leitura melhor de permissão e tipo de arquivo | O esquema de cor por letra e o cabeçalho do `ls -ll` |
| Não perder configuração ao formatar | O backup automático antes de sobrescrever |

## Limites e estado atual

- Projeto demonstrável em desenvolvimento, sem cliente real até o momento e sem métrica de negócio para citar.
- Feito e testado para Ubuntu e Debian; outros sistemas não são suportados.
- **Leia o script antes de rodar.** Ele mexe no seu shell de login e usa `sudo`.
- Kitty, Alacritty e Konsole não recebem a fonte automaticamente: neles a font MesloLGS NF é escolhida na configuração do programa.
- O script sobrescreve `~/.zshrc` e `~/.vimrc`; o backup é a forma de voltar atrás.

## Contato

- E-mail: yohanvallier01@gmail.com
- LinkedIn: https://www.linkedin.com/in/yohan-vallier-895a342b7
- Site: https://yohanvallier.github.io/VALLIERFLUX/

Licença: MIT.
