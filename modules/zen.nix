{ inputs, ... }:
{
  home-manager = {
    backupFileExtension = "backup";
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs; };

    users.nya = {
      imports = [ inputs.zen-browser.homeModules.beta ];

      home.stateVersion = "26.11";

      programs.zen-browser = {
        enable = true;
        profiles.Mikuri = {
          path = "mikuri";
          isDefault = true;
          sine.enable = true;
          sine.mods = [
            "new-icons"
            "42b8c4ac-76d5-4521-9917-2e478931ee53"
            "c9ee0d97-d2d6-40fd-8f85-549fe000b868"
            "context-menu-icons"
            "unloaded-tabs"
            "Nebula"
            "Arc-2.0"
          ];
        };
      };
    };
  };
}
