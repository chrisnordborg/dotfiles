export PATH=/usr/lib/qt6/bin:/usr/lib/qt6/bin:/home/archer/.config/scripts:/usr/local/sbin:/usr/local/bin:/usr/bin:/opt/android-sdk/platform-tools:/usr/bin/site_perl:/usr/bin/vendor_perl:/usr/bin/core_perl
# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"
     
# source global shell alias & variables files
#[ -f "$XDG_CONFIG_HOME/shell/aliases" ] && source "$XDG_CONFIG_HOME/shell/aliases"
#[ -f "$XDG_CONFIG_HOME/shell/vars" ] && source "$XDG_CONFIG_HOME/shell/vars"

# cmp opts
zstyle ':completion:*' menu select # tab opens cmp menu
zstyle ':completion:*' special-dirs true # force . and .. to show in cmp menu
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS} ma=0\;33 # colorize cmp menu
#zstyle ':completion:*' file-list true # more detailed list
zstyle ':completion:*' squeeze-slashes false # explicit disable to allow /*/ expansion

# main opts
setopt auto_menu menu_complete # autocmp first menu match
setopt autocd # type a dir to cd
setopt auto_param_slash # when a dir is completed, add a / instead of a trailing space
setopt no_case_glob no_case_match # make cmp case insensitive
setopt globdots # include dotfiles
setopt extended_glob # match ~ # ^
setopt interactive_comments # allow comments in shell
unsetopt prompt_sp # don't autoclean blanklines
stty stop undef # disable accidental ctrl s


zstyle ':completion:*' completer _expand _complete _ignored _match _correct _approximate _prefix
zstyle ':completion:*' matcher-list 'm:{[:lower:]}={[:upper:]} m:{[:lower:][:upper:]}={[:upper:][:lower:]} l:|=* r:|=*'
zstyle :compinstall filename '/home/archer/.config/zsh/.zshrc'
autoload -Uz compinit
compinit


# History file location and limits
HISTFILE=~/.config/zsh/.histfile
HISTSIZE=1000          # Number of commands kept in memory
SAVEHIST=1000          # Number of commands saved to file
# You may have to run the following to enable saving to the file.
# mkdir -p ~/.config/zsh
# touch ~/.config/zsh/.histfile
# chmod 600 ~/.config/zsh/.histfile

# History behavior options
setopt append_history         # Append to history file instead of overwriting
setopt inc_append_history     # Save each command to the history file immediately
setopt share_history          # Share command history across all zsh sessions
# on exit, history appends rather than overwrites; history is appended as soon as cmds executed; history shared across sessions

# Better filtering and usability
setopt hist_ignore_all_dups   # Remove older duplicate commands
setopt hist_ignore_dups       # Ignore consecutive duplicates
setopt hist_save_no_dups      # Don't write duplicate commands to the file
setopt hist_reduce_blanks     # Remove extra whitespace before saving
setopt hist_ignore_space      # Don't save commands starting with a space
setopt hist_verify            # Show the command before executing when expanded from history


# -e to bind to EMACS mode, and -v to bind to vim mode (but thit changes ESC and TAB behaviour to break tab completion among other things.
#bindkey -e	
bindkey -v
#Reduce Escape delay
export KEYTIMEOUT=1
# bind DEL button to delete-char instead of ~
bindkey '\e[3~' delete-char

## Run fastfetch as welcome message
#fastfetch

###################################
####### Setting up prompt  ########
###################################
# 1. echo / print / startup commands: Display information once when a new terminal session starts.
# 2. PROMPT (PS1): Defines what appears before every command you enter.
# 3. RPROMPT: Defines what appears on the right-hand side of every command line
# 4. PROMPT2: When ZSH expects you to continue entering a command, for example when you forget to close a quotation mark.
# fallback prompt is 'hostname%' in case of something wrong with the statement below.

