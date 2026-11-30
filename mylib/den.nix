{
  lib,
  mylib,
  inputs,
  ...
}:
{
  flake =
    root:
    let
      modulePath = root + "/modules";
      modules = inputs.import-tree modulePath;

      aspects = inputs.import-tree (
        it:
        it.map (
          path: args:
          let
            fileName = lib.baseNameOf path;
            aspectName = lib.removeSuffix ".nix" fileName;
          in
          {
            den.aspects.${aspectName} = import path args;
          }
        )
      ) (root + "/aspects");
    in
    (lib.evalModules {
      specialArgs = { inherit mylib inputs; };
      modules = [
        modules
        aspects
      ];
    }).config.flake;
}
