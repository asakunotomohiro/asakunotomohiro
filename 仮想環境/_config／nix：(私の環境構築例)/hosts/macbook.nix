{ pkgs, inputs, self, ... }:

{
	# 実行時のログインユーザ名
	system.primaryUser = "asakunotomohiro";	#	←☆名前設定。

	# flake.nixでのシステム共通の設定をここに移行。
	nix.enable = false;
#		#services.nix-daemon.enable = true;	←☆これは、Nixをバックグラウンドで動かして、運用を任せるコード。
#		#⇒現在は、"nix.enable = true;"にて、代替するのが最新のやり方。
#		#私は、"Determinate Nix Installer"にてNixをインストールしているため、"nix.enable = false;"にしている(上記)。

	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.configurationRevision
#最悪設定⇒	system.configurationRevision = null;	# flake.nix側で管理しない場合はnull、または引数でselfを渡して処理
	system.configurationRevision = self.rev or self.dirtyRev or null;	# Git管理にNix変更をバージョン管理として紐付ける。

	# ユーザのシステム登録
	#	※ホームディレクトリを指定	↓☆Mac全体の管理者としてNix管理するために意味があるコード。
	users.users.asakunotomohiro.home = "/Users/asakunotomohiro";	#	←☆名前設定。
	#	そして、flake.nixファイルに記述するのは適切で無く、ここの("hosts/macbook.nix")ファイルに記述するのが適切。

	# 他の共通モジュール(フォルダ内のファイル群)をここでまとめて呼び出す。
	imports = [
		../modules/system.nix
#		../modules/packages.nix	←☆他ユーザとの共通化として使うため、ここでは実行不要。
#		../modules/common-packages.nix	# ここでの実行が必要だった。
		../modules/packages.nix
		../modules/security.nix
		../modules/homebrew.nix

		# 以下、個別のソフトウェア設定(Mac端末限定)。
		#	※システム設定-->プライバシーとセキュリティ-->フルアクセス-->ターミナル-->許可する必要がある。
		../software/safari.nix
		../software/terminal.nix
	];
}
