{
  flake.modules.homeManager.zed =
    { lib, pkgs, ... }:
    let
      oxfmt.formatter.external = {
        command = lib.getExe pkgs.oxfmt;
        arguments = [
          "--stdin-filepath"
          "{buffer_path}"
        ];
      };
    in
    {
      programs.zed-editor.userSettings.languages = {
        CSS = oxfmt;
        HTML = oxfmt;
        JSON = oxfmt;
        JSONC = oxfmt;
        JavaScript = oxfmt;
        Lua.formatter.external = {
          command = lib.getExe pkgs.stylua;
          arguments = [
            "--search-parent-directories"
            "--respect-ignores"
            "--stdin-filepath"
            "{buffer_path}"
            "-"
          ];
        };
        Markdown = oxfmt;
        Nix.formatter.external = {
          command = lib.getExe pkgs.nixfmt;
          arguments = [
            "--filename={buffer_path}"
            "-"
          ];
        };
        Nu.formatter.external = {
          command = lib.getExe pkgs.nufmt;
          arguments = [ "--stdin" ];
        };
        "Shell Script".formatter.external = {
          command = lib.getExe pkgs.shfmt;
          arguments = [
            "-filename"
            "{buffer_path}"
          ];
        };
        TSX = oxfmt;
        Typst.formatter.external.command = lib.getExe pkgs.typstyle;
        TypeScript = oxfmt;
        YAML = oxfmt;
      };
    };
}
