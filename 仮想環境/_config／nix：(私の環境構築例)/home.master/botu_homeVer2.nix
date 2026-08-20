{ pkgs, ... }:
#{ config, lib, pkgs, ... }:


# ユーザ個別手動作業。
#	mkdir -p ~/.config/nix-manager
#	nix run home-manager -- switch --flake .#asakunotomohiro

{
	home.username = "asakunotomohiro";	#	←☆名前設定。
	home.homeDirectory = "/Users/asakunotomohiro";	#	←☆名前設定。
	imports = [
		./git.nix
		./zsh.nix
		./macvim.nix
		./nvim.nix
		./tmux.nix
		/Users/Shared/nix-common/common-packages.nix	# 管理者権限が作成した共通ファイル。
	];

	# 管理者ユーザだけが使う追加パッケージ
	home.packages = with pkgs; [
		ruby
	];

#実施済み。				# ディレクトリ作成。
#実施済み。				home.activation.createDirs =
#実施済み。					lib.hm.dag.entryAfter [ "writeBoundary" ] ''
#実施済み。						mkdir -p ~/Documents/screenShots
#実施済み。			#作成済み			mkdir -p /Users/Shared/nix-common
#実施済み。					'';
#実施済み。			
#実施済み。				home.stateVersion = "25.11";
#実施済み。				programs.home-manager.enable = true;
}
