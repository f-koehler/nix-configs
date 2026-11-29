{
  config,
  lib,
  hasTag,
  pkgs,
  ...
}:
{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    includes = lib.optional (hasTag "speqtral") config.sops.secrets."ssh/internal_hosts".path;
    settings = {
      "*" = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
        AddKeysToAgent = "yes";
        IgnoreUnknown = "UseKeychain";
        UseKeychain = "yes";
      };
      "Host homeserver" = {
        User = "fkoehler";
        HostName = "homeserver.corgi-dojo.ts.net";
      };
    };
  };

  sops.secrets."ssh/internal_hosts" = lib.mkIf (hasTag "speqtral") {
    sopsFile = ./../secrets/speqtral.yaml;
  };
}
