{ inputs, ... }:
{
  perSystem =
    { config, ... }:
    {
      checks.markdown-format = (config.formatter.check inputs.self).overrideAttrs (previousAttrs: {
        name = "check-markdown-format";
        env = previousAttrs.env // {
          TREEFMT_FORMATTERS = "markdown";
        };
      });
    };
}
