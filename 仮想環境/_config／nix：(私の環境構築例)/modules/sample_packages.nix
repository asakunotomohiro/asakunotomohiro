
#			以下、直接のURL(.dmg)を指定するテンプレート。

{ pkgs, ... }:

let
myDirectApp = pkgs.stdenv.mkDerivation rec {
	pname = "some-direct-app";	# アプリの名前
	version = "2.0.0";			# バージョン番号

	src = pkgs.fetchurl {
		# GitHubではなく、公式サイトの直接のダウンロードリンク記載する。
		url = "https://www.example.com/downloads/SomeApp-v${version}.dmg";

		# 初回はわざとエラーを出して、正しいハッシュ値を取得及び記入(入れ替え)実施。
		sha256 = pkgs.lib.fakeSha256;
	};

	buildInputs = [ pkgs.undmg ];
	sourceRoot = ".";

	installPhase = ''
		mkdir -p $out/Applications
		cp -r "SomeApp.app" "$out/Applications/"
	'';
};
in
{
	home.packages = with pkgs; [
		myDirectApp
	];
}










# ------------------------------------------------------------------------------------
#			以下、GitHubリリース(.dmg)専用テンプレート。

{ pkgs, ... }:

let
# 独自アプリの設計図(デリベーション)を定義する。
myCustomApp = pkgs.stdenv.mkDerivation rec {
	pname = "example-app";	# パッケージの名前(すべて小文字・スペースなし)
	version = "1.2.3";		# バージョン番号
	
	# GitHubのReleaseページからDMGファイルをダウンロードする設定
	src = pkgs.fetchurl {
		url = "https://github.com/ExampleOrg/ExampleRepo/releases/download/v${version}/ExampleApp-${version}.dmg";
		#	※URLの${version}の部分は、上のversion = "1.2.3"に自動で置き換わります。
		
		# セキュリティ確認用のハッシュ値（指紋）
		# 初回はわざとエラーを出して、正しいハッシュ値を取得及び記入(入れ替え)実施。
		sha256 = pkgs.lib.fakeSha256;
	};
	
	# DMGファイルを解凍するためのMac専用ツール(undmg)をNixに用意させます
	buildInputs = [ pkgs.undmg ];	←☆こっちは使えないだろうから下のを使う。
#	nativeBuildInputs = [
#			pkgs._7zz
#		];
	
	# 解凍した後の作業ディレクトリの指定(通常は".")
	sourceRoot = ".";
	
	# インストール作業の具体的な手順(シェルコマンド)。
	installPhase = ''
		# Nixの保管庫($out)の中にApplicationsフォルダを作成する。
		mkdir -p $out/Applications
		
		# 解凍されたアプリ本体(.app)を、作成したフォルダに丸ごとコピーする。
		# ※"ExampleApp.app"の部分は、実際のアプリ名(Mac上で表示される名前)に合わせる。
		cp -pr "ExampleApp.app" "$out/Applications/"
	'';
};
in
	{
	# 上で作った独自アプリ(myCustomApp)を、インストールするリストに追加する。
	home.packages = with pkgs; [
		# 既存のパッケージ（例）
		go
		neovim
		
		# 今回作成した独自アプリ。
		myCustomApp
	];
}















# ------------------------------------------------------------------------------------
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
		# 7-Zip（7zz）を解凍ツールとして指定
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

		pkgs.duti	# dutiパッケージを有効化。

#		undmg
		go	# プログラミング言語。
#botu		vim		# GUIソフトウェアは、このファイルに記述せず、homebrew.nixファイルで管理する。
#botu		neovim	# GUIソフトウェアは、このファイルに記述せず、homebrew.nixファイルで管理する。
		wget	# ツール。

		nayaFlowMacARM	# Mac用DMGファイルを直接取得してインストール。
	];

}
