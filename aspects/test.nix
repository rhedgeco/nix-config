{ ... }: {
  homeManager = { pkgs, ... }: {
    home.packages = [ pkgs.hello ];
  };
}
