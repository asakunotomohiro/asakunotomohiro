{ pkgs, ... }:


# ユーザ個別手動作業。
#	mkdir -p ~/.config/home-manager;
#	date; nix run home-manager -- switch --flake .#asakunotomohiro; echo $?; date;
#	date; nix run home-manager -- switch --flake ~/.config/home-manager#asakunotomohiro; echo $?; date;

{
	home.username = "asakunotomohiro";	#	←☆名前設定。
	home.homeDirectory = "/Users/asakunotomohiro";	#	←☆名前設定。
	home.stateVersion = "25.11";

	programs.home-manager.enable = true;
	programs.zsh.enable = true;
	programs.tmux.enable = true;	#	←☆tmuxコマンドで使えるようになる。
	programs.git.enable = true;
#err		homebrew.enable = true;

	home.file = {
		".zshrc".source = "../home.asakunotomohiro/presentConfig/_zshrc";	# 現行のzsh設定ファイルを使い回す。
	};

	# ディレクトリ作成。
	home.activation.createDirs =
		lib.hm.dag.entryAfter [ "writeBoundary" ] ''
			mkdir -p ~/Documents/screenShots
			mkdir -p ~/.config/home-manager/
			mkdir -p ~/.config/git/
			mkdir -p ~/.config/shell/
			mkdir -p ~/.vim_backup/undofile/
			mkdir -p ~/.vim_backup/sessions/
#作成済み			mkdir -p /Users/Shared/nix-common
		'';

	# 当ユーザだけが使う追加パッケージ
	home.packages = with pkgs; [
#		perl
		ruby
		godot

		arduino-ide
		android-studio

		atok
		nayaflow

		prismlauncher

		proton-mail-bridge
		proton-meet

		evernote
	];
}