### Sequence	Description	Example
# %~	Working directory, with home abbreviated	~/dotfiles
# %/	Full absolute working directory	/home/user/dotfiles
# %c or %.	Current directory name only	.config
# %C	Current directory name, without home abbreviation	dotfiles
# %n	Username	chris
# %m	Short hostname	desktop
# %M	Full hostname	desktop.local
# %h	Current history event number	125
# %?	Exit status of previous command	0
# %#	# for root, % otherwise	%
# %!	History event number	125
# %j	Number of active jobs	0
# %t	Current time (12-hour)	4:30PM
# %T	Current time (24-hour)	16:30
# %D	Current date (YY-MM-DD)	26-12-19

### Colours and formatting
# Zsh has built-in formatting escapes:
# Sequence	Effect
# %F{red}	Set foreground colour
# %K{blue}	Set background colour
# %f	Reset foreground colour
# %k	Reset background colour
# %B	Bold on
# %b	Bold off
# %U	Underline on
# %u	Underline off
# %S	Standout on
# %s	Standout off

NEWLINE=$'\n'
#     Shell | Uptime | OS version
#echo -e "${NEWLINE}\033[48;2;46;52;64;38;2;216;222;233m $0 \033[0m\033[48;2;59;66;82;38;2;216;222;233m $(uptime -p | cut -c 4-) \033[0m\033[48;2;76;86;106;38;2;216;222;233m $(uname -r) \033[0m"

# PRIMARY PROMPT 
#     pwd >
PROMPT="${NEWLINE} %k%F{#058c4b}%B %~ %K%F{#058c4b}❯ %k%f%b"
#PS1='%F{blue}%B%~%b%f %F{green}❯%f '
#     Time | user | pwd | >
#PROMPT="${NEWLINE}%K{#2E3440}%F{#E5E9F0}$(date +%_I:%M%P) %K{#3b4252}%F{#ECEFF4} %n %K{#4c566a} %~ %f%k ❯ "

# RIGHT-SIDE PROMPT 
#     Military time
#RPROMPT='%F{yellow}%T%f'

# MULTILINE PROMPT 
PROMPT2='%F{8}... %f'

# Save current directory on shell exit
precmd() {
    echo "$PWD" > /tmp/last_terminal_dir
}
#precmd () { print -Pn "\e]2;%-3~\a"; }



#####################
#####   BIND   #####
#####################
# ^ means ctrl
#bindkey "^i" beginning-of-line   #mixes up with kittys conf saying Ctrl + i means Tab. Also interferas with autocompletion.
bindkey "^a" end-of-line
bindkey "^k" kill-line
bindkey "^b" backward-word
bindkey "^w" forward-word
bindkey "^J" history-search-forward
bindkey "^K" history-search-backward
#bindkey '^R' fzf-history-widget

# Load fzf key bindings (Arch Linux default path)
#[[ -f /usr/share/fzf/key-bindings.zsh ]] && source /usr/share/fzf/key-bindings.zsh

#####################
#####  ALIASES  #####
#####################
#  AVOID ALIASES NAMED AFTER SHELL RESERVED WORDS (if, then, fi, for, while, ect)
#  THEY CAN CAUSE DIFFICULT-TO-DIAGNOSE PARSING PROBLEMS
# 
alias po="poweroff"
alias c="clear"
alias v="nvim"
alias f="fff"
alias cat="bat"
alias l="ls -lh --color=auto --group-directories-first"
alias ls="ls -h --color=auto --group-directories-first"
#alias ls="ls -lah --color=auto --group-directories-first \
#					&& echo '-----------------------------' \
#					&& printf '%s 	files' '$(ls -1A | wc -l)' 	\
#					&& printf '\n%s 	files recursively\n' '$(find . -type f | wc -l)'"
alias la="ls -lah --color=auto --group-directories-first"
alias cw="ls -1|wc -l"
alias cwr="find -type f|wc -l"
alias diff='diff --color=auto'
alias grep="grep --color=auto"
alias find="find . -iname"
alias ip='ip -c=auto'
alias shell="exec $SHELL -l"
alias fk="sudo !!"
alias mv="mv -i"
alias rm="rm -Iv"
alias rmr="sudo rm -rIv"
alias df="df -h"
alias du="du -h -d 1"
alias k="killall"
alias p="ps aux | grep $1"
alias ff="fastfetch"
alias cf="ls -1 | wc -l"
alias cfr="find -type f|wc -l"

