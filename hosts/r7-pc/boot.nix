# This module is imported in `/etc/nixos/hosts/r7-pc/components.nix`.

# Define the boot device for the Limine bootloader when booting in BIOS mode.
{ ... }: { boot.loader.limine.biosDevice = "/dev/disk/by-id/nvme-CT2000P510SSD5_2522E9C132DC"; }