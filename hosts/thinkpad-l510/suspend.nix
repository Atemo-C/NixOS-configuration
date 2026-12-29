# This module is imported in `/etc/nixos/hosts/thinkpad-l510/components.nix`.

# Replace all suspend and hibernate commands with tools from the `pmutils` package.
{ ... }: { programs.pmutils.replace.all = true; }