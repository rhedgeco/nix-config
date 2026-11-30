{
  den.aspects.longshot.homeManager =
    { pkgs, ... }:
    let
      pname = "longshot";
      version = "1.3.1";

      src = pkgs.fetchurl {
        url = "https://git-cdn.magicbean.dev/MagicBeanDev/LongshotLauncher/releases/download/v${version}/LongshotLauncher-v${version}-x86_64.AppImage";
        hash = "sha256-pLXWNu9FUHjknBZ8iX7gcQ4Q3XrIC5QlLio3bDkh9UE=";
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

        # self-contained .NET app; needs ICU for globalization support
        extraPkgs = pkgs: [ pkgs.icu ];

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
      persist.dirs = [ ".local/share/longshot" ];
    };
}
