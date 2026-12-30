zstyle ':completion:*' menu no # Disable the completion menu in favor of `fzf-tab` plugin.
# shellcheck disable=SC2016
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
# shellcheck disable=SC2016
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:*' fzf-flags "$FZF_DEFAULT_COLORS" --height='20%' --margin='0,2'
zstyle ':fzf-tab:*' fzf-bindings 'ctrl-j:ignore' 'ctrl-k:ignore'
