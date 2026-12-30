{
  inputs ? (import ../.tack),
  pkgs ? (import ../modules/pkgs.nix { inherit inputs; }),
  basic ? import ../devShells/basic.nix { inherit inputs pkgs; },
  extra-utilz ? import ../devShells/extra-utilz.nix { inherit inputs pkgs; },
}:

pkgs.mkShell {
  inputsFrom = [
    basic
    extra-utilz
  ];
}
