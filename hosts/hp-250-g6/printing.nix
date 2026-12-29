# This module is imported in `/etc/nixos/hosts/hp-250-g6/components.nix`.

# `hplip` printing/scanning driver for HP printers.
{ config, lib, pkgs, ... }: { services.printing.drivers = lib.optional config.services.printing.enable pkgs.hplip; }