# Configuration files
alias zshconf="nvim ~/.config/zsh/.zshrc"
alias zshsource="source ~/.config/zsh/.zshrc"
#alias zshconf="nvim ~/.zshrc"
#alias zshsource="source ~/.zshrc"
alias zshhist="nvim ~/.config/zsh/.histfile"
alias dmconf="nvim ~/dmenu/config.def.h"
alias dmmake="sudo make --directory=/home/archer/dmenu/ clean install"
alias nvimconf="nvim ~/.config/nvim/init.lua"
alias dunstconf="nvim ~/.config/dunst/dunstrc"
alias kittyconf="nvim ~/.config/kitty/kitty.conf"
alias picomconf="nvim ~/.config/picom/picom.conf"
#alias aliases="nvim ~/.config/shell/aliases"
#alias wp='feh --bg-scale "$(find ~/dotfiles/wallpapers/ -type f | shuf -n 1)"'
alias i3conf="nvim ~/.config/i3/config"
alias i3statusconf="nvim ~/.config/i3/i3status.conf"
alias polybarconf="nvim ~/.config/polybar/config.ini"
alias launchpoly="~/.config/polybar/launch.sh"
alias hyprconf="nvim ~/.config/hypr/hyprland.lua"
alias keybinds="nvim ~/.config/hypr/config/keybinds.lua"
alias workspaces="nvim ~/.config/hypr/config/workspaces.lua"
alias mangoconf="nvim ~/.config/mango/config.conf"
alias waybarconf="nvim ~/.config/waybar/config.jsonc"
alias waybarhyprconf="nvim ~/.config/waybar/config_hyprland.jsonc"
alias waybarstyle="nvim ~/.config/waybar/style.css"
alias qsconf="nvim ~/dotfiles/.config/quickshell/shell.qml"

# System
alias updatemirrors="sudo reflector --latest 20 --sort rate --save /etc/pacman.d/mirrorlist"
alias stats='fastfetch'
# see keyd keynames
alias keymon="keyd monitor"
alias keyreload="sudo keyd reload"

