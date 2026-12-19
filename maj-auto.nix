{ config, pkgs, ... }:

{
  # Mise à niveau automatique via Flake (nixos-unstable, rolling release)
  system.autoUpgrade = {
    enable = true;
    operation = "switch";
    dates = "12:00"; # Une heure précise plutôt que "boot"

    # Flake local + nom de la configuration définie dans flake.nix
    flake = "git+file:///etc/nixos#pc-nixos";

    flags = [
      "--update-input" "nixpkgs"
      "--update-input" "home-manager" # home-manager suit nixpkgs : on met les deux à jour
      "--commit-lock-file"            # Enregistre la mise à jour du flake.lock dans Git
      "-L"                            # Affiche les logs complets en cas de problème
    ];

    # Décommentez pour redémarrer automatiquement si le noyau change
    # (uniquement dans la fenêtre horaire ci-dessous)
    # allowReboot = true;
    # rebootWindow = { lower = "04:00"; upper = "05:00"; };
  };

  # Nettoyage automatique du store
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  # Limite l'utilisation des ressources pour éviter le OOM-Kill
  nix.settings = {
    max-jobs = 1;
    cores = 1;
    auto-optimise-store = true;
  };

  # Empêche systemd de tuer le service de mise à jour
  systemd.services.nixos-upgrade = {
    serviceConfig = {
      OOMScoreAdjust = -500;
    };
  };
}
