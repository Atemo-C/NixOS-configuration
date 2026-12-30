# This module is imported in `/etc/nixos/hosts/r7-pc/components.nix`.
{ ... }: {
	# Which of the major GPU brands is used in the host.
	# This is used to guide which variant of packages should be installed.
	# Can be one of:
	# • `default` (intel & co, older drivers, etc.)
	# • `amd` (same as `default` but with packages optimized for modern AMD GPUs only)
	# • `nvidia` (proprietary drivers, for the Turing generation and above only)
	hardware.activeGpu = "amd";

	# AMD GPU overclocking support.
	imports = [ ../../system/amdgpu-overclocking.nix ];
}