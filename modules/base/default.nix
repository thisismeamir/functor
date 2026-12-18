{ pkgs, ...}:
{
	home.packages = with pkgs; [
		# Core search and inspection:
		ripgrep
		fd
		bat
		eza
		tree
		jq

		# System and Network utilities
		htop
		curl
		wget
		unzip
		zip

	];
}
