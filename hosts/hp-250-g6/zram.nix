# This module is imported in `/etc/nixos/hosts/hp-250-g6/components.nix`.
{ ... }: { zramSwap = {
	# Compression algorithm ZRAM should use.
	algorithm = "zstd";
#	algorithm = "lz4";

	# Maximum total amount of memory that can be stored in the ZRAM swap device.
	memoryPercent = 100;
}; }