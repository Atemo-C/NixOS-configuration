# This module is imported in `/etc/nixos/hosts/hp-250-g6/components.nix`.
{ disko.devices.disk.main = {
	# Device to format and partition.
	# When possible, prefer a stable identifier instead of something like `/dev/sda`.
	device = "/dev/disk/by-id/ata-TOSHIBA_MQ04ABF100_Y867P710T";

	# Swap size.
	content.partitions.swap.size = "8G";
}; }