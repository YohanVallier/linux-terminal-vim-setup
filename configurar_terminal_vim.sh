#!/usr/bin/env bash
set -e

echo "=== Iniciando configuracao completa do Terminal (Zsh + Powerlevel10k + eza + fzf + Vim) ==="

# 1. Atualizar pacotes e instalar dependencias
sudo apt update
sudo apt install -y zsh git curl vim vim-gtk3 xclip fzf fonts-powerline

# 2. Instalar eza (listagem moderna com icones)
if ! command -v eza >/dev/null 2>&1; then
    sudo mkdir -p /etc/apt/keyrings
    wget -qO- https://raw.githubusercontent.com/eza-community/eza/main/deb.asc | sudo gpg --dearmor -o /etc/apt/keyrings/gierens.gpg
    echo "deb [signed-by=/etc/apt/keyrings/gierens.gpg] http://deb.gierens.de stable main" | sudo tee /etc/apt/sources.list.d/gierens.list
    sudo chmod 644 /etc/apt/keyrings/gierens.gpg /etc/apt/sources.list.d/gierens.list
    sudo apt update
    sudo apt install -y eza
fi

# 3. Instalar fontes MesloLGS NF (recomendadas pelo Powerlevel10k)
FONT_DIR="$HOME/.local/share/fonts"
mkdir -p "$FONT_DIR"
for font in "MesloLGS%20NF%20Regular.ttf" "MesloLGS%20NF%20Bold.ttf" "MesloLGS%20NF%20Italic.ttf" "MesloLGS%20NF%20Bold%20Italic.ttf"; do
    dest="$FONT_DIR/${font//%20/ }"
    if [ ! -f "$dest" ]; then
        curl -fsSL "https://github.com/romkatv/powerlevel10k-media/raw/master/$font" -o "$dest"
    fi
done
fc-cache -fv >/dev/null 2>&1 || true

# 4. Instalar Oh My Zsh (modo nao-interativo)
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

# 5. Instalar tema Powerlevel10k
if [ ! -d "$ZSH_CUSTOM/themes/powerlevel10k" ]; then
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$ZSH_CUSTOM/themes/powerlevel10k"
fi

# 6. Instalar plugin fast-syntax-highlighting
if [ ! -d "$ZSH_CUSTOM/plugins/fast-syntax-highlighting" ]; then
    git clone https://github.com/zdharma-continuum/fast-syntax-highlighting.git "$ZSH_CUSTOM/plugins/fast-syntax-highlighting"
fi

# 7. Backup de configuracoes anteriores
[ -f "$HOME/.zshrc" ] && cp "$HOME/.zshrc" "$HOME/.zshrc.bak.$(date +%Y%m%d%H%M%S)"
[ -f "$HOME/.vimrc" ] && cp "$HOME/.vimrc" "$HOME/.vimrc.bak.$(date +%Y%m%d%H%M%S)"

# 8. Escrever ~/.zshrc completo e validado
cat << 'EOF' > "$HOME/.zshrc"
# Ativa o prompt instantaneo do Powerlevel10k. Deve ficar proximo ao topo do ~/.zshrc.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Caminho para a instalacao do Oh My Zsh.
export ZSH="$HOME/.oh-my-zsh"

# Define o nome do tema a ser carregado
ZSH_THEME="powerlevel10k/powerlevel10k"

# Plugins ativos
plugins=(git)

source $ZSH/oh-my-zsh.sh

# ========================================
# ALIASES E FUNCOES DE LISTAGEM COLORIDA (EZA / FIND)
# ========================================

export EZA_COLORS="di=1;38;5;39:.*/=1;38;5;141:.*=38;5;211:ex=1;38;5;82:*.py=38;5;220:*.c=38;5;75:*.cpp=38;5;33:*.h=38;5;111:*.js=38;5;214:*.jsx=38;5;215:*.ts=38;5;38:*.tsx=38;5;45:*.html=38;5;202:*.css=38;5;135:*.scss=38;5;169:*.json=38;5;178:*.yaml=38;5;180:*.yml=38;5;180:*.toml=38;5;173:*.env=38;5;226:*.md=38;5;117:*.txt=38;5;250:*.sh=38;5;120:*.zsh=38;5;119:*.sql=38;5;81:*.db=38;5;74:*.sqlite=38;5;74:*.pdf=38;5;203:*.csv=38;5;114:*.xlsx=38;5;34:*.png=38;5;177:*.jpg=38;5;176:*.svg=38;5;216:*.zip=38;5;197:*.tar=38;5;161:*.gz=38;5;161:*.deb=38;5;196:Dockerfile=1;38;5;39:Makefile=1;38;5;209"

