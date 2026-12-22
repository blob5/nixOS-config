{ pkgs, ... }:
{
  home.packages = with pkgs; [
    uv
    opencode
    nodejs_22

    typescript-language-server
    vscode-langservers-extracted
  ];

  xdg.configFile."opencode/opencode.json".text = builtins.toJSON {
    "$schema" = "https://opencode.ai/config.json";

    mcp.servers = {
      nixos = {
        type = "local";
        command = [
          "uvx"
          "mcp-nixos"
        ];
      };

      "you-com" = {
        type = "remote";
        url = "https://api.you.com/mcp?profile=free";
      };

      # Browser automation
      playwright = {
        type = "local";
        command = [
          "npx"
          "-y"
          "@playwright/mcp@latest"
          "--browser"
          "chromium"
          "--caps=testing,storage,devtools"
        ];
        codemode = false;
      };

      # Current library documentation
      context7 = {
        type = "remote";
        url = "https://mcp.context7.com/mcp/oauth";
      };

      # Cisco Packet Tracer live interaction
      "packet-tracer" = {
        type = "local";
        command = [
          "uvx"
          "packet-tracer-mcp"
          "--stdio"
        ];
        enabled = true;
      };
    };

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

    lsp = {
      typescript = {
        command = [
          "typescript-language-server"
          "--stdio"
        ];
        extensions = [
          ".ts"
          ".tsx"
        ];
      };
      javascript = {
        command = [
          "typescript-language-server"
          "--stdio"
        ];
        extensions = [
          ".js"
          ".jsx"
        ];
      };
      html = {
        command = [
          "vscode-html-language-server"
          "--stdio"
        ];
        extensions = [
          ".html"
          ".htm"
        ];
      };
      css = {
        command = [
          "vscode-css-language-server"
          "--stdio"
        ];
        extensions = [ ".css" ];
      };
      json = {
        command = [
          "vscode-json-language-server"
          "--stdio"
        ];
        extensions = [
          ".json"
          ".jsonc"
        ];
      };
      nix = {
        command = [ "nixd" ];
        extensions = [ ".nix" ];
      };
      eslint = {
        command = [
          "vscode-eslint-language-server"
          "--stdio"
        ];
        extensions = [
          ".js"
          ".jsx"
          ".ts"
          ".tsx"
        ];
      };
    };
  };
}
