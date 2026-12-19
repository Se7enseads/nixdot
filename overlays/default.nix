{inputs, ...}: {
  additions = final: _prev: import ../my-packages final.my-pkgs;

  modifications = _final: _prev: {};

  stable-packages = final: prev: {
    stable = import inputs.nixpkgs-stable {
      inherit (final.stdenv.hostPlatform) system;
    };
  };
}
