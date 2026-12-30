# This is the module that is pointed to when formatting and mounting with Disko.
# It imports the general Disko module and the host-specific one as well.
# This module does not need to be imported anywhere.
{ ... }: { imports = [
	# Host-specific Disko configuration.
	./disko.nix

	# Global Disko configuration.
	../../storage/disko-global.nix
]; }