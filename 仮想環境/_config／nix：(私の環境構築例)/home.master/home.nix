{ config, lib, pkgs, ... }:

let

  nvimConfig = config.lib.file.mkOutOfStoreSymlink
			"${config.home.homeDirectory}/.config/nix-darwin/home.master/presentConfig/nvimDir";
#			./presentConfig/nvim;	←これを実行した場合、"/nix/store/〜"にコピーされるため、相対Pathは利用不可。
#			 ※このリンク作成では、"home-manager generations"のrollbackでは戻らない。

  zprofileConfig = config.lib.file.mkOutOfStoreSymlink
			"${config.home.homeDirectory}/.config/nix-darwin/home.master/presentConfig/_zprofile";
#			./presentConfig/_vimrc;	←これを実行した場合、"/nix/store/〜"にコピーされるため、相対Pathは利用不可。
#			 ※このリンク作成では、"home-manager generations"のrollbackでは戻らない。

  zshrcConfig = config.lib.file.mkOutOfStoreSymlink
			"${config.home.homeDirectory}/.config/nix-darwin/home.master/presentConfig/_zshrc";
#			./presentConfig/_zshrc;	←これを実行した場合、"/nix/store/〜"にコピーされるため、相対Pathは利用不可。
#			 ※このリンク作成では、"home-manager generations"のrollbackでは戻らない。

  vimrcConfig = config.lib.file.mkOutOfStoreSymlink
			"${config.home.homeDirectory}/.config/nix-darwin/home.master/presentConfig/_vimrc";
#			./presentConfig/_vimrc;	←これを実行した場合、"/nix/store/〜"にコピーされるため、相対Pathは利用不可。
#			 ※このリンク作成では、"home-manager generations"のrollbackでは戻らない。

  gvimrcConfig = config.lib.file.mkOutOfStoreSymlink
			"${config.home.homeDirectory}/.config/nix-darwin/home.master/presentConfig/_gvimrc";
#			./presentConfig/_gvimrc;	←これを実行した場合、"/nix/store/〜"にコピーされるため、相対Pathは利用不可。
#			 ※このリンク作成では、"home-manager generations"のrollbackでは戻らない。

  gitconfigConfig = config.lib.file.mkOutOfStoreSymlink
			"${config.home.homeDirectory}/.config/nix-darwin/home.master/presentConfig/_gitconfig";
##			./presentConfig/_gitconfig;	←これを実行した場合、"/nix/store/〜"にコピーされるため、相対Pathは利用不可。
#			 ※このリンク作成では、"home-manager generations"のrollbackでは戻らない。

  ignoreConfig = config.lib.file.mkOutOfStoreSymlink
			"${config.home.homeDirectory}/.config/nix-darwin/home.master/presentConfig/_gitignore_global";
##			./presentConfig/_gitignore_global;	←これを実行した場合、"/nix/store/〜"にコピーされるため、相対Pathは利用不可。
#			 ※このリンク作成では、"home-manager generations"のrollbackでは戻らない。

in
{
	home.username = "asakunotomohiro";
	home.homeDirectory = "/Users/asakunotomohiro";
	home.stateVersion = "25.11";
	imports = [
#		./git.nix
		./zsh.nix
#		./macvim.nix
		./nvim.nix
#		./nixVim.nix　←私にはまだ早かった。
#		./tmux.nix
#err		/Users/Shared/nix-common/common-packages.nix	# 管理者権限が作成した共通ファイル。
	];

	# ディレクトリ作成。
	home.activation.createDirs =
		lib.hm.dag.entryAfter [ "writeBoundary" ] ''
			mkdir -p ~/Documents/screenShots
#			mkdir -p ~/.config/home-manager/
			mkdir -p ~/.config/nix-darwin/
			mkdir -p ~/.config/git/
			mkdir -p ~/.config/shell/
#			mkdir -p ~/.config/ssh/
			mkdir -p ~/.ssh/
			mkdir -p ~/.config/neovide/
			mkdir -p ~/.config/nvim/

			mkdir -p ~/.vim/pack/minpac/opt
			mkdir -p ~/.vim/after/ftplugin
			mkdir -p ~/.vim/colors
			mkdir -p ~/.vim/compiler
			mkdir -p ~/.vim/doc
			mkdir -p ~/.vim/ftdetect
			mkdir -p ~/.vim/ftplugin
			mkdir -p ~/.vim/indent
			mkdir -p ~/.vim/keymap
			mkdir -p ~/.vim/plugin
			mkdir -p ~/.vim/syntax

			mkdir -p ~/.vim_backup/undofile/
			mkdir -p ~/.vim_backup/sessions/

#			mkdir -p /Users/Shared/nix-common
		'';


	home.file.".zprofile".source = zprofileConfig;
#		config.lib.file.mkOutOfStoreSymlink
#			"${config.home.homeDirectory}/.config/nix-darwin/home.master/presentConfig/_zprofile";
##			./presentConfig/_zprofile;	←これを実行した場合、"/nix/store/〜"にコピーされるため、相対Pathは利用不可。

			# ※このリンク作成では、"home-manager generations"のrollbackでは戻らない。
#		読み込み順位。
#			1. .zshenv
#			      ↓
#			2. .zprofile
#			      ↓
#			3. .zshrc
#			      ↓
#			4. .zlogin

	home.file.".zshrc".source = zshrcConfig;
#		config.lib.file.mkOutOfStoreSymlink
#			"${config.home.homeDirectory}/.config/nix-darwin/home.master/presentConfig/_zshrc";
##			./presentConfig/_zshrc;	←これを実行した場合、"/nix/store/〜"にコピーされるため、相対Pathは利用不可。
##			 ※このリンク作成では、"home-manager generations"のrollbackでは戻らない。

	home.file.".config/nvim".source = nvimConfig;

	home.file.".vimrc".source = vimrcConfig;
#		config.lib.file.mkOutOfStoreSymlink
#			"${config.home.homeDirectory}/.config/nix-darwin/home.master/presentConfig/_vimrc";
##			./presentConfig/_vimrc;	←これを実行した場合、"/nix/store/〜"にコピーされるため、相対Pathは利用不可。

	home.file.".gvimrc".source = gvimrcConfig;
#		config.lib.file.mkOutOfStoreSymlink
#			"${config.home.homeDirectory}/.config/nix-darwin/home.master/presentConfig/_gvimrc";
##			./presentConfig/_gvimrc;	←これを実行した場合、"/nix/store/〜"にコピーされるため、相対Pathは利用不可。

	home.file.".gitconfig".source = gitconfigConfig;
#		config.lib.file.mkOutOfStoreSymlink
#			"${config.home.homeDirectory}/.config/nix-darwin/home.master/presentConfig/_gitconfig";

	home.file.".config/git/ignore".source = ignoreConfig;
#		config.lib.file.mkOutOfStoreSymlink
#			"${config.home.homeDirectory}/.config/nix-darwin/home.master/presentConfig/_gitignore_global";
}
