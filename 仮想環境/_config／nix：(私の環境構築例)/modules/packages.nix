{ pkgs, ... }:

{
	environment.systemPackages = with pkgs; [
		# ※homebrew管理よりバージョンが古くなる場合があるため、ここで管理するのはhomebrewに存在しないソフトウェアに限・・らない。
		# ⇒CUI操作用のソフトウェアを扱うことに特化して、ここの仕組みが存在する。

		pkgs.duti	# dutiパッケージを有効化。

		go	# プログラミング言語。
#botu		vim		# GUIソフトウェアは、このファイルに記述せず、homebrew.nixファイルで管理する。
#botu		neovim	# GUIソフトウェアは、このファイルに記述せず、homebrew.nixファイルで管理する。
		wget	# ツール。
	];

}
