{ inputs, ... }:
let
  poisonbloom = inputs.poisonbloom.lib.themes.ghostty;
in
{
  flake.modules.homeManager.ghostty =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      monospaceFont = builtins.head config.fonts.fontconfig.defaultFonts.monospace;
    in
    {
      programs.ghostty = {
        enable = true;
        package = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin pkgs.ghostty-bin;

        settings = {
          # Font families
          font-family = monospaceFont;
          window-title-font-family = monospaceFont;

          # Font size in points
          font-size = 17;

          # Font features
          font-feature = [
            "cv01"
            "cv02"
            "cv03"
            "cv04"
            "cv05"
            "cv08"
            "cv09"
            "cv10"
            "cv11"
            "cv12"
            "dlig"
            "ss04"
            "ss13"
            "zero"
          ];

          # Modify font characteristics
          adjust-underline-position = "25%";
          adjust-cell-height = "35%";
          cursor-style-blink = false;
          window-padding-x = 0;
          window-padding-y = 0;
          window-padding-balance = true;

          # Cursor
          adjust-cursor-height = "35%";
          adjust-cursor-thickness = 5;

          # Colors
          theme = "dark:${poisonbloom.flavors.dark},light:${poisonbloom.flavors.light}";
          window-colorspace = "display-p3";
          window-padding-color = "extend-always";

          # Integration
          shell-integration-features = "no-cursor,sudo,no-title";
          mouse-hide-while-typing = true;
          macos-option-as-alt = "left";

          # macOS settings
          macos-titlebar-style = "hidden";
          auto-update = "off";

          # Notifications
          notify-on-command-finish = "unfocused";
          notify-on-command-finish-action = "no-bell,notify";
          notify-on-command-finish-after = "10s";

          keybind = [
            # Common keybindings
            "super+shift+;=toggle_command_palette"

            # Prompt navigation keybindings
            "super+shift+arrow_up=jump_to_prompt:-1"
            "super+shift+arrow_down=jump_to_prompt:1"

            # Split navigation keybindings
            "super+z=toggle_split_zoom"
            "super+h=goto_split:left"
            "super+j=goto_split:down"
            "super+k=goto_split:up"
            "super+l=goto_split:right"

            # Split management keybindings
            "super+d=ignore"
            "super+d>j=new_split:down"
            "super+d>k=new_split:up"
            "super+d>h=new_split:left"
            "super+d>l=new_split:right"

            # Resize splits keybindings
            "resize/k=resize_split:up,30"
            "resize/j=resize_split:down,30"
            "resize/h=resize_split:left,30"
            "resize/l=resize_split:right,30"
            "resize/shift+k=resize_split:up,100"
            "resize/shift+j=resize_split:down,100"
            "resize/shift+h=resize_split:left,100"
            "resize/shift+l=resize_split:right,100"
            "resize/arrow_up=resize_split:up,10"
            "resize/arrow_down=resize_split:down,10"
            "resize/arrow_left=resize_split:left,10"
            "resize/arrow_right=resize_split:right,10"
            "resize/escape=deactivate_key_table"
            "resize/catch_all=ignore"
            "super+r=activate_key_table:resize"

            # Scrollback navigation keybindings
            "scrollback/j=scroll_page_lines:1"
            "scrollback/k=scroll_page_lines:-1"
            "scrollback/d=scroll_page_fractional:0.5"
            "scrollback/u=scroll_page_fractional:-0.5"
            "scrollback/ctrl+d=scroll_page_fractional:0.5"
            "scrollback/ctrl+u=scroll_page_fractional:-0.5"
            "scrollback/f=scroll_page_down"
            "scrollback/b=scroll_page_up"
            "scrollback/g>g=scroll_to_top"
            "scrollback/shift+g=scroll_to_bottom"
            "scrollback/[=jump_to_prompt:-1"
            "scrollback/]=jump_to_prompt:1"
            "scrollback/slash=start_search"
            "scrollback/n=navigate_search:next"
            "scrollback/shift+n=navigate_search:previous"
            "scrollback/super+c=copy_to_clipboard"
            "scrollback/escape=deactivate_key_table"
            "scrollback/q=deactivate_key_table"
            "scrollback/i=deactivate_key_table"
            "scrollback/catch_all=ignore"
            "super+escape=activate_key_table:scrollback"

            # Disable default keybindings
            "super+shift+d=ignore"
            "super+arrow_up=ignore"
            "super+arrow_down=ignore"
            "super+alt+shift+w=ignore"
            "super+alt+shift+j=ignore"
            "super+shift+p=unbind"
            "super+[=unbind"
            "super+]=unbind"
          ];
        };
      };

      xdg.configFile."ghostty/themes".source = poisonbloom.path;

      home.checks = [
        (pkgs.runCommand "check-ghostty-config"
          {
            nativeBuildInputs = [
              config.programs.ghostty.package
              pkgs.writableTmpDirAsHomeHook
            ];
          }
          ''
            mkdir --parents "$HOME/.config/ghostty"
            ln --symbolic ${config.xdg.configFile."ghostty/themes".source} "$HOME/.config/ghostty/themes"
            ghostty +validate-config --config-file=${config.xdg.configFile."ghostty/config".source}
            touch -- "$out"
          ''
        )
      ];
    };
}
