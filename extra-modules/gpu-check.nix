# This module is imported in `/etc/nixos/global-modules.nix`.
{ config, lib, ... }: {
	options.hardware.activeGpu = lib.mkOption {
		type = lib.types.enum [
			"default"
			"amd"
			"nvidia"
		];

		default = "default";

		description = "Select the actve GPU driver/configuration for the system. `default` includes the default open-source drivers. `amd` includes AMD-optimized package variants and some support for ROMC. `nvidia` includes support for NVIDIA GPUs, from the 1630 and onward.";
	};

	config = lib.mkIf (config.hardware.activeGpu == "amd") {
		hardware.amdgpu = {
			# Allow the AMD GPU drivers to be loaded as early as possible.
			initrd.enable = true;

			# Enable OpenCL support using the ROCM runtime library.
			opencl.enable = true;
		};
	};
}