# Colore cada parte do caminho sem alternancia complexa (compativel com mawk e gawk)
_colorir_caminho() {
    awk -v path="$1" '
    BEGIN {
        c_reset = "\033[0m"
        c_dir   = "\033[1;38;5;39m"
        c_hdir  = "\033[1;38;5;141m"
        c_hfile = "\033[38;5;211m"
        c_pdf   = "\033[1;38;5;203m"
        c_json  = "\033[38;5;178m"
        c_py    = "\033[38;5;220m"
        c_c     = "\033[38;5;75m"
        c_js    = "\033[38;5;214m"
        c_ts    = "\033[38;5;38m"
        c_md    = "\033[38;5;117m"
        c_html  = "\033[38;5;202m"
        c_css   = "\033[38;5;135m"
        c_sh    = "\033[38;5;120m"
        c_img   = "\033[38;5;177m"
        c_def   = "\033[1;37m"

        n = split(path, parts, "/")
        out = ""
        for (i = 1; i <= n; i++) {
            p = parts[i]
            sep = (i < n) ? "/" : ""
            if (p == "." || p == "..") {
                out = out c_dir p c_reset sep
            } else if (i < n) {
                if (substr(p, 1, 1) == ".") {
                    out = out c_hdir p c_reset sep
                } else {
                    out = out c_dir p c_reset sep
                }
            } else {
                if (substr(p, 1, 1) == ".") {
                    out = out c_hfile p c_reset
                } else if (p ~ /\.pdf$/) {
                    out = out c_pdf p c_reset
                } else if (p ~ /\.json$/) {
                    out = out c_json p c_reset
                } else if (p ~ /\.py$/) {
                    out = out c_py p c_reset
                } else if (p ~ /\.c$/ || p ~ /\.cpp$/ || p ~ /\.h$/) {
                    out = out c_c p c_reset
                } else if (p ~ /\.js$/ || p ~ /\.jsx$/) {
                    out = out c_js p c_reset
                } else if (p ~ /\.ts$/ || p ~ /\.tsx$/) {
                    out = out c_ts p c_reset
                } else if (p ~ /\.md$/) {
                    out = out c_md p c_reset
                } else if (p ~ /\.html$/ || p ~ /\.htm$/) {
                    out = out c_html p c_reset
                } else if (p ~ /\.css$/ || p ~ /\.scss$/) {
                    out = out c_css p c_reset
                } else if (p ~ /\.sh$/ || p ~ /\.zsh$/) {
                    out = out c_sh p c_reset
                } else if (p ~ /\.png$/ || p ~ /\.jpg$/ || p ~ /\.jpeg$/ || p ~ /\.svg$/ || p ~ /\.webp$/) {
                    out = out c_img p c_reset
                } else {
                    out = out c_def p c_reset
                }
            }
        }
        printf "%s", out
    }'
}