# Scripts
alias tbh="bash ~/dotfiles/.config/scripts/toggle_bluetooth_headsets_OnOff.sh"
alias wp="bash ~/dotfiles/.config/scripts/random_wallpaper.sh"
alias bfr="sudo bash ~/dotfiles/.config/scripts/batch_file_rename.sh"
alias ytdl="echo 'See available formats: yt-dlp -F URL\nDownload video and audio: yt-dlp -f bestvideo+bestaudio URL\nDownload video: yt-dlp -f bestvideo URL\nDownload audio: yt-dlp -f bestaudio URL'"
alias ytdlv="yt-dlp -f 399"
alias ytdla="yt-dlp -f 140"
alias ytdlav="yt-dlp -f 399+140"
alias tytdl="python ~/git/yt-dlp/yt_dlp/__main__.py"
alias tytdlv="python ~/git/yt-dlp/yt_dlp/__main__.py -f 399"
alias tytdla="python ~/git/yt-dlp/yt_dlp/__main__.py -f 140"
alias tytdlav="python ~/git/yt-dlp/yt_dlp/__main__.py -f 399+140"
alias yt-dlpi="yt-dlp --ignore-config"
yt-dlp-svt() {
    if (( $# == 0 )); then
        echo "Usage: yt-dlp-svt [LANG ...] URL"
        return 1
    fi

    local url
    local config="$HOME/.config/yt-dlp/svtplay.conf"
    local metadata
    local audio_formats
    local lang_csv=""
    local -a languages
    local -a yt_args

    # All arguments except the last are language codes.
    if (( $# == 1 )); then
        url="$1"
    else
        while (( $# > 1 )); do
            if [[ ! "$1" =~ '^[a-zA-Z]{2,3}$' ]]; then
                echo "Invalid language code: $1"
                return 1
            fi

            languages+=("${1:l}")
            shift
        done

        url="$1"
        lang_csv="${(j:,:)languages}"
    fi

    metadata=$(yt-dlp --ignore-config -J "$url") || return 1

    audio_formats=$(jq -r --arg langs "$lang_csv" '
        def expand_lang:
            if . == "en" or . == "eng" then ["en", "eng"]
            elif . == "sv" or . == "swe" then ["sv", "swe"]
            else [.]
            end;

        ($langs | if . == "" then [] else split(",") end) as $requested
        | ($requested | map(expand_lang) | add // []) as $wanted

        | [
            .formats[]
            | select(.vcodec == "none")
            | select(.format_id | startswith("hls-cmaf-full-"))
            | select(.format_id | test("-(AAC|AC-3)-[0-9]+-[0-9]+ch-"))
            | {
                id: .format_id,
                lang: ((.language // "und") | ascii_downcase | split("-")[0]),
                codec: (.format_id | capture("-(?<codec>AAC|AC-3)-").codec),
                bitrate: (.format_id | capture("-(?<bitrate>[0-9]+)-[0-9]+ch-").bitrate | tonumber),
                channels: (.format_id | capture("-[0-9]+-(?<channels>[0-9]+)ch-").channels)
              } as $format
            | select($wanted == [] or ($wanted | index($format.lang)))
            | $format
        ]
        | group_by([.lang, .codec, .channels])
        | map(max_by(.bitrate).id)
        | join("+")
    ' <<< "$metadata") || return 1

    if [[ -z "$audio_formats" ]]; then
        echo "No matching SVT Play audio formats found."
        return 1
    fi

    echo "Selected audio formats:"
    printf '%s\n' "$audio_formats" | tr '+' '\n'

    yt_args=(
        --ignore-config
        --config-locations "$config"
    )

    # Override the config's --sub-langs all when languages are specified.
    if [[ -n "$lang_csv" ]]; then
        yt_args+=(--sub-langs "$lang_csv")
        echo "Selected languages: $lang_csv"
    else
        echo "Selected languages: all"
    fi

    yt-dlp "${yt_args[@]}" \
        -f "bv*+$audio_formats" \
        "$url"
}



# Backup
archupdate() {
    sudo timeshift --snapshot-device /dev/sda1 --create --comments "pre-system-update" &&
    sudo pacman -Syu
}

#alias archupdate='sudo timeshift --snapshot-device /dev/sda1 --create --comments "pre-system-update" & sudo pacman -Syu'
alias cleanhdd="sudo ntfsfix /dev/sdb2"
alias mnthdd="sudo mount -t ntfs3 -o force /dev/sdb2 /mnt/HDD_BACKUP"
alias backupdot="bash ~/dotfiles/.config/scripts/backupdotfiles.sh"
alias backupmusic="bash ~/dotfiles/.config/scripts/backupmusic.sh"
alias backupall="bash ~/dotfiles/.config/scripts/backup.sh" 
alias setupconf="nvim ~/dotfiles/.config/scripts/installation/setup.sh"
alias rs="rsync -av --delete --info=progress2"
alias rsdr="rsync -av --delete --info=progress2 --dry-run"

# Games
alias cppoefilter="cp *.filter ~/.local/share/Steam/steamapps/compatdata/238960/pfx/drive_c/users/steamuser/My\ Documents/My\ Games/Path\ of\ Exile/"
alias getgodotvim="ln -s ~/dotfiles/gamedev/godot_projects/godot-vim*/* ./" 

# GitHub
alias ga="git add ."
alias gc="git commit -m"
alias gp="git push"
alias gitoverwritelocal='git stash push -u -m "backup before hard reset" && git fetch origin && git reset --hard origin'




