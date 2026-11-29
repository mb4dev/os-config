{pkgs, ...}: {
  home.packages = with pkgs; [
    flatpak
    yazi
    eza
    bat
    fd
    ripgrep
    lazygit
    ruff
    alejandra

    direnv
    devenv
    distrobox
    kdePackages.kcalc
  ];
}
