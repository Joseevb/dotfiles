source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
#function fish_greeting
#    # smth smth
#end

# Aliases
alias fzf "fzf --tmux"
alias open xdg-open
alias vim nvim
alias vi "bob run nightly -- -u ~/.config/nvim-mini/init.lua"
alias mvci "mvn clean install"
alias gjf 'fd -e java -X google-java-format --replace {}'
alias gjfo 'fd -e java -X google-java-format -aosp --replace {}'
alias mvsr "mvn spring-boot:run"
alias mvss "mvn spring-boot:start"
alias mvsc "mvn spring-boot:stop"
alias lg lazygit
alias ldock lazydocker
alias dcu "docker compose up"
alias dcd "docker compose down"
alias dcub "docker compose up --build"
alias kill_mysql 'sudo /etc/init.d/mysql stop'
alias tm tmux
alias sf "fd --type f --hidden --exclude .git | fzf-tmux -p --reverse | xargs nvim"
alias ls "eza --icons=always -s=type"
alias l "ls -1"
alias tree "l -T"
alias ginit 'g init && gaa && gcam "initialized project"'
alias glg "g log --graph --abbrev-commit --decorate --format=format:'%C(bold blue)%h%C(reset) - %C(bold cyan)%aD%C(reset) %C(bold green)(%ar)%C(reset)%C(auto)%d%C(reset)%n%C(white)%s%C(reset) %C(dim white)- %an%C(reset)'"
alias bathelp 'bat --plain --language=help'
alias oc opencode
alias occ 'opencode -c'
alias yay paru

# Yazi
function y
    set tmp (mktemp -t "yazi-cwd.XXXXXX")
    yazi $argv --cwd-file=$tmp
    set cwd (cat $tmp)
    if test -n "$cwd"; and test "$cwd" != "$PWD"
        cd $cwd
    end
    rm -f $tmp
end

# Help function
function help
    $argv --help 2>&1 | bathelp
end

# Vi key bindings
set -g fish_key_bindings fish_vi_key_bindings

# Starship
# starship init fish | source

# Zoxide
zoxide init fish --cmd cd | source

# FZF fish key bindings
fzf --fish | source

# Pipx completions
# register-python-argcomplete pipx | source

# Tmux git autofetch
# function tmux_git_autofetch --on-variable PWD
#     /home/jose/.tmux/plugins/tmux-git-autofetch/git-autofetch.tmux --current &
# end

if status is-interactive
    atuin init fish | source
end
~/.local/bin/mise activate fish | source

# Wine for Yabridge
set -gx WINELOADER (command -v wine)
