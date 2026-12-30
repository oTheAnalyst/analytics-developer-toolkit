{
  inputs ? (import ../.tack),
  pkgs ? (import ../modules/pkgs.nix { inherit inputs; }),
}:
pkgs.mkShell {
    packages = with pkgs; [
      (writeShellScriptBin "y" ''exec yazi "$@" '')
      yazi
      tree
      duckdb
      zellij
      bat
      lsd
    ];
}
