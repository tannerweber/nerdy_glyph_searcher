{
  pkgs ? import <nixpkgs> { },
}:
pkgs.mkShell {
  packages = with pkgs; [
    cargo
    rustc

    rustfmt
    clippy
    rust-analyzer

    fzf
    fontconfig
    pkg-config

    ghostty
    wezterm
  ];

  LD_LIBRARY_PATH =
    with pkgs;
    lib.makeLibraryPath [
      fontconfig
    ];
}
