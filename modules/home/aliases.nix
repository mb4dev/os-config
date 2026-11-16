{...}: {
  programs.fish.shellAliases = {
    ls = "eza -l --color=always --group-directories-first --icons=always";
    ll = "eza -al --color=always --group-directories-first --icons=always";
    lt = "eza -aT --color=always --group-directories-first --icons=always";

    cat = "bat";
    batp = "bat --paging=always";
    batn = "bat --style=numbers";

    rebuild = "sudo nixos-rebuild switch --flake ~/os-config#desktop";
    rebuild-test = "sudo nixos-rebuild test --flake ~/os-config#desktop";
    rebuild-build = "nixos-rebuild build --flake ~/os-config#desktop";
    gc = "sudo nix-collect-garbage -d";
  };
  programs.fish.functions.update = {
    description = "Aggiorna e ricostruisci il sistema";
    body = ''
      pushd ~/os-config
      and sudo nix flake update nixpkgs
      and sudo nixos-rebuild switch --flake .#desktop
      popd
    '';
  };
}