# Remove alias previo de ls para evitar conflito com a definicao da funcao
unalias ls 2>/dev/null
ls() {
    if [ "$1" = "-ll" ]; then
        local filtro="$2"
        local linha inode blocos perms links usuario grupo tamanho mes dia hora_ano resto caminho perms_colorida
        local c_reset="\033[0m"
        local c_hdr="\033[1;38;5;51m"
        local c_inode="\033[38;5;244m"
        local c_blocos="\033[38;5;109m"
        local c_links="\033[1;38;5;249m"
        local c_user="\033[1;38;5;114m"
        local c_group="\033[38;5;150m"
        local c_size="\033[1;38;5;220m"
        local c_date="\033[38;5;180m"
        local c_p_dir="\033[1;38;5;39m"
        local c_p_r="\033[1;38;5;82m"
        local c_p_w="\033[1;38;5;214m"
        local c_p_x="\033[1;38;5;196m"
        local c_p_dash="\033[38;5;240m"

        printf "${c_hdr}%8s %6s %-10s %3s %-13s %-13s %10s %8s %s${c_reset}\n" \
            "INODE" "BLOCOS" "PERMISSOES" "LINKS" "USUARIO" "GRUPO" "TAMANHO" "DATA/HORA" "CAMINHO"

        while IFS= read -r linha; do
            [ -z "$linha" ] && continue
            read -r inode blocos perms links usuario grupo tamanho mes dia hora_ano resto <<< "$linha"
            [ -z "$inode" ] && continue

            if [ -n "$filtro" ]; then
                case "${resto:l}" in
                    *"${filtro:l}"*) ;;
                    *) continue ;;
                esac
            fi

            perms_colorida=$(printf '%s' "$perms" | awk \
                -v d="$c_p_dir" -v r="$c_p_r" -v w="$c_p_w" -v x="$c_p_x" -v dash="$c_p_dash" -v rst="$c_reset" '
            {
                out = ""
                n = split($0, ch, "")
                for (i = 1; i <= n; i++) {
                    c = ch[i]
                    if (i == 1 && c == "d") out = out d c rst
                    else if (c == "r") out = out r c rst
                    else if (c == "w") out = out w c rst
                    else if (c == "x" || c == "s" || c == "t") out = out x c rst
                    else if (c == "-") out = out dash c rst
                    else out = out rst c rst
                }
                printf "%s", out
            }')

            caminho=$(_colorir_caminho "$resto")

            printf "${c_inode}%8s${c_reset} ${c_blocos}%6s${c_reset} %s ${c_links}%3s${c_reset} ${c_user}%-13s${c_reset} ${c_group}%-13s${c_reset} ${c_size}%10s${c_reset} ${c_date}%3s %2s %5s${c_reset} %s\n" \
                "$inode" "$blocos" "$perms_colorida" "$links" "$usuario" "$grupo" "$tamanho" "$mes" "$dia" "$hora_ano" "$caminho"
        done < <(find . \( -type d -o -type f \) -ls 2>/dev/null)
    else
        eza --icons --group-directories-first "$@"
    fi
}

# Lista apenas arquivos (nao verbose) no diretorio atual e subdiretorios; aceita filtro (ex.: lsf ".pdf")
lsf() {
    local filtro="$1"
    local arq
    while IFS= read -r arq; do
        [ -z "$arq" ] && continue
        if [ -n "$filtro" ]; then
            case "${arq:l}" in
                *"${filtro:l}"*) ;;
                *) continue ;;
            esac
        fi
        _colorir_caminho "$arq"
        printf "\n"
    done < <(find . -type f 2>/dev/null)
}

alias ll='eza -lh --icons --grid --group-directories-first'
alias la='eza -lah --icons --group-directories-first'
alias lt='eza --tree --icons'
alias grep='grep --color=auto'
alias diff='diff --color=auto'
alias ip='ip -color=auto'

# ========================================
# AMBIENTE E FERRAMENTAS (PATH / NVM)
# ========================================

export TERM=xterm-256color

# Adicionado pelo pipx
export PATH="$PATH:$HOME/.local/bin"

# Adicionado pela ferramenta CLI do LM Studio (lms)
export PATH="$PATH:$HOME/.lmstudio/bin"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# ========================================
# TEMA POWERLEVEL10K
# ========================================

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# ========================================
# REALCE DE SINTAXE NO TERMINAL (POR ULTIMO)
# ========================================

if [ -f ~/.oh-my-zsh/custom/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh ]; then
    source ~/.oh-my-zsh/custom/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh
fi

# Desativa o chroma de 'source' para que caminhos como ~/.zshrc recebam cor de arquivo
FAST_HIGHLIGHT[chroma-source]=""

typeset -A FAST_HIGHLIGHT_STYLES
FAST_HIGHLIGHT_STYLES[default]='fg=252'
FAST_HIGHLIGHT_STYLES[builtin]='fg=51,bold'
FAST_HIGHLIGHT_STYLES[command]='fg=82,bold'
FAST_HIGHLIGHT_STYLES[subcommand]='fg=118'
FAST_HIGHLIGHT_STYLES[alias]='fg=220,bold'
FAST_HIGHLIGHT_STYLES[function]='fg=213,bold'
FAST_HIGHLIGHT_STYLES[single-hyphen-option]='fg=208,bold'
FAST_HIGHLIGHT_STYLES[double-hyphen-option]='fg=208,bold'
FAST_HIGHLIGHT_STYLES[path]='fg=75,underline'
FAST_HIGHLIGHT_STYLES[path-to-dir]='fg=39,bold,underline'
FAST_HIGHLIGHT_STYLES[globbing]='fg=141,bold'
FAST_HIGHLIGHT_STYLES[single-quoted-argument]='fg=222'
FAST_HIGHLIGHT_STYLES[double-quoted-argument]='fg=222'
FAST_HIGHLIGHT_STYLES[commandseparator]='fg=196,bold'

