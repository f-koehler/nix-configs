{
  lib,
  pkgs,
  hasAnyTagOf,
  ...
}:
let
  # Reuse the existing `gh` login instead of storing a separate PAT: the token
  # is fetched at startup, so it never lands in the Nix store or in any config.
  github-mcp-server-gh = pkgs.writeShellApplication {
    name = "github-mcp-server-gh";
    runtimeInputs = [
      pkgs.gh
      pkgs.github-mcp-server
    ];
    text = ''
      GITHUB_PERSONAL_ACCESS_TOKEN="$(gh auth token)"
      export GITHUB_PERSONAL_ACCESS_TOKEN
      exec github-mcp-server stdio "$@"
    '';
  };
in
{
  config =
    lib.mkIf
      (hasAnyTagOf [
        "desktop"
        "laptop"
      ])
      {
        home.packages = [
          pkgs.qwen-code
        ];
        programs = {
          mcp = {
            enable = true;
            servers.github.command = lib.getExe github-mcp-server-gh;
          };
          codex = {
            enable = true;
            enableMcpIntegration = true;
          };
          claude-code = {
            enable = true;
            enableMcpIntegration = true;
          };
          github-copilot-cli = {
            enable = true;
          };
        };
      };
}
