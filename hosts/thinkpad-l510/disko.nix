# This module is imported in `/etc/nixos/hosts/thinkpad-l510/components.nix`.
{ disko.devices.disk.main = {
	# Device to format and partition.
	# When possible, prefer a stable identifier instead of something like `/dev/sda`.
	device = "/dev/disk/by-id/ata-WDC_WD1600BEVS-08VAT2_WD-WXP1A30R8683";

	# Swap size.
	content.partitions.swap.size = "8G";
}; }