# Better ls
alias ls='eza --icons'

# Detailed listing
alias ll='eza -lh --icons --git'

# Detailed listing including hidden files
alias la='eza -lah --icons --git'

# Tree view
alias tree='eza --tree --icons'

# Reuse ls completions for eza (avoids defining a separate completion function)
compdef eza=ls

# Better cat
alias cat='bat'

# kill process
alias quitA='pkill -9 -f -i'
# =========================================================
# Core utilities
# =========================================================

alias grep='rg --color=auto'
alias diff='diff --color=auto'
alias df='df -h'

# =========================================================
# Navigation
# =========================================================

alias -- -='cd -'  # -- prevents - being parsed as a flag; cd - jumps to previous directory

lf() { # zsh follow lf navigation
    tmp=$(mktemp)
    command lf -last-dir-path="$tmp" "$@"
    if [ -f "$tmp" ]; then
        dir=$(cat "$tmp")
        rm -f "$tmp"
        [ -d "$dir" ] && [ "$dir" != "$(pwd)" ] && cd "$dir"
    fi
}

# =========================================================
# Editor
# =========================================================

alias vim='nvim'

# =========================================================
# Package Managers (Pacman & Yay)
# =========================================================

# --- Pacman (Official Repositories) ---
# Note: Pacman requires 'sudo' for installing/removing
alias pacup='sudo pacman -Syu'        # Synchronize and update system
alias pacin='sudo pacman -S'          # Install specific package(s)
alias pacrm='sudo pacman -Rns'        # Remove package, its configuration, and unneeded dependencies
alias pacsearch='pacman -Ss'          # Search for a package in official repos
alias pacclean='sudo pacman -Sc'      # Clean the pacman cache to free up space

# --- Yay (AUR + Official Repositories) ---
# Note: Yay should NEVER be run with 'sudo'
alias update='yay -Syu'               # Update everything (Official + AUR)
alias install='yay -S'                # Install a package from anywhere
alias remove='yay -Rns'               # Remove a package safely
alias search='yay -Ss'                # Search for a package anywhere
alias cleanup='yay -Sc'               # Clean yay cache

# =========================================================
# Git
# =========================================================

alias glog='PAGER="less -F -X" git log'                              # -F quit if one screen, -X no clear on exit
alias gadog='PAGER="less -F -X" git log --all --decorate --oneline --graph'
alias dotfiles='git --git-dir=$HOME/.dotfiles --work-tree=$HOME'

# =========================================================
# Video
# =========================================================

alias stream='mpv av://v4l2:/dev/video4 --fullscreen --demuxer-lavf-o=input_format=mjpeg,framerate=30 --profile=low-latency --untimed'


#Music ----

alias yta3="yt-dlp -x --audio-format mp3 --audio-quality 0 --embed-thumbnail --add-metadata"
alias yta4="yt-dlp -x --audio-format m4a --audio-quality 0 --embed-thumbnail --add-metadata"
alias ytv='yt-dlp -f "bv+ba/b" --merge-output-format mp4'
alias ytv1080='yt-dlp -f "bv*[height<=1080]+ba/b"'
alias ytv4k='yt-dlp -f "bv*[height<=2160]+ba/b"'
alias ytv8k='yt-dlp -f "bv*[height<=4320]+ba/b"'
alias ytp='yt-dlp -x --audio-format mp3 --audio-quality 0 --embed-thumbnail --add-metadata -i --yes-playlist -o "%(playlist_index)s - %(title)s.%(ext)s"'
alias mount-phone="mkdir -p ~/phone && simple-mtpfs ~/phone"
alias unmount-phone="fusermount -u ~/phone"
