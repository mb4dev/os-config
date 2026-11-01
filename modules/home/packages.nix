{pkgs, ...}: {
  home.packages = with pkgs; [
    flatpak
    eza
    bat
    fd
    ripgrep
    lazygit
    ruff
    alejandra

    direnv
    devenv
  ];
}
