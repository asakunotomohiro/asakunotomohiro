{ pkgs, ... }:

	let
	# NayaFlowの独自の設計図(Derivation)を作成します
#ok	nayaFlowMacARM = pkgs.hello;
#ok	nayaFlowMacARM = pkgs.stdenv.mkDerivation {
#ok		pname = "nayaflow";
#ok		version = "1";
#ok
#ok		dontUnpack = true;
#ok
#ok		installPhase = ''
#ok			mkdir -p "$out"
#ok			touch "$out/test"
#ok		'';
#ok	};
#ok	nayaFlowMacARM = pkgs.stdenv.mkDerivation {
#ok		pname = "nayaflow";
#ok		version = "1";
#ok
#ok		src = pkgs.fetchurl {
#ok			url = "https://github.com/NayaTech/NayaFlow-releases/releases/latest/download/NayaFlow-arm64.dmg";
#ok#			sha256 = "0000000000000000000000000000000000000000000000000000";
#ok			sha256 = "BzQrF8DFmMDGgC/MGZV2OFCe4kjG6UDxIprU0ajSXJU=";
#ok		};
#ok
#ok		dontUnpack = true;
#ok
#ok		installPhase = ''
#ok			mkdir -p "$out"
#ok			touch "$out/test"
#ok		'';
#ok	};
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
#		buildInputs = [ pkgs.undmg ];
#		nativeBuildInputs = [ pkgs.undmg ];	# nix-shell -p undmg
#		nativeBuildInputs = [ pkgs.darling-dmg ];	# nix-shell -p darling-dmg
#err		nativeBuildInputs = [
#err			pkgs.darwin.DarwinTools
#err		];
#		nativeBuildInputs = [
#			pkgs._7zz
#		];
		# 7-Zip（7zz）を解凍ツールとして指定
		nativeBuildInputs = [
				pkgs._7zz
			];

		unpackPhase = ''
#err			undmg "$src"
#err			darling-dmg "$src"
#err			hdiutil attach "NayaFlow.app"
			7zz x "$src" -o.
		'';
#err		unpackPhase = ''
#err			mkdir dmg
#err			hdiutil attach "$src" -mountpoint dmg
#err
#err			cp -R dmg/*.app .
#err
#err			hdiutil detach dmg
#err		'';
#		dontUnpack = true;


#		sourceRoot = ".";
		sourceRoot = ".";
		# インストールの具体的な手順(解凍したアプリをフォルダにコピーする)
#		installPhase = ''
#			mkdir -p $out/Applications
#			cp -pr "NayaFlow.app" "$out/Applications/"
#		'';
#		installPhase = ''
#			mkdir -p "$out"
#			touch "$out/test"
#		'';
#		installPhase = ''
#			pwd
#			ls -la
#			find . -maxdepth 2
#
#			mkdir -p "$out"
#			touch "$out/test"
#		'';
#		installPhase = ''
#			mkdir -p "$out/Applications"
#			cp -R *.app "$out/Applications/"
#		'';
		# インストールの具体的な手順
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

#err		pkgs.librewolf
#err		librewolf
#			error: Package ‘librewolf-152.0.2-1’ in /nix/store/lj48y0rcs2ybjzvk3iz86alg4ql4hbwq-source/pkgs/applications/networking/browsers/firefox/wrapper.nix:577 is marked as insecure, refusing to evaluate.

#		undmg
#		go	# プログラミング言語。
#botu		vim		# GUIソフトウェアは、このファイルに記述せず、homebrew.nixファイルで管理する。
#botu		neovim	# GUIソフトウェアは、このファイルに記述せず、homebrew.nixファイルで管理する。
		wget	# ツール。
		dockutil	# ツール。

		perl
		go

#		nayaFlowMacARM	# Mac用DMGファイルを直接取得してインストール。
	];

}
