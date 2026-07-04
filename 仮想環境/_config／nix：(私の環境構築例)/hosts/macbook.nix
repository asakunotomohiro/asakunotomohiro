{ pkgs, inputs, self, ... }:	# 追加７/３

{
	# 実行時のログインユーザ名
	system.primaryUser = "asakunotomohiro";

	# flake.nixでのシステム共通の設定をここに移行。
	nix.enable = false;
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.configurationRevision
#最悪設定⇒	system.configurationRevision = null;	# flake.nix側で管理しない場合はnull、または引数でselfを渡して処理
	system.configurationRevision = self.rev or self.dirtyRev or null;	# Git管理にNix変更をバージョン管理として紐付ける。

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
