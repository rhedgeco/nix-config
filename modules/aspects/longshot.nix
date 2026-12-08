{
  den.aspects.longshot.homeManager =
    { pkgs, ... }:
    let
      pname = "longshot";
      version = "2.0.0";

      src = pkgs.fetchurl {
        url = "https://git-cdn.magicbean.dev/MagicBeanDev/LongshotLauncher/releases/download/v${version}/LongshotLauncher-v${version}-linux-x64.AppImage";
        hash = "sha256-UfkNqqV3TO3xodTsKa5Qd7SkJrd1W8JMYYbudxgJbog=";
      };

      appimageContents = pkgs.appimageTools.extract {
        inherit pname version src;
      };

      longshot = pkgs.appimageTools.wrapType2 {
        inherit pname version src;

        extraInstallCommands = ''
          install -m 444 -D ${appimageContents}/longshot-launcher.desktop $out/share/applications/longshot-launcher.desktop
          install -m 444 -D ${appimageContents}/longshot-launcher.png $out/share/icons/hicolor/256x256/apps/longshot-launcher.png

          # Point Exec to our wrapped Nix store binary
          substituteInPlace $out/share/applications/longshot-launcher.desktop \
            --replace-fail 'Exec=LongshotLauncher' 'Exec=${pname}'
        '';

        meta = {
          description = "A supported console game running natively on Windows & Linux, without emulation.";
          homepage = "https://longshot.magicbean.dev/";
          downloadPage = "https://git.magicbean.dev/MagicBeanDev/Longshot/releases";
          platforms = [ "x86_64-linux" ];
          mainProgram = pname;
        };
      };
    in
    {
      home.packages = [ longshot ];
      persist.dirs = [
        ".local/share/longshot"
        ".cache/longshot"
      ];
    };
}
