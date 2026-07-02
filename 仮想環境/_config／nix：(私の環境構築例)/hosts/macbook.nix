{ pkgs, ... }:

{
	# 実行時のログインユーザ名
	system.primaryUser = "asakunotomohiro";

	# flake.nixでのシステム共通の設定をここに移行。
	nix.enable = false;
	system.configurationRevision = null;	# flake.nix側で管理しない場合はnull、または引数でselfを渡して処理

	# ユーザのシステム登録
	users.users.asakunotomohiro.home = "/Users/asakunotomohiro";

	# 他の共通モジュール(フォルダ内のファイル群)をここでまとめて呼び出す。
	imports = [
		../modules/system.nix
		../modules/packages.nix
		../modules/security.nix
		../modules/homebrew.nix
	];
}
