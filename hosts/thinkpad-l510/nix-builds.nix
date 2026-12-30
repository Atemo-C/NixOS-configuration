# This module is imported in `/etc/nixos/hosts/thinkpad-l510/components.nix`.
{ ... }: { nix.settings = {
	# Limit the amount of cores used when building NixOS.
	# This is done to give some responsiveness and RAM back,
	# allowing the use of the system relatively normally when building.
	cores = 1;

	# Limit the number of maximum jobs running when building NixOS.
	# This is mostly so that the output is neater, and I like to see
	# programs compile one by one cleanly as well.
	# Not optimal for faster rebuilds.
	max-jobs = 1;

	# Add the `r7-pc` host as a trusted Nix binary cache.
	extra-substituters = [ "http://192.168.1.118?priority=10" ];
	extra-trusted-public-keys = [ "r7-pc-cache:EPtUIXpfEbSM8pAmro5u/wuw+DjZlQyJ4nW4j/WSuO8=" ];
}; }