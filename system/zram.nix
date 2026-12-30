# Enable ZRAM (in-memory compressed swap space).
# This module is imported in `/etc/nixos/global-modules.nix`.
# Settings like `memoryPercent` and `algorithm` should be defined in your host's `zram.nix` module.
{ ... }: { zramSwap = {
	# Enable the ZRAM swap.
	enable = true;

	# Set the ZRAM swap device at a higher priority than the disk-based swap.
	priority = 100;
}; }