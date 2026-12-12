{ inputs, ... }:
{
  perSystem =
    { config, ... }:
    {
      checks.lua-format = (config.formatter.check inputs.self).overrideAttrs (previousAttrs: {
        name = "check-lua-format";
        env = previousAttrs.env // {
          TREEFMT_FORMATTERS = "lua";
        };
      });
    };
}
