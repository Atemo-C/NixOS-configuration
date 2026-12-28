# ZRAM configuration for the `r7-pc` host.
# This module is imported in `/etc/nixos/hosts/r7-pc/components.nix`.
{ ... }: { zramSwap = {
	# Compression algorithm ZRAM should use.
	algorithm = "zstd";
#	algorithm = "lz4";

	# Maximum total amount of memory that can be stored in the ZRAM swap device.
	memoryPercent = 50;
}; }