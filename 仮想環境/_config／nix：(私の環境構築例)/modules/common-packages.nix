{ pkgs, ... }:

#{
##	environment.systemPackages = with pkgs; [
##		# ※homebrew管理よりバージョンが古くなる場合があるため、ここで管理するのはhomebrewに存在しないソフトウェアに限・・らない。
##		# ⇒CUI操作用のソフトウェアを扱うことに特化して、ここの仕組みが存在する。
##
##		pkgs.duti	# dutiパッケージを有効化。
##
##		go	# プログラミング言語。
###botu		vim		# GUIソフトウェアは、このファイルに記述せず、homebrew.nixファイルで管理する。
###botu		neovim	# GUIソフトウェアは、このファイルに記述せず、homebrew.nixファイルで管理する。
##		wget	# ツール。
##	];
##
#	# 全ユーザに共通して持たせるパッケージ。
#	home.packages = with pkgs; [
#		pkgs.duti	# dutiパッケージを有効化。
#
#		# 各プログラミング言語に必要なモジュールなどはNixではなく、各々のツールを使うこと。
#		go	# プログラミング言語。
#		perl	# プログラミング言語。
##		ruby	# プログラミング言語。
#
#		git		# ツール。
##		curl	# ツール(macOS標準搭載前提)。
#		wget	# ツール。
#	];
#
##	programs.zsh.enable = true;
#	home.stateVersion = "24.05";
#
{
	inputs = {
#	nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";

		common-config = {
			url = "path:/Users/Shared/nix-common";
			flake = false;
		};
	};

	outputs = { self, nixpkgs, common-config, ... }:
	{
		homeConfigurations."asakunotomohiro" =
			home-manager.lib.homeManagerConfiguration {
				pkgs = nixpkgs.legacyPackages.aarch64-darwin;

				modules = [
					./home.nix
					"${common-config}/common-packages.nix"
				];
			};
#		# 全ユーザに共通して持たせるパッケージ。
#		home.packages = with pkgs; [
##			pkgs.duti	# dutiパッケージを有効化。
#
#			# 各プログラミング言語に必要なモジュールなどはNixではなく、各々のツールを使うこと。
#			go	# プログラミング言語。
#			perl	# プログラミング言語。
##			ruby	# プログラミング言語。
#
#			git		# ツール。
##			curl	# ツール(macOS標準搭載前提)。
#			wget	# ツール。
#		];
	};
}
