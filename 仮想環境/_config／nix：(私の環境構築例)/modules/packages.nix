{ pkgs, ... }:

	let
	# NayaFlowの独自の設計図(Derivation)を作成します
	nayaFlowMacARM = pkgs.stdenv.mkDerivation rec {
		pname = "nayaflow";
		version = "latest";
#		version = "1.21.0";	# 最新バージョン。

		src = pkgs.fetchurl {
			url = "https://github.com/NayaTech/NayaFlow-releases/releases/latest/download/NayaFlow-arm64.dmg"; # AppleシリコンCPU。

			# 注：エラー時に、正常なハッシュ値が出てくるため、入れ替える。
#			sha256 = "0000000000000000000000000000000000000000000000000000";
			sha256 = "BzQrF8DFmMDGgC/MGZV2OFCe4kjG6UDxIprU0ajSXJU=";
		};

		# DMGファイルを解凍するための専用の道具(undmg)を用意する。
		#	7-Zip（7zz）を解凍ツールとして指定
		nativeBuildInputs = [
				pkgs._7zz
			];

		unpackPhase = ''
				7zz x "$src" -o.
			'';

		sourceRoot = ".";
		# インストールの具体的な手順(解凍したアプリをフォルダにコピーする)
		installPhase = ''
			mkdir -p "$out/Applications"
			# 解凍された中身から.appを探してコピー
			cp -pR *.app "$out/Applications/"
		'';
	};
	in
{

	environment.systemPackages = with pkgs; [
		# ※homebrew管理よりバージョンが古くなる場合があるため、ここで管理するのはhomebrewに存在しないソフトウェアに限・・らない。
		# ⇒CUI操作用のソフトウェアを扱うことに特化して、ここの仕組みが存在する。
		# ※他ユーザ(一般ユーザ権限)でも実行する前提のソフトウェアをここに追記する。
		# ⇒具体として言うならば、Nix環境を使うための準備に使うソフトウェアをインストールする必要がある。
		# そうしなければ、一般ユーザで個別インストールをしてもコマンドを使えず、Nix環境が構築できない。

		pkgs.duti	# dutiパッケージを有効化。


#ここに存在しない。		tor				# 通信系。
#		torsocks		# 通信系。
#ここに存在しない。		proxychains-ng	# 通信系。
#ここに存在しない。		dns2tcp			# 通信系。

#botu		vim		# GUIソフトウェアは、このファイルに記述せず、homebrew.nixファイルで管理する。
#botu		neovim	# GUIソフトウェアは、このファイルに記述せず、homebrew.nixファイルで管理する。
#err		ykman # ICカードやスマートカードの利用ツール(PKCS11・PKCS15など)
#インストールされないぞ。		"opensc"	# ICカードやスマートカードの利用ツール(PKCS11・PKCS15など)
		wget		# ツール。
		dockutil	# ツール。
#err		systemctl	# ツール。
#err		journalctl	# ツール。

		neovim	# ここでインストールしなくても使えるのだが、どういうこと？

		perl	# プログラミング言語。
		go		# プログラミング言語。

#		nayaFlowMacARM	# Mac用DMGファイルを直接取得してインストール。
	];
}
