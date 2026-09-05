{ pkgs, ... }:
# nvimインストール後
#	sudo xattr -rd com.apple.quarantine /Applications/goneovim.app
# を実行すること。

{
	programs.nixvim = {
		enable = true;

		opts = {
			number = true;
			relativenumber = true;
		};

		plugins = {
			telescope.enable = true;
			treesitter.enable = true;
			lualine.enable = true;
		};
	};
}
