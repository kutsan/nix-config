# kutsan's nix-config

## Installation

> [!IMPORTANT]
> This repository isn't meant to be installed by others. The documentation here describes how I set it up on my own machines. Feel free to browse through the files and take whatever parts you find useful.

1. Own the configuration folder and go into it.

   On NixOS:

   ```sh
   sudo chown "$(id -un)" /etc/nixos && cd /etc/nixos
   ```

   On macOS:

   ```sh
   sudo install -d -o "$(id -un)" /etc/nix-darwin && cd /etc/nix-darwin
   ```

1. Clone the repository:

   ```sh
   nix-shell -p git --run "git clone https://github.com/kutsan/nix-config.git ."
   ```

1. Switch to the configuration, where `<host>` is a folder in `modules/hosts`, and open a new terminal.

   On NixOS:

   ```sh
   NIX_CONFIG='extra-experimental-features = nix-command flakes' nix develop --command nh os switch .#<host>
   ```

   On macOS:

   ```sh
   nix develop --command nh darwin switch .#<host>
   ```

1. Do the steps that can't be performed automatically in `~/.local/share/nix-config/manual-setup.md`.

## License

GPL-3.0
