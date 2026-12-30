{ inputs, ... }:
{
  flake.modules.nixos.stylix =
    { pkgs, ... }:
    let
      # Use the prebuilt cursors so updating nixpkgs doesn't pull in Inkscape.
      numixCursor = pkgs.stdenvNoCC.mkDerivation (finalAttrs: {
        pname = "numix-cursor-theme";
        version = "1.2";
        src = pkgs.fetchurl {
          url = "https://github.com/numixproject/numix-cursor-theme/releases/download/v${finalAttrs.version}/numix-cursor-${finalAttrs.version}.tar";
          hash = "sha256-DFY59ICX8pq+d06AcA3d8b7yp8WcqKx5l67v+7/Ml4Q=";
        };
        sourceRoot = ".";
        installPhase = ''
          mkdir -p "$out/share/icons"
          cp -a Numix-Cursor Numix-Cursor-Light "$out/share/icons/"
        '';
      });
    in
    {
      imports = [ inputs.stylix.nixosModules.stylix ];

      environment.systemPackages = with pkgs; [
        papirus-icon-theme
        adw-gtk3
        numixCursor
      ];

      fonts.packages = with pkgs; [
        nerd-fonts.fira-code
        nerd-fonts.jetbrains-mono
      ];

      stylix.targets.kmscon.enable = false;
      stylix = {
        enable = true;
        base16Scheme =
          let
            theme = "kanagawa";
          in
          "${pkgs.base16-schemes}/share/themes/${theme}.yaml";

        polarity = "dark";

        fonts = rec {
          sansSerif = {
            package = pkgs.dejavu_fonts;
            name = "DejaVu Sans";
          };

          serif = sansSerif;

          monospace = {
            package = pkgs.fira-code;
            name = "Fira Code";
          };

          emoji = {
            package = pkgs.noto-fonts-color-emoji;
            name = "Noto Color Emoji";
          };

          sizes = {
            applications = 10;
            desktop = 10;
            popups = 10;
            terminal = 10;
          };
        };

        cursor = {
          name = "Numix-Cursor";
          package = numixCursor;
          size = 35;
        };
      };
    };
}
