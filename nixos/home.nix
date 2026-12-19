{ config, pkgs, inputs, ... }:

{
	home.username = "nicek";
	home.homeDirectory = "/home/nicek";
	dconf.enable = true;
	dconf.settings = {
		"org/gnome/desktop/wm/preferences" = {
			resize-with-right-button = true;
		};
		"org/gnome/desktop/interface" = {
			accent-color = "blue";
		};
		"org/gnome/desktop/input-sources" = {
			xkb-options = [ "grp:caps_toggle" ];
		};
		"org/gnome/desktop/peripherals/touchpad" = {
			scroll-speed = 0.5;
		};
		"org/gnome/desktop/peripherals/keyboard" = {
			repeat = true;
			delay = 200;
			repeat-interval = 25;
		};
		"org/gnome/settings-daemon/plugins/media-keys" = {
			custom-keybindings = [ "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/ghostty/" ];
		};
		"org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/ghostty" = {
			name = "Open Ghostty";
			command = "ghostty";
			binding = "<Super>Return";
		};
	};
	programs.git = {
		enable = true;
		settings = {
			user = {
				name = "nizaxga";
				email = "nicekungc57@gmail.com";
			};
		};
	};
	programs.zsh = {
		enable = true;
		enableCompletion = true;
		autosuggestion.enable = true;
		syntaxHighlighting.enable = true;
		initContent = ''
			source ~/.dot/.zshrc
			'';
	};
	imports = [
		inputs.zen-browser.homeModules.beta 
	];
	programs.zen-browser = {
		enable = true;
		setAsDefaultBrowser = true;
	};
	# home.file.".config/sway" = { source = ./config/sway; };
	# home.file.".config/waybar" = { source = ./config/waybar; };
	# home.file.".config/mako" = { source = ./config/mako; };
	# home.file.".config/rofi" = { source = ./config/rofi; };
	home.file.".config/ghostty" = { source = ./config/ghostty; };
	home.file.".config/lazygit" = { source = ./config/lazygit; };
	home.stateVersion = "25.11"; 
}
