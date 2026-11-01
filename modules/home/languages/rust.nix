{...}: {
  home.file."Workspaces/rust/.envrc".text = ''
    eval "$(devenv direnvrc)"
    use devenv
  '';

  home.file."Workspaces/rust/devenv.yaml".text = "";

  home.file."Workspaces/rust/devenv.nix".text = ''
          {pkgs, ...}: {
             languages.rust = {
            	enable = true;
            };


            packages = with pkgs; [
            	rust-analyzer
    cargo-watch
    clippy
            ];


     }
  '';
}
