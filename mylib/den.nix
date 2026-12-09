{
  lib,
  mylib,
  inputs,
  ...
}:
{
  flakeWithArgs =
    specialArgs: root:
    let
      modulePath = root + "/modules";
      modules = inputs.import-tree modulePath;
    in
    (lib.evalModules {
      specialArgs = {
        inherit mylib;
      }
      // specialArgs;
      modules = [ modules ];
    }).config.flake
    // {
      lib = mylib;
    };

  flake = root: mylib.den.flakeWithArgs { inherit inputs; } root;
}
