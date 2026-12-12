let
  Joshua-PC = builtins.readFile public_keys/Joshua-PC.pub;
  # JBaker-Area51 = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBPKtl1XO7cA6xD1Mo7MhQWnryhKI2lYAAfm1OhY4W9I";
  JBaker-System76 = builtins.readFile public_keys/JBaker-System76.pub;
  joshuabaker-me = builtins.readFile public_keys/joshuabaker-me.pub;

  publicKeys = [
    Joshua-PC
    # JBaker-Area51
    JBaker-System76
    joshuabaker-me
  ];

  secretFiles = [
    "ddns-updater-config-JBaker-Area51.age"
    "ddns-updater-config-Joshua-PC.age"
    "ddns-updater-config-JBaker-System76.age"
    "nix-serve.key.age"
    "nmconnections/FortressOfSolitude.nmconnection.age"
    "nmconnections/Enseo_Auth.nmconnection.age"
    "nmconnections/Enseo-Guest.nmconnection.age"
    "nmconnections/Enseo_Management.nmconnection.age"
    "nmconnections/enseo-vpn.nmconnection.age"
    "nmconnections/Hotel_Guest.nmconnection.age"
    "nmconnections/Joshua.nmconnection.age"
    "qbittorrent-env.age"
    "restic-password"
  ];

  toSetting = secretFile: {
    name = secretFile;
    value = { inherit publicKeys; };
  };
in
builtins.listToAttrs (map toSetting secretFiles)
