{ inputs, ... }: {
  # create the rhedgeco namespace for exportable aspects
  imports = [ (inputs.den.namespace "rhedgeco" true) ];
}
