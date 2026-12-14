{ inputs, ... }:
{
  perSystem =
    { config, ... }:
    {
      checks.yaml-format = (config.formatter.check inputs.self).overrideAttrs (previousAttrs: {
        name = "check-yaml-format";
        env = previousAttrs.env // {
          TREEFMT_FORMATTERS = "yaml";
        };
      });
    };
}
