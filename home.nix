{ pkgs, ...}:
{
	imports = [
		./modules/base
		./modules/shell
		./modules/terminal
		./modules/development
    ./modules/desktop/
	];

	home = {
		username = "kid-a";
		homeDirectory = "/home/kid-a";
		stateVersion = "26.11";
	};

	functor.development.git = {
	userName = "kid-a";
	userEmail = "thisismeamir@outlook.com";
	};
	# Required for standalone Home Manager on non-NixOS Linux (Arch)
	targets.genericLinux.enable = true;
	# Let Home Manager install and manage itself
	programs.home-manager.enable = true;
	# Standard XDG directories
	xdg.enable = true;
}
