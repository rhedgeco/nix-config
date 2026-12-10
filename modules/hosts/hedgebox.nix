{ den, rhedgeco, ... }: {
  den.hosts.x86_64-linux = {
    hedgebox = {
      persist = "/persist";
      includes = [
        den.aspects.grub
        (den.aspects.autologin "ryan" "niri-session")
        den.aspects.bluetooth
        den.aspects.pipewire
        den.aspects.network
        den.aspects.docker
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
          den.aspects.rust
          den.aspects.spotify
          den.aspects.yoink
          den.aspects.zed
          den.aspects.minicom
          den.aspects.slack
        ];
      };
    };
  };
}
