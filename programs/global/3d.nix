# This module is imported in `/etc/nixos/global-modules.nix`.

# Fast and minimalist 3D viewer using VTK.
{ pkgs, ... }: { environment.systemPackages = with pkgs; [ f3d ]; }