{...}: {
  home.file."Workspaces/python/.envrc".text = ''
    eval "$(devenv direnvrc)"
    use devenv
  '';

  home.file."Workspaces/python/devenv.yaml".text = "";

  home.file."Workspaces/python/devenv.nix".text = ''
         {pkgs, ...}: {
             	languages.python = {
           	enable = true;
           	uv.enable = true;
           };


           packages = with pkgs; [
           	ruff
           	basedpyright
           ];


    }
  '';
}
