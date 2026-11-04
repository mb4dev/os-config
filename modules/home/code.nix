{pkgs, ...}: {
  home.packages = [
    (pkgs.texlive.combined.scheme-medium)
  ];
  programs.vscode = {
    enable = true;

    profiles.default = {
      userSettings = {
        "chat.titleBar.signIn.enabled" = false;
        "chat.titleBar.openInAgentsWindow.enabled" = false;
        "workbench.browser.showInTitleBar" = false;
        "workbench.activityBar.location" = "top";
        "workbench.statusBar.visible" = false;
        "window.menuBarVisibility" = "compact";
        "workbench.colorTheme" = "Ayu Dark";
        "window.commandCenter" = false;
        "workbench.editor.showTabs" = "single";

        "latex-workshop.latex.autoBuild.run" = "onSave";
        "latex-workshop.view.pdf.viewer" = "tab";
        "latex-workshop.latex.autoClean.run" = "onBuilt";
        "editor.fontSize" = 16;
        "editor.wordWrap" = "on";
      };

      extensions = with pkgs.vscode-extensions; [
        teabyii.ayu
        james-yu.latex-workshop
      ];
    };
  };
}
