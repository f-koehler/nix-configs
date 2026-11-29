{
  config,
  inputs,
  lib,
  user,
  ...
}:
{
  nix-homebrew = {
    enable = true;
    inherit user;
    taps = {
      "homebrew/homebrew-core" = inputs.homebrew-core;
      "homebrew/homebrew-cask" = inputs.homebrew-cask;
      "deskflow/homebrew-tap" = inputs.homebrew-deskflow;
    };
    mutableTaps = false;
    trust = {
      formulae = [ ];
      casks = [ "deskflow/tap/deskflow" ];
      commands = [ ];
      taps = [ ];
    };
  };
  homebrew.taps = [
    "homebrew/core"
    "homebrew/cask"
    "deskflow/tap"
  ];

  system.activationScripts.userDefaults.text =
    let
      primaryUser = lib.escapeShellArg config.system.primaryUser;
    in
    lib.mkAfter ''
      # Free Command-Space for AeroSpace while preserving other macOS shortcuts.
      /bin/launchctl asuser "$(/usr/bin/id -u ${primaryUser})" /usr/bin/sudo -u ${primaryUser} -- \
        /usr/bin/defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 64 \
        '<dict><key>enabled</key><false/><key>value</key><dict><key>type</key><string>standard</string><key>parameters</key><array><integer>65535</integer><integer>49</integer><integer>1048576</integer></array></dict></dict>'
    '';
}
