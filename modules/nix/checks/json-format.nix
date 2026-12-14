{ inputs, ... }:
{
  perSystem =
    { config, ... }:
    {
      checks.json-format = (config.formatter.check inputs.self).overrideAttrs (previousAttrs: {
        name = "check-json-format";
        env = previousAttrs.env // {
          TREEFMT_FORMATTERS = "json";
        };
      });
    };
}
