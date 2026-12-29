# This module is imported in `/etc/nixos/global-modules.nix`.
# Simple scanning utility.
{ pkgs, ... }: { environment.systemPackages = with pkgs; [ simple-scan ]; }