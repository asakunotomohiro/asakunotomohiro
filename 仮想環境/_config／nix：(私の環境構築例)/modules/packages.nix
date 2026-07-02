{ pkgs, ... }:

{
	environment.systemPackages = with pkgs; [
		# ※homebrew管理よりバージョンが古くなる場合があるため、ここで管理するのはhomebrewに存在しないソフトウェアに限・・らない。
		# ⇒CUI操作用のソフトウェアを扱うことに特化して、ここの仕組みが存在する。

		go	# プログラミング言語。
#		vim
#		neovim
		wget	# ツール。
	];

}
