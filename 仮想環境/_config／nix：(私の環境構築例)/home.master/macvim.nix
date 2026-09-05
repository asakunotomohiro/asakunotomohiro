{ pkgs, ... }:

{
#	programs.vim = {
#		enable = true;	←☆system.nixで有効化済み。
#		defaultEditor = false;
#	};

	home.activation.defaultApps = ''
		# Vimがインストールされているか確認
		if [ -d "/Applications/MacVim.app" ]; then
			# dutiコマンドの書式
			#	duti -s <Bundle ID> <UTI または拡張子> all

#			```terminal
#			$ mdls -name kMDItemCFBundleIdentifier /Applications/MacVim.app
#			$ mdls -name kMDItemCFBundleIdentifier /opt/homebrew/opt/macvim/MacVim.app
#			kMDItemCFBundleIdentifier = (null)	←☆端末によっては、このような結果になる。
#			kMDItemCFBundleIdentifier = "org.vim.MacVim"
#			$ defaults read org.vim.MacVim	←☆設定の取得。
#			2026-07-06 16:31:55.703 defaults[2747:15794548]
#			Domain org.vim.MacVim does not exist
#			$
#			```

			# 拡張子の紐付け確認コマンド。
			#	mdls -name kMDItemContentType filename.nix

			# プレーンテキスト
			${pkgs.duti}/bin/duti -s org.vim.MacVim public.plain-text all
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
			${pkgs.duti}/bin/duti -s org.vim.MacVim public.source-code all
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
			${pkgs.duti}/bin/duti -s org.vim.MacVim public.shell-script all
				#		.sh	Bourne Shell
				#		.bash	Bash
				#		.zsh	Zsh
				#		.fish	Fish
				#		.ksh	Korn Shell
				#		.csh	C Shell

			# JSON
			${pkgs.duti}/bin/duti -s org.vim.MacVim public.json all

			# YAML
			${pkgs.duti}/bin/duti -s org.vim.MacVim public.yaml all
				#		.yaml, .yml

			# XML
			${pkgs.duti}/bin/duti -s org.vim.MacVim public.xml all
				#		.xml, .plist, .svg, .rss, .atom, .xsd, .xsl, .xslt

			# Markdown
			${pkgs.duti}/bin/duti -s org.vim.MacVim net.daringfireball.markdown all
				#		.md, .markdown, .mdown, .mkd

			# .conf/.cfg等の設定ファイル(実行ファイルも含むため、コメントアウト)
#			${pkgs.duti}/bin/duti -s org.vim.MacVim public.unix-executable all

			# 拡張子で直接指定。
#			${pkgs.duti}/bin/duti -s org.vim.MacVim .xxx all
			#${pkgs.duti}/bin/duti -s org.vim.MacVim .nix all
#			${pkgs.duti}/bin/duti -s org.vim.MacVim .toml all
#			${pkgs.duti}/bin/duti -s org.vim.MacVim .html all
#			${pkgs.duti}/bin/duti -s org.vim.MacVim .htm all
#			${pkgs.duti}/bin/duti -s org.vim.MacVim .css all
#			${pkgs.duti}/bin/duti -s org.vim.MacVim .scss all
#			${pkgs.duti}/bin/duti -s org.vim.MacVim .sass all

			# 画像やPDFなどのすべてを対象にする(あり得ないが、とりあえずコマンドは用意した)。
#			${pkgs.duti}/bin/duti -s org.vim.MacVim public.data all

			# この処理を実行後、"duti -x txt"などのコマンドにて、紐付けができていることを確認すること。
		fi
	'';
}
