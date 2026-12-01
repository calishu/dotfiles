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

    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
    boot.kernelPackages = pkgs.linuxPackages_latest;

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

    users.users = {
        calishu = {
            initialPassword = "password";
            isNormalUser = true;
            openssh.authorizedKeys.keys = []; # important for later
            extraGroups = [ "wheel" ];
        };
    };

    networking.hostName = "nixOS";

    time.timeZone = "Europe/Berlin";

    i18n.defaultLocale = "de_DE.UTF-8";

    console.keyMap = "de";

    system.stateVersion = "26.05";
}