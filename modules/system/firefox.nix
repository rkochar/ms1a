{ config, pkgs, ... }:

{
# TODO: usevia.app works on Chromium but not firefox.
  programs.firefox = {
    enable = true;
  
    policies = {
      ExtensionSettings = {
        "addon@darkreader.org" = {
          installation_mode = "normal_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/darkreader/latest.xpi";
        };
      };
    };
  };
}
