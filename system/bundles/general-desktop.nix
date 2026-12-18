{ pkgs, ... }:
{
  # myNixOS.sddm.enable = true;
  myNixOS.noctalia-greeter.enable = true;
  myNixOS.grub.enable = true;
  myNixOS.podman.enable = true;
  myNixOS.obs.enable = false;
  myNixOS.pipewire.enable = true;
  myNixOS.syncthing.enable = true;
  myNixOS.tailscale.enable = true;

  networking.extraHosts = ''
    192.168.1.1 meteor.arcadyan.com
  '';

  networking.firewall.enable = false;
  networking.networkmanager = {
    enable = true;
    plugins = with pkgs; [
      networkmanager-openvpn
    ];
  };
  nix.settings = {
    accept-flake-config = true;
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    trusted-users = [
      "root"
      "@wheel"
    ];
    trusted-substituters = [
      "https://hyprland.cachix.org"
    ];
    substituters = [
      "https://hyprland.cachix.org"
      "https://cache.nixos.org"
    ];
    trusted-public-keys = [
      "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
    ];
  };
  programs.nix-ld.enable = true;
  time.timeZone = "CET";
}
