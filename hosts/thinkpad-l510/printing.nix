# This module is imported in `/etc/nixos/hosts/thinkpad-l510/components.nix`.

# `hplip` printing/scanning driver for HP printers.
{ config, lib, pkgs, ... }: { services.printing.drivers = lib.optional config.services.printing.enable pkgs.hplip; }