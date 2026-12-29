# This module is imported in `/etc/nixos/hosts/hp-250-g6/components.nix`.

# Define the boot device for the Limine bootloader when booting in BIOS mode.
{ ... }: { boot.loader.limine.biosDevice = "/dev/disk/by-id/ata-TOSHIBA_MQ04ABF100_Y867P710T"; }