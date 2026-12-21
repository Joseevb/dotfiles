# Personal non-sensitive environment variables.
set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx LANG en_US.UTF-8
set -gx TERM xterm-256color
set -gx tmux "tmux -u"

set -gx FZF_DEFAULT_COMMAND "fd --hidden"
set -gx FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND
set -gx FZF_ALT_C_COMMAND "$FZF_DEFAULT_COMMAND --type d"

set -gx PRETTIERD_DEFAULT_CONFIG "$HOME/.config/prettierd/.prettierrc.json"
set -gx COMPOSE_BAKE true
set -gx PNPM_HOME "$HOME/.local/share/pnpm"
