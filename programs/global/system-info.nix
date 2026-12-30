# This module is imported in `/etc/nixos/global-modules.nix`.
{ config, lib, pkgs, ... }: let
	# Define the `btop` package to install depending on GPU drivers.
	btopPkg = if config.hardware.activeGpu == "amd" then pkgs.btop-rocm
	else if config.hardware.activeGpu == "nvidia" then pkgs.btop-cuda
	else pkgs.btop;
in {
	environment.systemPackages = with pkgs; [
		# Resource monitor.
		btopPkg

		# See informatoin on the CPU, motherboard, and more.
		cpu-x

		# Fast system information tool like Neofetch.
		fastfetch

		# OpenGL and Vulkan Benchmark and Stress Test.
		furmark

		# Toolsf or reading hardware sensors.
		lm_sensors

		# Tools for monitoring the health of hard drives.
		smartmontools

		# Mersenne prime search / System stability tester (torture).
		mprime

		# Provide detailed information on the hardware configuration of the machine.
		lshw

		# Vulkan tools and utilities.
		vulkan-tools

		# Collection of demos and test programs for OpenGL and Mesa.
		mesa-demos
	];

	# Small shell abbreviations to launch programs.
	programs.fish.shellAbbrs = {
		b = "btop";
		f = "fastfetch";
	};

	systemd = {
		# Link btop's configuration file to the user's home directory.
		user.tmpfiles.users.${config.user.name}.rules =
		[ "L+ %h/.config/btop/btop.conf - - - - /etc/nixos/programs/files/btop.conf" ];

		# (1/2) Allow btop higher privilege access to better show hardware sensors;
		# And also modify the permission of certain files for it.
		# This mostly eliminates the need to run it with `run0`.
		# https://github.com/aristocratos/btop/issues/1040#issuecomment-3025307221
		# https://github.com/aristocratos/btop/issues/1283#issuecomment-3725082807
		tmpfiles.rules = [ "Z /sys/class/powercap/intel-rapl:0/energy_uj 0444 root root - -" ];
	};

	# (2/2)
	security.wrappers.btop = {
		enable = true;
		owner = "root";
		group = "root";
		source = "${pkgs.lib.getBin btopPkg}/bin/btop";
		capabilities = "cap_perfmon=ep";
	};
}