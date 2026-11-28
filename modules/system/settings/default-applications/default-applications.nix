let
  darwinCategoryHandlers = {
    audioPlayer.contentTypes = [
      "com.apple.m4a-audio"
      "com.microsoft.waveform-audio"
      "org.xiph.flac"
      "org.xiph.ogg-audio"
      "public.aac-audio"
      "public.aiff-audio"
      "public.mp3"
    ];

    email = {
      contentTypes = [
        "com.apple.default-app.mail-client"
      ];
      urlSchemes = [
        "mailto"
      ];
    };

    imageViewer.contentTypes = [
      "com.adobe.raw-image"
      "com.compuserve.gif"
      "com.microsoft.bmp"
      "org.webmproject.webp"
      "public.avif"
      "public.heic"
      "public.heif"
      "public.jpeg"
      "public.png"
      "public.tiff"
    ];

    pdfViewer.contentTypes = [
      "com.adobe.pdf"
    ];

    presentation.contentTypes = [
      "com.apple.iwork.keynote.sffkey"
      "com.microsoft.powerpoint.ppt"
      "org.openxmlformats.presentationml.presentation"
    ];

    spreadsheet.contentTypes = [
      "com.apple.iwork.numbers.sffnumbers"
      "com.microsoft.excel.xls"
      "org.openxmlformats.spreadsheetml.sheet"
    ];

    textEditor = {
      contentTypes = [
        "com.apple.log"
        "com.fishshell.script"
        "com.microsoft.ini"
        "com.microsoft.typescript"
        "com.netscape.javascript-source"
        "dev.svelte"
        "net.daringfireball.markdown"
        "org.iso.sql"
        "org.lua"
        "public.bash-script"
        "public.c-header"
        "public.c-plus-plus-source"
        "public.c-source"
        "public.comma-separated-values-text"
        "public.css"
        "public.html"
        "public.json"
        "public.mpeg-2-transport-stream"
        "public.patch-file"
        "public.plain-text"
        "public.protobuf-source"
        "public.python-script"
        "public.ruby-script"
        "public.shell-script"
        "public.svg-image"
        "public.swift-source"
        "public.toml"
        "public.xml"
        "public.yaml"
        "public.zsh-script"
      ];
      extensions = [
        "cjs"
        "conf"
        "env"
        "go"
        "graphql"
        "hcl"
        "jsx"
        "kdl"
        "less"
        "lock"
        "nix"
        "rs"
        "sass"
        "scss"
        "tf"
        "vue"
        "zig"
      ];
    };

    videoPlayer.contentTypes = [
      "com.adobe.flash.video"
      "com.apple.m4v-video"
      "com.apple.quicktime-movie"
      "com.microsoft.windows-media-wmv"
      "io.iina.mkv"
      "org.webmproject.webm"
      "org.xiph.ogv"
      "public.3gpp"
      "public.avchd-mpeg-2-transport-stream"
      "public.avi"
      "public.mpeg"
      "public.mpeg-4"
    ];

    webBrowser = {
      contentTypes = [
        "com.apple.default-app.web-browser"
      ];
      urlSchemes = [
        "http"
        "https"
      ];
    };

    wordProcessor.contentTypes = [
      "com.apple.iwork.pages.sffpages"
      "com.microsoft.word.doc"
      "org.openxmlformats.wordprocessingml.document"
      "public.rtf"
    ];
  };
in
{
  flake.modules.darwin.default-applications =
    { config, lib, ... }:
    let
      mkLaunchServicesHandlers =
        {
          bundleIdentifier,
          contentTypes ? [ ],
          extensions ? [ ],
          urlSchemes ? [ ],
        }:
        map (handler: handler // { LSHandlerRoleAll = lib.toLower bundleIdentifier; }) (
          map (contentType: { LSHandlerContentType = contentType; }) contentTypes
          ++ map (extension: {
            LSHandlerContentTag = extension;
            LSHandlerContentTagClass = "public.filename-extension";
          }) extensions
          ++ map (urlScheme: { LSHandlerURLScheme = urlScheme; }) urlSchemes
        );
    in
    {
      options.defaultApplications = lib.mapAttrs (
        category: _:
        lib.mkOption {
          type = lib.types.nullOr lib.types.str;
          default = null;
          description = "Bundle identifier of the default ${category}.";
        }
      ) darwinCategoryHandlers;

      config.system.defaults.CustomUserPreferences."com.apple.LaunchServices/com.apple.launchservices.secure".LSHandlers =
        lib.concatLists (
          lib.mapAttrsToList (
            category: bundleIdentifier:
            mkLaunchServicesHandlers (darwinCategoryHandlers.${category} // { inherit bundleIdentifier; })
          ) (lib.filterAttrs (_: bundleIdentifier: bundleIdentifier != null) config.defaultApplications)
        );
    };
}
