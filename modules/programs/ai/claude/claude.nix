{ inputs, ... }:
{
  flake.modules.darwin.claude =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      # Claude replaces its own bundle when it updates, so the copy belongs to the login user
      # and is only placed when it is missing.
      system.activationScripts.applications.text = lib.mkAfter ''
        if [[ ! -e "/Applications/Claude.app" ]]; then
          echo "seeding /Applications/Claude.app..." >&2
          ${lib.getExe pkgs.rsync} --archive --chmod=u+w --chown=${config.system.primaryUser}:admin \
            ${pkgs.local.claude}/Applications/Claude.app/ "/Applications/Claude.app"
        fi
      '';

      home-manager.sharedModules = [ inputs.self.modules.homeManager.claude ];
    };

  flake.modules.homeManager.claude =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      settings = {
        mcpServers = lib.mapAttrs (
          _: server: lib.hm.mcp.transformMcpServer { inherit server; }
        ) config.programs.mcp.servers;
      };
    in
    {
      manualSetup.claude = [ "Sign in to Claude." ];

      home.activation.claudeDesktopConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] (
        lib.hm.generators.mkImpureConfigMerger {
          inherit pkgs;
          format = "json";
          empty = "{}";
          jqOperation = "$dynamic | .mcpServers = $static.mcpServers";
          path = "${config.home.homeDirectory}/Library/Application Support/Claude/claude_desktop_config.json";
          staticSettings = (pkgs.formats.json { }).generate "claude-desktop-config.json" settings;
        }
      );
    };
}
