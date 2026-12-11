{ pkgs, inputs, ... }:

{
  # Delta is not in nixpkgs; Zed publishes the official Nix flake. Model
  # endpoints and keys are configured by hand in the app and stay out of the
  # repository.
  home.packages = [
    inputs.delta.packages.${pkgs.stdenv.hostPlatform.system}.delta
  ];
}
