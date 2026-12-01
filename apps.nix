{
  pkgs,
  ...
}: {
  environment.systemPackages = with pkgs; [
    firefox
    neovim
  ];
}