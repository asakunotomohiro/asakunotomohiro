{ pkgs, ... }:

	let
	# vivaldiの独自の設計図(Derivation)を作成します
	vivaldiMacARM = pkgs.stdenv.mkDerivation rec {
		pname = "Vivaldi";
		version = "latest";
#		version = "1.21.0";	# 最新バージョン。

		src = pkgs.fetchurl {
			url = "https://downloads.vivaldi.com/stable/Vivaldi.8.1.4087.55.universal.dmg"; # AppleシリコンCPU。

			# 注：エラー時に、正常なハッシュ値が出てくるため、入れ替える。
#			sha256 = "0000000000000000000000000000000000000000000000000000";
			sha256 = "E8L1zN4oHTX02FjqKydOyNUTZX800RBiE4j5t8NFpwI=";
		};

		# DMGファイルを解凍するための専用の道具(7-Zip(7zz))を解凍ツールとして指定
		nativeBuildInputs = [
				pkgs._7zz
			];

		unpackPhase = ''
			7zz x "$src" -o.
		'';


		sourceRoot = ".";
		# インストールの具体的な手順(解凍したアプリをフォルダにコピーする)
#		installPhase = ''
#			mkdir -p "$out/Applications"
#			# 解凍された中身から.appを探してコピー
#			cp -pR *.app "$out/Applications/"
#		'';
#installPhase = ''
#	pwd
#	find . -maxdepth 3 -print
#
#	mkdir -p $out/Applications
#'';
		installPhase = ''
			mkdir -p $out/Applications

			app=$(find . -name "*.app" -type d | head -n1)

			if [ -z "$app" ]; then
				echo "No .app found"
				find .
				exit 1
			fi

				echo "Yes .app found"
			cp -R "$app" "$out/Applications/"
		'';
	};
	in
{
#
#	environment.systemPackages = with pkgs; [
#		# ※homebrew管理よりバージョンが古くなる場合があるため、ここで管理するのはhomebrewに存在しないソフトウェアに限・・らない。
#		# ⇒CUI操作用のソフトウェアを扱うことに特化して、ここの仕組みが存在する。
#		# ※他ユーザ(一般ユーザ権限)でも実行する前提のソフトウェアをここに追記する。
#		# ⇒具体として言うならば、Nix環境を使うための準備に使うソフトウェアをインストールする必要がある。
#		# そうしなければ、一般ユーザで個別インストールをしてもコマンドを使えず、Nix環境が構築できない。
#
#		pkgs.duti	# dutiパッケージを有効化。
#
#		wget	# ツール。
#		dockutil	# ツール。
#
#		nayaFlowMacARM	# Mac用DMGファイルを直接取得してインストール。
#	];
#
	home.packages = with pkgs; [
		vivaldiMacARM
	];
}
