{ den, rhedgeco, ... }: {
  den.hosts.x86_64-linux = {
    jetpack = {
      persist = "/persist";
      includes = [
        den.aspects.grub
        (den.aspects.windows-boot "Windows Gaming" "09F9-0507")
        (den.aspects.autologin "ryan" "niri-session")
        den.aspects.bluetooth
        den.aspects.pipewire
        den.aspects.steam
        den.aspects.network
        den.aspects.docker
        den.aspects.embedded
        den.aspects.dolphin
      ];

      users.ryan = {
        primary = true;
        persist = true;
        password = "ryan";
        includes = [
          den.aspects.local-bin
          den.aspects.keyring
          rhedgeco.glade
          den.aspects.network
          den.aspects.fishy
          den.aspects.docker
          den.aspects.embedded
          den.aspects.rust
          den.aspects.spotify
          den.aspects.discord
          den.aspects.dolphin
          den.aspects.bambu
          den.aspects.yoink
          den.aspects.bittr
          den.aspects.zed
          den.aspects.longshot
          den.aspects.slack
        ];
      };
    };
  };
}
