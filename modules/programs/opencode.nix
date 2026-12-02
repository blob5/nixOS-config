{ pkgs, ... }:
{
  home.packages = with pkgs; [
    uv
    opencode
    # LSP servers (now at top-level; nodePackages removed)
    typescript-language-server
    vscode-langservers-extracted  # provides HTML, CSS, JSON, ESLint, etc.
  ];

  xdg.configFile."opencode/opencode.json".text = builtins.toJSON {
    "$schema" = "https://opencode.ai/config.json";

    # V2 nests servers under mcp.servers; names placed directly under mcp
    # are a deprecated V1 shape.
    mcp.servers = {
      nixos = {
        type = "local";
        command = [ "uvx" "mcp-nixos" ];
      };
      "you-com" = {
        type = "remote";
        url = "https://api.you.com/mcp?profile=free";
      };
    };

    # V2 permission rules; the old `permission = { webfetch = "allow"; }`
    # map shape is deprecated.
    permissions = [
      {
        action = "webfetch";
        resource = "*";
        effect = "allow";
      }
      {
        action = "websearch";
        resource = "*";
        effect = "allow";
      }
    ];

    # LSP configuration – each server must include 'extensions'
    lsp = {
      typescript = {
        command = [ "typescript-language-server" "--stdio" ];
        extensions = [ ".ts" ".tsx" ];
      };
      javascript = {
        command = [ "typescript-language-server" "--stdio" ];
        extensions = [ ".js" ".jsx" ];
      };
      html = {
        command = [ "vscode-html-language-server" "--stdio" ];
        extensions = [ ".html" ".htm" ];
      };
      css = {
        command = [ "vscode-css-language-server" "--stdio" ];
        extensions = [ ".css" ];
      };
      json = {
        command = [ "vscode-json-language-server" "--stdio" ];
        extensions = [ ".json" ".jsonc" ];
      };
      nix = {
        command = [ "nixd" ];
        extensions = [ ".nix" ];
      };
    };
  };
}
