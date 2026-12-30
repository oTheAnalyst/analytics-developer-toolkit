{
  inputs ? (import ../.tack),
  pkgs ? (import ../modules/pkgs.nix { inherit inputs; }),
  starship ? import ../packages/starship.nix { inherit inputs pkgs; },
  fish ? import ../packages/fish.nix { inherit inputs pkgs starship; },
}:

pkgs.mkShell {
  packages =
    with pkgs;
    [
      tack
      nixpkgs-fmt
      lazygit
      ncurses
      ripgrep
      zoxide
      lsd
      git
      gradle
      fzf
    ]
    ++ [
      starship
      fish
    ];

  shellHook =
    #bash
    ''
    '';
}
