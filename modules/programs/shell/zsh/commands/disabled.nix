{
  flake.modules.homeManager.zsh = {
    programs.zsh.shellAliases.clear = ''echo "Use \`^L\`." >&2; false'';
  };
}
