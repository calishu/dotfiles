{
    input,
    lib,
    config,
    pkgs,
    ...
}: {
    imports = [
        ./hardware-configuration.nix
    ];
    security.sudo.enable = true;
    
    nixpkgs = {
        overlays = [];
        config = {
            allowUnfree = true;
        };
    };

    nix = {
        settings = {
            experimental-features = "nix-command flakes";
        };
    };

    networking.hostName = "nixOS";

    users.users = {
        calishu = {
            initialPassword = "password";
            isNormalUser = true;
            openssh.authorizedKeys.keys = []; # important for later
            extraGroups = [ "wheel" ];
        };
    };

    system.stateVersion = "26.05";
}