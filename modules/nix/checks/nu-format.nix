{ inputs, ... }:
{
  perSystem =
    { config, ... }:
    {
      checks.nu-format = (config.formatter.check inputs.self).overrideAttrs (previousAttrs: {
        name = "check-nu-format";
        env = previousAttrs.env // {
          TREEFMT_FORMATTERS = "nu";
        };
      });
    };
}