# ========================================
# BUSCA INTERATIVA NO HISTORICO (CTRL+R COM FZF E CURINGA *)
# ========================================

__hist_glob_search() {
  local tmp cmd
  tmp=$(mktemp) || return
  fc -rln 1 | sed 's/^[[:space:]]*//; s/[[:space:]]*$//' | awk 'NF && !seen[$0]++' > "$tmp"

  cmd=$(fzf --disabled --height 40% --layout=reverse --border \
    --prompt="Histórico (*): " \
    --bind "change:reload:bash -c 'shopt -s nocasematch; q=\$1; f=\$2; if [[ -z \$q ]]; then cat \"\$f\"; elif [[ \$q == *\"*\"* ]]; then while IFS= read -r l; do [[ \"\$l\" == \$q ]] && printf \"%s\\n\" \"\$l\"; done < \"\$f\"; else grep -iF -- \"\$q\" \"\$f\" || true; fi' _ {q} '$tmp'" < "$tmp")

  rm -f "$tmp"

  if [[ -n "$cmd" ]]; then
    LBUFFER="$cmd"
    RBUFFER=""
  fi
  zle reset-prompt
}
zle -N __hist_glob_search
bindkey '^R' __hist_glob_search
EOF

# 9. Escrever ~/.vimrc completo e validado
cat << 'EOF' > "$HOME/.vimrc"
set nocompatible
filetype plugin indent on
syntax on
set number
set encoding=utf-8
set clipboard=unnamedplus

" Suporte completo ao mouse SGR e menu de contexto ao clicar com o botao direito
set mouse=a
set mousemodel=popup_setpos
if has("mouse_sgr")
  set ttymouse=sgr
endif

" Selecionar tudo (Ctrl+A)
nnoremap <C-a> ggVG
inoremap <C-a> <Esc>ggVG
vnoremap <C-a> <Esc>ggVG

" Copiar (Ctrl+C): copia toda a selecao visual ou a linha atual
vnoremap <C-c> "+y
nnoremap <C-c> "+yy
inoremap <C-c> <C-o>"+yy

" Recortar (Ctrl+X): recorta toda a selecao visual ou a linha atual
vnoremap <C-x> "+x
nnoremap <C-x> "+dd
inoremap <C-x> <C-o>"+dd

" Colar (Ctrl+V): no modo Visual, apaga a selecao sem sujar o clipboard e cola
nnoremap <C-v> "+p
inoremap <C-v> <C-r>+
vnoremap <C-v> "_d"+P

" Apagar a linha toda quando houver selecao e apertar Delete
vnoremap <Del> "_dd

" Desfazer (Ctrl+Z)
nnoremap <C-z> u
inoremap <C-z> <C-o>u
vnoremap <C-z> <Esc>u

" Abrir automaticamente no modo Insert (arquivos existentes e novos)
autocmd VimEnter * startinsert
EOF

# 10. Configurar fonte MesloLGS NF no perfil padrao do GNOME Terminal (se disponivel)
if command -v gsettings >/dev/null 2>&1 && command -v dconf >/dev/null 2>&1; then
    PROFILE_ID=$(gsettings get org.gnome.Terminal.ProfilesList default 2>/dev/null | tr -d "'")
    if [ -n "$PROFILE_ID" ]; then
        DCONF_PATH="/org/gnome/terminal/legacy/profiles:/:$PROFILE_ID"
        dconf write "${DCONF_PATH}/use-system-font" "false"
        dconf write "${DCONF_PATH}/font" "'MesloLGS NF 12'"
    fi
fi

# 11. Definir Zsh como shell padrao do usuario atual
ZSH_PATH=$(command -v zsh)
if [ -n "$ZSH_PATH" ] && [ "$SHELL" != "$ZSH_PATH" ]; then
    sudo chsh -s "$ZSH_PATH" "$USER" || chsh -s "$ZSH_PATH"
fi

echo "=== Configuracao concluida com sucesso! ==="
echo "Rode 'exec zsh' (ou reinicie o terminal) para aplicar tudo."
