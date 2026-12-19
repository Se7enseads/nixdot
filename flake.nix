{
  outputs = _: let
    tackInputs = import ./.tack;
    inputs =
      tackInputs
      // {
        self =
          (inputs.flake-parts.lib.mkFlake {inherit inputs;} {
            imports = [
              (inputs.import-tree ./modules)
              ./parts.nix
              (inputs.import-tree ./hosts)
              (inputs.import-tree ./users)
            ];
            flake.overlays = import ./overlays {inherit inputs;};
          })
          // {
            inherit inputs;
          };
      };
  in
    inputs.self;
}
