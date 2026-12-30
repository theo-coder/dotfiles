{ inputs, ... }: {
  flake.modules.nixos.nix = {
    nixpkgs = {
      config = {
        allowUnfree = true;
        permittedInsecurePackages = [
          "electron-39.8.10"
          "beekeeper-studio-6.1.4"
        ];
      };
      overlays = [
        inputs.nur.overlays.default
      ];
    };

    nix = {
      settings = {
        experimental-features = [
          "nix-command"
          "flakes"
        ];
        extra-substituters = [
          "https://nix-cache.duxlabs.dev"
          "https://nix-community.cachix.org"
        ];
        extra-trusted-public-keys = [
          "dux-1:lrBykuzHKu9F6WsCbK83C9/uOrfqUY1kflRZtrUcMF0="
          "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        ];
        download-buffer-size = 600000000;
      };
      gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 30d";
      };
    };

    programs.nix-ld.enable = true;
  };
}
