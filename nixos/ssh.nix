_: {
  services = {
    openssh = {
      enable = true;
      openFirewall = true;
      settings = {
        KexAlgorithms = [
          "mlkem768x25519-sha256"
          "sntrup761x25519-sha512"
          "sntrup761x25519-sha512@openssh.com"
        ];
        HostKeyAlgorithms = "ssh-mldsa44-ed25519";
        PubkeyAcceptedAlgorithms = "ssh-mldsa44-ed25519";
        AuthenticationMethods = "publickey";
        PubkeyAuthentication = true;
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        Ciphers = [
          "aes256-gcm@openssh.com"
          "chacha20-poly1305@openssh.com"
          "aes256-ctr"
        ];

        Macs = [
          "hmac-sha2-512-etm@openssh.com"
          "hmac-sha2-256-etm@openssh.com"
        ];
      };
      hostKeys = [
        {
          path = "/etc/ssh/ssh_host_mldsa44_ed25519_key";
          type = "mldsa44-ed25519";
        }
        # Used by sops-nix to derive decryption key. Not used for authentication.
        {
          path = "/etc/ssh/ssh_host_ed25519_key";
          type = "ed25519";
        }
      ];
    };
  };
}
