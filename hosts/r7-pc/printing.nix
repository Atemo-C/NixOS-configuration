# `hplip` printing/scanning driver for HP printers.
{ config, lib, pkgs, ... }: { services.printing.drivers = lib.optional config.services.printing.enable "hplip"; }