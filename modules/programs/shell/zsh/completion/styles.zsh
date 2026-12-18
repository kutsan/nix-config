# Completion settings
zstyle ':completion:*:descriptions' format '[%d]' # Show descriptions in brackets.
zstyle ':completion:*' rehash true                # When new programs is installed, auto update without reloading.
zstyle ':completion:*' matcher-list 'm:{a-zA-Z-_}={A-Za-z_-}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
