# AMD GPU overclocking support.
# This module can be imported in your host's `components.nix` module.
{ ... }: {
	# Enable `amdgpu` overdrive mode for overclocking.
	hardware.amdgpu.overdrive.enable = true;

	# Enable LACT, a tool for monitoring, configuring, and overclocking GPUs.
	services.lact.enable = true;
}