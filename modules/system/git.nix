{pkgs, ...}: {
  programs.git = {
    enable = true;

    config = {
      user.name = "mb4dev";
      user.email = "bagmatdev@gmail.com";
      url."git@github.com:".insteadOf = [
        "gh:"
        "https://github.com/"
      ];
    };
  };

  # programs.ssh.startAgent = true;
  programs.ssh.extraConfig = ''
    AddKeysToAgent yes
  '';
}
