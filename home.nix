{ config, pkgs, inputs, ... }:

{
	home.username = "nicek";
	home.homeDirectory = "/home/nicek";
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
	home.file.".config/ghostty" = { source = ./config/ghostty; };
	home.file.".config/sway" = { source = ./config/sway; };
	home.file.".config/waybar" = { source = ./config/waybar; };
	home.file.".config/mako" = { source = ./config/mako; };
	home.file.".config/rofi" = { source = ./config/rofi; };
	home.file.".config/lazygit" = { source = ./config/lazygit; };
	home.stateVersion = "25.11"; 
}
