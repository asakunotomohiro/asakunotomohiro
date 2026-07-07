{ pkgs, ... }:
# nvimインストール後
#	sudo xattr -rd com.apple.quarantine /Applications/goneovim.app
# を実行すること。

{
	programs.neovim = {
		enable = true;
		defaultEditor = false;
	};

#err	system.activationScripts.defaultApps.text = ''
	home.activation.defaultApps = ''
		# MacVimがインストールされているか確認
		if [ -d "/Applications/MacVim.app" ]; then
			# dutiコマンドの書式
			#	duti -s <Bundle ID> <UTI または拡張子> all

#			```terminal
#			$ mdls -name kMDItemCFBundleIdentifier /Applications/goneovim.app
#			kMDItemCFBundleIdentifier = "com.goneovim.goneovim"
#			$ defaults read com.goneovim.goneovim
#			2026-07-06 16:31:55.703 defaults[2747:15794548]
#			Domain com.goneovim.goneovim does not exist
#			$
#			```

			# 拡張子の紐付け確認コマンド。
			#	mdls -name kMDItemContentType filename.nix

			# プレーンテキスト
			${pkgs.duti}/bin/duti -s com.goneovim.goneovim public.plain-text all
				#		.txt	一般的なテキストファイル
				#		.text	テキストファイル
				#		.log	ログファイル
				#		.csv	カンマ区切りデータ
				#		.tsv	タブ区切りデータ
				#		.conf	設定ファイル
				#		.cfg	設定ファイル
				#		.ini	初期化ファイル
				#		.properties	Java設定ファイル
				#		.env	環境変数ファイル
				#		.gitignore	Git除外設定
				#		.gitattributes	Git属性設定
				#		.editorconfig	エディタ設定
				#		.makefile / Makefile	ビルド設

			# ソースコード全般
			${pkgs.duti}/bin/duti -s com.goneovim.goneovim public.source-code all
				#		.c / .h	C言語
				#		.cpp / .hpp / .cc / .cxx	C++
				#		.java	Java
				#		.m / .mm	Objective-C / Objective-C++
				#		.swift	Swift
				#		.rb	Ruby
				#		.py	Python
				#		.go	Go
				#		.rs	Rust
				#		.ts / .tsx	TypeScript
				#		.js / .jsx	JavaScript
				#		.php	PHP
				#		.kt / .kts	Kotlin
				#		.scala	Scala
				#		.clj	Clojure
				#		.hs	Haskell
				#		.lua	Lua
				#		.vim	Vimスクリプト
				#		.sql	SQL
				#		.dart	Dart
				#		.ex / .exs	Elixir
				#		.erl	Erlang
				#		.elm	Elm
				#		.r	R言語
				#		.jl	Julia
				#		.zig	Zig
				#		.nim	Nim

			# シェルスクリプト
			${pkgs.duti}/bin/duti -s com.goneovim.goneovim public.shell-script all
				#		.sh	Bourne Shell
				#		.bash	Bash
				#		.zsh	Zsh
				#		.fish	Fish
				#		.ksh	Korn Shell
				#		.csh	C Shell

			# JSON
			${pkgs.duti}/bin/duti -s com.goneovim.goneovim public.json all

			# YAML
			${pkgs.duti}/bin/duti -s com.goneovim.goneovim public.yaml all
				#		.yaml, .yml

			# XML
			${pkgs.duti}/bin/duti -s com.goneovim.goneovim public.xml all
				#		.xml, .plist, .svg, .rss, .atom, .xsd, .xsl, .xslt

			# Markdown
			${pkgs.duti}/bin/duti -s com.goneovim.goneovim net.daringfireball.markdown all
				#		.md, .markdown, .mdown, .mkd

			# .conf/.cfg等の設定ファイル(実行ファイルも含むため、コメントアウト)
#			${pkgs.duti}/bin/duti -s com.goneovim.goneovim public.unix-executable all

			# 拡張子で直接指定。
#			${pkgs.duti}/bin/duti -s com.goneovim.goneovim .xxx all
			#${pkgs.duti}/bin/duti -s com.goneovim.goneovim .nix all
#			${pkgs.duti}/bin/duti -s com.goneovim.goneovim .toml all
#			${pkgs.duti}/bin/duti -s com.goneovim.goneovim .html all
#			${pkgs.duti}/bin/duti -s com.goneovim.goneovim .htm all
#			${pkgs.duti}/bin/duti -s com.goneovim.goneovim .css all
#			${pkgs.duti}/bin/duti -s com.goneovim.goneovim .scss all
#			${pkgs.duti}/bin/duti -s com.goneovim.goneovim .sass all

			# 画像やPDFなどのすべてを対象にする(あり得ないが、とりあえずコマンドは用意した)。
#			${pkgs.duti}/bin/duti -s com.goneovim.goneovim public.data all

			# この処理を実行後、"duti -x txt"などのコマンドにて、紐付けができていることを確認すること。
		fi
	'';
}
