# This module is imported in `/etc/nixos/global-modules.nix`.
{ config, lib, pkgs, ... }: {
	environment.systemPackages = with pkgs; [
		# Collection of libraries and applications implementing large parts of the DICOM standard.
		dcmtk

		# Command-line program to download image-galleries and collections from several image hosting sites.
		gallery-dl

		# Simple color picker written in GTK3.
		gcolor3

		# Library for image loading and manipulation.
		gdk-pixbuf

		# Command-line tool for creating, editing, and getting information about GIF images and animations.
		gifsicle

		# GIF encoder based on libimagequant (pngquant).
		gifski

		# GNU Image Manipulation Program.
		gimp

		# Software suite to create, edit, compose, or convert bitmap images.
		imagemagick

		# Vector graphics editor.
		inkscape

		# Optimize JPEG files.
		jpegoptim

		# Free and open source painting application.
		krita

		# JPEG XL image format reference implementation.
		libjxl

		# Tools and library for the WebP image format.
		libwebp

		# Generic image viewer from Linux Mint.
		pix

		# Multithreaded lossless PNG compressor optimizer.
		oxipng
	];

	# Shell abbreviations. The following packages need to be installed for all to work:
	# • gallery-dl (in this module)
	# • gifsicle (in this module)
	# • jpegoptim (in this module)
	# • libjxl (in this module)
	# • oxipng (in this module)
	# • parallel (in `/etc/nixos/programs/shared/shell-utilities.nix`)
	programs.fish.shellAbbrs = {
		# JPEG image optimization (replaces existing files).
		opti-jpg = "jpegoptim -s *.jp{,e}g";
		opti-jpg-recursive = "jpegoptim -s **/*.jp{,e}g";

		# PNG image optimization (replaces existing files).
		opti-png = "oxipng --strip all *.png";
		opti-png-recursive = "oxipng --strip all --opt 5 **/*.png";

		# PNG image optimization, without touching APNG files (replaces existing files).
		opti-png-a = "oxipng -s *.png";
		opti-png-a-recursive = "oxipng -s **/*.png";

		# GIF image optimization (replaces existing files).
		opti-gif = "gifsicle -O5 -b *.gif";
		opti-gif-recursive = "gifsicle -O5 -b **/*.gif";

		# Losslessly convert all JPEG images to JPEG XL ones in the current directory.
		# The original files are kept.
		jpg-jxl = "parallel cjxl --lossless_jpeg -e 8 '{}' '{.}'.jxl ::: *.jp{,e}g";
		jpg-jxl-recursive = "parallel cjxl --lossless_jpeg -e 8 '{}' '{.}'.jxl ::: **/*.jp{,e}g";

		# Losslessly convert all PNG images to JPEG XL ones in the current directory.
		# The original files are kept.
		png-jxl = "parallel cjxl --lossless_jpeg -e 8 '{}' '{.}'.jxl ::: *.png";
		png-jxl-recursive = "parallel cjxl --lossless_jpeg -e 8 '{}' '{.}'.jxl ::: **/*.png";

		# Losslessly convert JPEG XL images to PNG ones in the current directory.
		# The original files are kept.
		jxl-png = "parallel djxl '{}' '{.}'.png ::: *.jxl";
		jxl-png-recursive = "parallel djxl '{}' '{.}'.png ::: **/*.jxl";

		# Losslessly convert JPEG XL images to JPEG ones in the current directory.
		# The original files are kept.
		jxl-jpg = "parallel djxl '{}' '{.}'.jpg ::: *.jxl";
		jxl-jpg-recursive = "parallel djxl '{}' '{.}'.jpg ::: **/*.jxl";

		# Downlad multimedia files from various online sources.
		imgdl = "gallery-dl -D ./";
		imgdl-tor = "gallery-dl --proxy socks5://localhost:9050 -D ./";
	};
}