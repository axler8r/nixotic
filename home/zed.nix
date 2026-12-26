{
  config,
  lib,
  pkgs,
  ...
}:

{
  programs.zed-editor = {
    enable = true;
    package = pkgs.zed-editor-fhs;

    # Zed rewrites files on save by default (docs/doctrine.md). Only that is
    # declared here: Home Manager merges it into the live settings.json on
    # switch, and every other setting stays editable in Zed.
    userSettings = {
      format_on_save = "off";
      remove_trailing_whitespace_on_save = false;
      ensure_final_newline_on_save = false;

      # Zed turns formatting on for these languages, which beats the value above.
      languages =
        lib.genAttrs
          [
            "Astro"
            "Dart"
            "EEx"
            "Elixir"
            "Elm"
            "Go"
            "GraphQL"
            "HEEx"
            "Kotlin"
            "Rust"
            "Starlark"
            "Zig"
          ]
          (_: {
            format_on_save = "off";
          });
    };
  };
}
