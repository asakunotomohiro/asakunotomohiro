{ pkgs, ... }:
# nvimインストール後
#	sudo xattr -rd com.apple.quarantine /Applications/goneovim.app
# を実行すること。

{
	programs.neovim = {
#		enable = true;
		enable = false;	# まだ使わない(無効化)。
		defaultEditor = false;

		viAlias = true;
		vimAlias = true;
#		configure = {
#			customRC = ''
#				set number
##				set cc=80
##				set list
##				set listchars=tab:→\ ,space:·,nbsp:␣,trail:•,eol:¶,precedes:«,extends:»
##				if &diff
##					colorscheme blue
##				endif
#			'';
#			packages.myVimPackage = with pkgs.vimPlugins; {
#				start = [ ctrlp ];
#			};
#		};
		extraConfig = ''
			set number
		'';
#err		opts = {
#err			number = true;		# Show line numbers
#err			relativenumber = true;	# Show relative line numbers
#err
#err			shiftwidth = 4;		# Tab width should be 2
#err		};
#		viAlias = true;
#		vimAlias = true;
		vimdiffAlias = true;

		extraPackages = with pkgs; [
			lua-language-server
#			nodePackages.typescript-language-server
#			bash-language-server
#			vim-language-server
#			emmet-language-server
#			gopls
#			nil
#			pyright
#			stylua
#			nixfmt-rfc-style
#			skkDictionaries.l
		];
		plugins = with pkgs.vimPlugins; [ lazy-nvim ];
	};

#	xdg.configFile."nvim/lua/conf" = {
#		source = config.lib.file.mkOutOfStoreSymlink "${pwd}/conf";
#	};
}
