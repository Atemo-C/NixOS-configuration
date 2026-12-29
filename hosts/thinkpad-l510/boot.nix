# This module is imported in `/etc/nixos/hosts/thinkpad-l510/components.nix`.

# Define the boot device for the Limine bootloader on BIOS-only systems.
{ ... }: { boot.loader.limine.biosDevice = "/dev/disk/by-id/ata-WDC_WD1600BEVS-08VAT2_WD-WXP1A30R8683"; }