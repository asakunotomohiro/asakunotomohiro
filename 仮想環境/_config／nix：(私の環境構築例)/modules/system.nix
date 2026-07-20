{ pkgs, inputs, self, ... }:

{
	# === Nix基本設定 ===
	nix.enable = false;
	nix.settings.experimental-features = [
		"nix-command"
		"flakes"
	];
	# rootユーザー以外もNixを実行できるように設定
#	nix.settings.trusted-users = [ "asakunotomohiro" "mascot" "guest" ];
	#	あるいは、より厳密に制御する場合
	#	nix.settings.trusted-users = [ "asakunotomohiro" ];
#⇒これ以外にも設定が必要だった。しかし、本当にやりたいことは、どのような設定をしても権限が足りず、実行不可だった。

	system.stateVersion = 6;
	nixpkgs.hostPlatform = "aarch64-darwin";

	# 利用するシェルを指定する。
	# programs.fish.enable = true;
	# --- === zsh設定 === ---
#	programs.zsh.enable = true;
#err	environment.variables.EDITOR = "nvim";
	environment.interactiveShellInit = ''
		bindkey -v
#		KEYTIMEOUT=1	# ESCキーの待ち時間短縮。

		#
		# History
		#
		export HISTFILE="$HOME/.zsh_history"
#		export HISTSIZE=30000	# メモリ上に保持する履歴数
		export SAVEHIST=30000	# 履歴ファイル($HISTFILE)へ保存する件数

		# Home Manager history options
		setopt HIST_IGNORE_DUPS
		setopt HIST_IGNORE_ALL_DUPS
		setopt HIST_IGNORE_SPACE
		setopt HIST_FIND_NO_DUPS
		setopt HIST_REDUCE_BLANKS
		setopt EXTENDED_HISTORY

		# 現状と同じく無効
		unsetopt SHARE_HISTORY

		# ========================================
		# 履歴に残さない設定(Nixオプションにないもの)。
		# ========================================
		setopt HIST_NO_STORE
		setopt HIST_ALLOW_CLOBBER
		setopt HIST_SAVE_NO_DUPS
		setopt INC_APPEND_HISTORY
		setopt HIST_FCNTL_LOCK
		setopt HIST_VERIFY	# ヒストリを呼び出してから実行する前に一旦編集可能にする。

		# ========================================
		# シェルオプション
		# ========================================
		setopt NO_FLOW_CONTROL		# 出力停止・開始用にC-s/C-q利用禁止。
		setopt IGNORE_EOF			# Ctrl+Dでのターミナル終了無効化。
		setopt INTERACTIVECOMMENTS	# コメント付きコマンド実行可能
		setopt LIST_TYPES			# 補完候補にファイルの種類を表示する。
		setopt COMPLETE_IN_WORD		# カーソル位置で補完する。
		setopt GLOB_COMPLETE		# globを展開しないで候補の一覧から補完する。
		setopt HIST_EXPAND			# 補完時にヒストリを自動的に展開する。
		setopt NO_BEEP				# 補完候補がないときなどにビープ音を鳴らさない。
		setopt NUMERIC_GLOB_SORT	# 辞書順ではなく数字順に並べる。
		setopt AUTO_PUSHD			# 自動的にpushd
		setopt PUSHD_SILENT			#	※過去のディレクトリに戻る場合は、"cd -[Tab]"にて、候補が出るため、そこから番号を選ぶ。
		setopt LONG_LIST_JOBS		# jobsでプロセスIDも出力する。

		# ========================================
		# ログイン監視(全てのユーザのログイン・ログアウトを監視する)。
		# ========================================
		watch="all"

		# ========================================
		# PATH設定(brew対応コマンドのはずだが、他は影響ある？ない？)
		# ========================================
		typeset -U path PATH
		path=(
			/opt/homebrew/bin(N-/)
			/opt/homebrew/sbin(N-/)
			/usr/bin
			/usr/sbin
			/bin
			/sbin
			/usr/local/bin(N-/)
			/usr/local/sbin(N-/)
			/Library/Apple/usr/bin
			/opt/homebrew/opt/arm-none-eabi-gcc@9/bin
		)

		# ========================================
		# ディレクトリ移動
		# ========================================
		cdpath=(~)									# ディレクトリ移動に失敗した場合、移動可能なPathを表示。
		chpwd_functions=($chpwd_functions dirs)		# ディレクトリ変更後、ディレクトリスタックを表示。
		unsetopt nomatch							# グロブ利用時に存在しない場合の挙動をbashに寄せる。

		# ========================================
		# キーバインド・単語区切り
		# ========================================
		WORDCHARS=''${WORDCHARS:s,/,,}				# /記号も単語区切りとみなす。

		# ========================================
		# プロンプト(Gitでのブランチ情報を表示するための前段階)。
		# ========================================
		autoload -Uz vcs_info
		precmd_vcs_info() { vcs_info }
		precmd_functions+=( precmd_vcs_info )
		setopt prompt_subst
		zstyle ':vcs_info:git:*' formats '%F{yellow}%r%f%F{red}@%f%F{green}%b%f '
		# 以下、2種類の表記を行う(zsh限定)。
		#	gitブランチ設定あり：リポジトリ名@ブランチ名 カレントディレクトリ
		#	gitブランチ設定なし：カレントディレクトリ
		export PS1="[\$vcs_info_msg_0_%1~%f] $ "
				# gitリポジトリの場合は、""で、それ以外はカレントディレクトリのみ表示する。
		#	末尾%#	root時表記：#	それ以外表記：%	←☆そもそもMacで切り替えることがないため、常時$記号を用いることにした。
	'';
#err	function zle-keymap-select {
#err		if [[ $KEYMAP == vicmd ]]; then
#err			PS1="[N] %~ %# "
#err		else
#err			PS1="[I] %~ %# "
#err		fi
#err		zle reset-prompt
#err	}
#err	zle -N zle-keymap-select
	programs.zsh = {
		enable = true;
#		enableCompletion = true;

		# 履歴サイズを変更(デフォルト：2000)。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-programs.zsh.histSize
		histSize = 6000;	# メモリ上に保持する履歴数

#err		defaultKeymap = "viins";    # bindkey -v と同等

#err		history = {
#err				path = "$HOME/.zsh_history";
#err				size = 30000;
#err				save = 30000;
#err				ignoreDups = true;			# HIST_IGNORE_DUPS
#err				ignoreAllDups = true;		# HIST_IGNORE_ALL_DUPS
#err				ignoreSpace = true;			# HIST_IGNORE_SPACE
#err				findNoDups = true;			# HIST_FIND_NO_DUPS
#err				reduceBlanks = true;		# HIST_REDUCE_BLANKS
#err				extended = true;			# EXTENDED_HISTORY
#err				share = false;				# SHARE_HISTORY(現行品ではコメントアウトして、無効化していた)※理由は忘れた。
#err			};

#err		initExtraFirst = ''
#err			bindkey -v
#err		'';
		shellInit = "bindkey -v";  # これは何？
#err		initContent = ''
#err			# viモードを有効化
#err			bindkey -v
#err
#err			# ESCキーの待ち時間を短くする
#err			KEYTIMEOUT=1
#err		'';
#err		viMode.enable = true;
#err		viMode = true;
#err		initExtra = ''
					# ========================================
					# 外部ファイル読み込み(現行品を移行してきたが必要か？)
					# ========================================
#					COMMON_ALIAS_FILE=$HOME/.config/shell/profile_common_Alias
#					COMMON_ENVIRONMENTFILE=$HOME/.config/shell/profile_common_EnvironmentVariable
#					COMMON_ENVIRONMENTSECRET=$HOME/.config/shell/secret
#					if [ -e "$COMMON_ALIAS_FILE" ]; then
#						source "$COMMON_ALIAS_FILE"
#						source "$COMMON_ENVIRONMENTFILE"
#					fi
#					if [ -e "$COMMON_ENVIRONMENTSECRET" ]; then
#						source "$COMMON_ENVIRONMENTSECRET"
#					fi

#err		'';
#err	};
	};
/*

					# ========================================
					# 履歴に残さない設定(Nixオプションにないもの)。
					# ========================================
					setopt HIST_NO_STORE
					setopt HIST_ALLOW_CLOBBER
					setopt HIST_SAVE_NO_DUPS
					setopt INC_APPEND_HISTORY
					setopt HIST_FCNTL_LOCK
					setopt HIST_VERIFY	# ヒストリを呼び出してから実行する前に一旦編集可能にする。


					# ========================================
					# シェルオプション
					# ========================================
					setopt NO_FLOW_CONTROL		# 出力停止・開始用にC-s/C-q利用禁止。
					setopt IGNORE_EOF			# Ctrl+Dでのターミナル終了無効化。
					setopt INTERACTIVECOMMENTS	# コメント付きコマンド実行可能
					setopt LIST_TYPES			# 補完候補にファイルの種類を表示する。
					setopt COMPLETE_IN_WORD		# カーソル位置で補完する。
					setopt GLOB_COMPLETE		# globを展開しないで候補の一覧から補完する。
					setopt HIST_EXPAND			# 補完時にヒストリを自動的に展開する。
					setopt NO_BEEP				# 補完候補がないときなどにビープ音を鳴らさない。
					setopt NUMERIC_GLOB_SORT	# 辞書順ではなく数字順に並べる。
					setopt AUTO_PUSHD			# 自動的にpushd
					setopt PUSHD_SILENT			#	※過去のディレクトリに戻る場合は、"cd -[Tab]"にて、候補が出るため、そこから番号を選ぶ。
					setopt LONG_LIST_JOBS		# jobsでプロセスIDも出力する。


					# ========================================
					# ログイン監視(全てのユーザのログイン・ログアウトを監視する)。
					# ========================================
					watch="all"


					# ========================================
					# 履歴フィルタリング(カスタム関数)
					# ========================================
#					zshaddhistory() {
#						local line=$${1%%$'\n'}
#						local cmd=$${line%% *}
#
#						[[ #	${#line} -ge 5 &&
##							${cmd} != (l[sl])
#							${cmd} != (l[s])
#							&& ${cmd} != (h)
#							&& ${cmd} != (fg)
##							&& ${cmd} != (cd)
#							&& ${cmd} != (man)
#							&& ${cmd} != (less)
##							&& ${cmd} != (ping)
#							&& ${cmd} != (whois)
#							&& ${cmd} != (which)
#							&& ${cmd} != (exit)
#						]]
#					}

#					__update_history() {
#						local last_status="$?"
#						local HISTFILE=~/.zsh_history
#						fc -W
#						if [[ ''${last_status} -ne 0 ]]; then
#							ed -s ''${HISTFILE} <<EOF >/dev/null
#d
#w
#q
#EOF
#						fi
#					}
#					precmd_functions+=(__update_history)


					# ========================================
					# PATH設定(brew対応コマンドのはずだが、他は影響ある？ない？)
					# ========================================
#					typeset -U path PATH
#					path=(
#						/opt/homebrew/bin(N-/)
#						/opt/homebrew/sbin(N-/)
#						/usr/bin
#						/usr/sbin
#						/bin
#						/sbin
#						/usr/local/bin(N-/)
#						/usr/local/sbin(N-/)
#						/Library/Apple/usr/bin
#						/opt/homebrew/opt/arm-none-eabi-gcc@9/bin
#					)


					# ========================================
					# 補完設定（zstyle）
					# ========================================
#					zstyle ':completion:*:default' list-colors ""	# 補完候補に色を付ける(""：空文字列はデフォルト値)。
#					zstyle ':completion:*' format '%B%d%b'			# 補完方法毎にグループ化する。
#					zstyle ':completion:*' group-name ''			#	補完方法の表示方法
#																	#		%B...%b: 「...」を太字にする。
#																	#		%d: 補完方法のラベル
#					zstyle ':completion:*:default' menu select=2	# 補完侯補をメニューから選択する(select=2：補完候補を一覧から選択する(なければ即選択))。
#					zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z} r:|[._-]=*'	# 補完候補がなければより曖昧に候補を探す。
#																	#	m:{a-z}={A-Z}：小文字を大文字に変えたものでも補完する。
#																	#	r:|[._-]=*：3種類記号(.・_・-)の前にワイルドカード(*)があるものとして補完する。
#					zstyle ':completion:*' completer _oldlist _complete _match _history _ignored _approximate _prefix	# 補完方法の設定。指定した順番に実行する。
#																	#	_oldlist：前回の補完結果を再利用する。
#																	#	_complete：補完する。
#																	#	_match：globを展開しないで候補の一覧から補完する。
#																	#	_history：ヒストリのコマンドも補完候補とする。
#																	#	_ignored：補完候補にださないと指定したものも補完候補とする。
#																	#	_approximate：似ている補完候補も補完候補とする。
#																	#	_prefix：カーソル以降を無視してカーソル位置までで補完する。
#					zstyle ':completion:*' use-cache yes			# 補完候補をキャッシュする。
#					zstyle ':completion:*' verbose yes				# 詳細情報利用。
#					zstyle ':completion:sudo:*' environ PATH="$SUDO_PATH:$PATH"		# sudo時にはsudo用のパス利用。


					# ========================================
					# ディレクトリ移動
					# ========================================
#					cdpath=(~)									# ディレクトリ移動に失敗した場合、移動可能なPathを表示。
#					chpwd_functions=($chpwd_functions dirs)		# ディレクトリ変更後、ディレクトリスタックを表示。
#					unsetopt nomatch							# グロブ利用時に存在しない場合の挙動をbashに寄せる。


					# ========================================
					# キーバインド・単語区切り
					# ========================================
#					WORDCHARS=''${WORDCHARS:s,/,,}				# /記号も単語区切りとみなす。


					# ========================================
					# プロンプト(Gitでのブランチ情報を表示するための前段階)。
					# ========================================
#					autoload -Uz vcs_info
#					precmd_vcs_info() { vcs_info }
#					precmd_functions+=( precmd_vcs_info )
#					setopt prompt_subst
#					zstyle ':vcs_info:git:*' formats '%F{yellow}%r%f%F{red}@%f%F{green}%b%f '
#					# 以下、2種類の表記を行う(zsh限定)。
#					#	gitブランチ設定あり：リポジトリ名@ブランチ名 カレントディレクトリ
#					#	gitブランチ設定なし：カレントディレクトリ
#					export PS1="[\$vcs_info_msg_0_%1~%f] $ "
#							# gitリポジトリの場合は、""で、それ以外はカレントディレクトリのみ表示する。
#					#	末尾%#	root時表記：#	それ以外表記：%	←☆そもそもMacで切り替えることがないため、常時$記号を用いることにした。


					# ========================================
					# 言語環境
					# ========================================
#					# Ruby	←☆nix環境があるのに、必要なのか？
#					if command -v rbenv >/dev/null 2>&1; then
#						eval "$(rbenv init - zsh)"
#					fi
#
#					# Python	←☆nix環境があるのに、必要なのか？
#					export PATH="$HOME/.local/bin:$PATH"
#					export PATH="$(brew --prefix)/opt/python/libexec/bin:$PATH"
#
#					# Go(goenv)	←☆nix環境があるのに、必要なのか？
#					export GOENV_ROOT="$HOME/.goenv"
#					if [ -f "$GOENV_ROOT" ]; then
#						export PATH="$GOENV_ROOT/bin:$PATH"
#						eval "$(goenv init -)"
#						export PATH="$GOROOT/bin:$PATH"
#					else
#						unset GOENV_ROOT
#					fi
#
#					# Go(標準bin)	←☆nix環境があるのに、必要なのか？
#					export GOBINPATH="$HOME/go/bin"
#					if [ -d "$GOBINPATH" ]; then
#						export PATH="$GOBINPATH:$PATH"
#					fi
#
#					# Perl(perlbrew)	←☆nix環境があるのに、必要なのか？
#					if [ -e ~/perl5/perlbrew/etc/bashrc ]; then
#						source ~/perl5/perlbrew/etc/bashrc
#					fi
		'';
	};
*/

	environment.shellAliases = {
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-environment.shellAliases
		# もしかして、シェル全般で使えるようにしなければ、使うときにエラーが発生する？
		h = "history -i -25 ";
#		ll = "ls -Flt";
		ll = "ls -hGFlt ";
		bash = "/usr/local/bin/bash -l ";
		tarview = "tar tvf ";
		tarball = "tar -czvf ";	# 圧縮：ファイルのアーカイブを作成しgzip形式で圧縮する(拡張子は*.tgzを指定する)。
		unball = "tar -xzvf ";	# 展開：gzipファイルを解凍する。
		gitll = "git log -25 --graph --oneline --first-parent ";
		tree = "tree -N ";
		visudo = "sudo visudo ";
		df = "df -Hi ";
		grep = "grep --color=always -EHin ";
#		grep = "grep --binary-files=without-match --directories=recurse --exclude='*.tmp'";	←☆廃止されたGREP_OPTIONSでの代替。
#		python = "python3 ";
		dirs = "dirs -l -v ";
		telnet = "telnet -L ";	# telnet先のOSに日本語入力するための設定(そもそもこんなコマンドを使うな)。
	};


	# ハードディスクがスリープするまでのアイドル時間(分単位)。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-power.sleep.harddisk
#err	power.sleep.harddisk = 480;

	# 起動チャイムを無効。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.startup.chime
	system.startup.chime = false;

	# アプリケーションファイアウォールを有効。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-networking.applicationFirewall.enable
	networking.applicationFirewall.enable = true;

	# ステルスモードを有効。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-networking.applicationFirewall.enableStealthMode
	networking.applicationFirewall.enableStealthMode = true;

	# === DNS ===
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-networking.localHostName:~:text=networking.computerName
	networking.computerName = "asakunotomohiroMacBook-Pro";	#	←☆名前設定。
	networking.hostName = "MacBookPro2026";	#	←☆名前設定。
	networking.localHostName = "asakunotomohiroLocalMacBook-Pro";	#	←☆名前設定。

	# 時刻と日付を表示するときに使用するタイムゾーン。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-time.timeZone
	#	https://en.wikipedia.org/wiki/List_of_tz_database_time_zones
	time.timeZone = "Asia/Tokyo";



	system.keyboard = {
		# 下記のCapsLockをControlに差し替えるための準備。
		enableKeyMapping = true;

		# Caps Lock キーを Control に再マップ
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.keyboard.remapCapsLockToControl
#		system.keyboard.remapCapsLockToControl = true;
		remapCapsLockToControl = true;

		# 適切なコマンド キーと適切なオプション キーを交換(デフォルト：false)。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.keyboard.swapRightCommandAndRightOption
		#system.keyboard.swapRightCommandAndRightOption
	};



	# 以下、キーボードのショートカット割り当てを変更する(しかし、反映されない)。
#	system.activationScripts.keyboardShortcuts.text = ''
#		USERS=(
#			"/Users/asakunotomohiro"
#			"/Users/mascot"
#		)
#
#		for HOME in "''${USERS[@]}"; do
#			if [ -d "$HOME" ]; then
#				sudo -u "$(basename "$HOME")" \
#				defaults import com.apple.symbolichotkeys \
#				${../resources/symbolichotkeys.plist}
#
#				sudo -u "$(basename "$HOME")" \
#				defaults read com.apple.symbolichotkeys >/dev/null
#
#				sudo -u "$(basename "$HOME")" \
#				/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u
#			fi
#		done
#	'';



	# カーソルのサイズを設定(デフォルト1)。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.universalaccess.mouseDriverCursorSize
#err	system.defaults.universalaccess.mouseDriverCursorSize = 3;
#err	universalaccess.mouseDriverCursorSize = 3;
#err	system.activationScripts.cursorSize.text = ''
#err		defaults write com.apple.universalaccess mouseDriverCursorSize -int 3
#err	'';
	# アクセシビリティは、rootから変更できない設定(個人ユーザで個別設定を行うこと)。
#	system.activationScripts.cursorSize.text = ''
#		defaults write com.apple.universalaccess mouseDriverCursorSize -int 3
#	'';


	system.activationScripts = {
		# --- === ディレクトリ作成 === ---
#		createDirs.text = ''
#			mkdir -p "~/Documents/screenshots"	←☆ユーザ権限での実行であるため、チルダ記号が展開されない。
#		'';



		# トラックパッドのタップ動作を設定(デフォルト：タップしてクリック)。
		tapBehavior.text = ''
			defaults write NSGlobalDomain com.apple.mouse.tapBehavior -int 0
		'';



		# --- 【Game Center設定】 ---
		# Game Centerを無効化
		gameCenter.text = ''
			launchctl unload -w /System/Library/LaunchAgents/com.apple.gamed.plist 2>/dev/null || true
		'';


		# 電源管理設定(PMSet)
		#	https://ss64.com/mac/pmset.html
		powerSettings.text = ''
			/usr/bin/pmset -b displaysleep 20	# バッテリ駆動時。
			/usr/bin/pmset -c displaysleep 60	# 電源接続時。	←☆どれも有効化にできない。
		'';



		# 各プレーンファイルをNeoVimエディタで開く紐付け処理。
#			```terminal
#			$ mdls -name kMDItemCFBundleIdentifier /Applications/goneovim.app
#			kMDItemCFBundleIdentifier = "com.goneovim.goneovim"
#			$ defaults read com.goneovim.goneovim	←☆設定の取得。
#			2026-07-06 16:31:55.703 defaults[2747:15794548]
#			Domain com.goneovim.goneovim does not exist
#			$
#			```
		defaultApps.text = ''
			# Vimがインストールされているか確認
			if [ -d "/Applications/goneovim.app" ]; then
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
	};



	# --- === tmux設定 === ---
	# tmuxを設定。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-programs.tmux.enable
	programs.tmux.enable = true;

	# コピーモードとtmuxペインのナビゲーションにvimタイルのキーバインドを有効。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-programs.tmux.enableVim
	programs.tmux.enableVim = true;



	programs.vim = {
		# --- === vim設定 === ---
		# vimを設定。

		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-programs.vim.enable
		enable = true;

		# vim の適切な構成オプションを有効
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-programs.vim.enableSensible
		#programs.vim.enableSensible = true;

		# vim_configurable に使用する VAM プラグイン辞書。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-programs.vim.plugins
		#programs.vim.plugins = true;

		# vim_configurable に使用する追加の vimrcConfig。
		#programs.vim.vimConfig = "";
	};


	environment.systemPackages = with pkgs; [
		neovim
	];



	system.defaults = {

		# スクリーンキャプチャの保存先
		#	※事前にディレクトリを作成しておく必要がある(ない場合、デスクトップにスクリーンショットが配置される)。
		screencapture.location = "~/Documents/screenShots";

		# スクリーンキャプチャの形式
		#	利用可能な値: png, jpg, gif, tiff, pdf
		screencapture.type = "png";

		# スクリーンショットに影を付けない
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.screencapture.disable-shadow
		screencapture.disable-shadow = true;

		# --- 【Wi-Fi設定】 ---

		# --- 【Bluetooth設定】 ---

		# --- 【ネットワーク設定】 ---

		# MacOSのソフトウェアアップデートを自動的にインストールしない(デフォルト：false)。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.SoftwareUpdate.AutomaticallyInstallMacOSUpdates
#	SoftwareUpdate.AutomaticallyInstallMacOSUpdates = false;



		# --- 【Dock設定】 ---
		# ドック内のアイコンのサイズ(デフォルト：64)。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.dock.tilesize
#	dock.tilesize = 74;	デカすぎだった。
		dock.tilesize = 57;	# まだでかいか？

		#	https://daiderd.com/nix-darwin/manual/index.html#opt-system.defaults.dock.persistent-apps
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.dock.persistent-apps
		# 以下、インストールされていなくても枠を用意するようで、とりあえず設定する(当然クリックしても何も起動しない)。
		dock.persistent-apps = [
#err?			"/System/Applications/Finder.app"	←☆自動配置される場所であるため、手動配置は不要。
			"/System/Applications/Utilities/Terminal.app"
			"/Applications/Safari.app"	# ブラウザ。
			#"/System/Cryptexes/App/System/Applications/Safari.app"	←☆正式Path。
			"/Applications/LibreWolf.app"	# ブラウザ。
			"/Applications/Vivaldi.app"	# ブラウザ。
			"/Applications/Mullvad Browser.app"	# ブラウザ。
			"/Applications/DuckDuckGo.app"	# ブラウザ。
			"/Applications/Firefox.app"	# ブラウザ。
			"/Applications/Brave Browser.app"	# ブラウザ。
			"/Applications/Slack.app"	# チャットアプリ。
			"/Applications/Thunderbird.app"	# メールクライアントアプリ。
			"/Applications/MacVim.app"	# エディタ。
		];

		# 最近の使用状況に基づいてスペースを自動的に再配置しない。	←☆どういう意味？
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.dock.mru-spaces
		dock.mru-spaces = false;

		# 最近使ったアプリケーションをDockに表示しない
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.dock.show-recents
		dock.show-recents = false;

		# Dockを自動的に隠さない。
		dock.autohide = false;

		# --- ホットコーナ ---
		# 左下(Bottom Left)のコーナーをロック画面(13)に設定
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.dock.wvous-bl-corner
		dock.wvous-bl-corner = 13;
		#system.defaults.dock.w-bl-tr-modifier = 0;  # 修飾キーなし

		dock.wvous-br-corner = 1;
		dock.wvous-tl-corner = 1;
		dock.wvous-tr-corner = 1;



		# 壁紙をクリックするとデスクトップが表示されない。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.WindowManager.EnableStandardClickToShowDesktop
		WindowManager.EnableStandardClickToShowDesktop = false;


		# --- 【メニューバ設定】 ---
		menuExtraClock.IsAnalog = false;

		# ステータスアイコンの周りにパディングを設定
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.NSStatusItemSelectionPadding
		#system.defaults.NSGlobalDomain.NSStatusItemSelectionPadding

		# ステータスアイコン間の間隔を設定
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.NSStatusItemSpacing
		#system.defaults.NSGlobalDomain.NSStatusItemSpacing

		# 24時間表記の時計に設定。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.menuExtraClock.Show24Hour
		menuExtraClock.Show24Hour = true;
		# 有効にすると、時計のインジケータ(デフォルトではコロン)が1秒ごとに点滅(デフォルト：毎秒コロン点滅なし)。
		menuExtraClock.ShowSeconds = false;
		#system.defaults.menuExtraClock.FlashDateSeparators = false;

		# バッテリー残量をパーセント表示(デフォルト：非表示)。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.controlcenter.BatteryShowPercentage
		# ※macOS Sonoma以降は別途設定が必要な場合あり。
		controlcenter.BatteryShowPercentage = true;	# 表示する。

		# Bluetoothコントロールを表示
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.controlcenter.Bluetooth
		controlcenter.Bluetooth = true;	# なんで表示しないの？


		# --- 【一般設定】 ---
		# --- === 言語と地域設定 === ---
		# 摂氏(℃)設定。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.AppleTemperatureUnit
		NSGlobalDomain.AppleTemperatureUnit = "Celsius";

		# 測定単位としてセンチメートルかインチを選ぶ。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.AppleMeasurementUnits
		NSGlobalDomain.AppleMeasurementUnits = "Centimeters";

		# メートル法を使用
		#古い設定方法であるため、コメントアウト	system.defaults.NSGlobalDomain.AppleMetricUnits = true;


		# カレンダーで週を開始する日を設定(日曜日)。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.iCal._first_day_of_week_
		iCal."first day of week" = "Sunday";


		# 月の日を表示。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.menuExtraClock.ShowDayOfMonth
		menuExtraClock.ShowDayOfMonth = true;

		# 曜日を表示。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.menuExtraClock.ShowDayOfWeek
		menuExtraClock.ShowDayOfWeek = true;



		# --- 【外観設定】 ---
		# --- スクロールバー設定 ---
		# スクロールバーの表示設定
		# "Automatic" | "WhenScrolling" | "Always"
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.AppleShowScrollBars
		NSGlobalDomain.AppleShowScrollBars = "Always";
		
		# スクロールバーをクリックした時の動作
		# "JumpToNextPage" | "JumpToHere"
		# JumpToHere = クリックした部分へジャンプ
		NSGlobalDomain.NSScrollAnimationEnabled = false;
		#上とどっちがいいのか？	system.defaults.NSGlobalDomain.AppleScrollerPagingBehavior = true;
		# ※スクロールバーのクリック動作は現在のnix-darwinでは直接指定できない場合があるため、defaultsコマンドで設定が必要な可能性あり。
		# スクロールバーのクリック動作を「クリックした部分へジャンプ」に設定
		#system.activationScripts.scrollbarSettings.text = ''
		#	defaults write -g AppleScrollerPagingBehavior -bool true
		#'';



		# --- 【ロック画面設定】 ---
		# === バッテリー駆動時のディスプレイオフ ===
		# バッテリー駆動時にディスプレイをオフにするまでの時間(秒)
		#	18分 = 1080秒
		# ※実際には以下の設定で管理される場合が多い
		# system.defaults.actionBattery = {
		#   displaysSleep = 18;  # 分単位
		# };


		# === 電源アダプタ接続時のディスプレイオフ ===
		#	56分 = 3360秒
		# ※同様に以下で管理される場合が多い
		# system.defaults.actionAC = {
		#   displaysSleep = 56;  # 分単位
		# };

		# 電源管理設定(PMSet)	←☆上記が駄目だった場合、こっちを使う。
		#	https://ss64.com/mac/pmset.html
#	system.activationScripts.powerSettings.text = ''
#		# バッテリー駆動時: ディスプレイオフまで18分
#		sudo pmset -b displaysleep 18
#		# 電源アダプタ接続時: ディスプレイオフまで56分
#		sudo pmset -c displaysleep 56
#	'';
#err	system.activationScripts.powerSettings.text = ''
#err		/usr/bin/pmset -b displaysleep 18
#err		/usr/bin/pmset -c displaysleep 56
#err	'';



		# === スクリーンセーバー開始後のパスワード要求までの遅延 ===
		# ディスプレイオフ後の指定時間後にパスワードを要求。
		#	単位は秒
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.screensaver.askForPassword
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.screensaver.askForPasswordDelay
		screensaver.askForPassword = true;
		screensaver.askForPasswordDelay = 5;

		# === ログインウィンドウにユーザのリストを表示 ===
		# ユーザが">console"と入力してコンソールにアクセスする機能を無効。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.loginwindow.DisableConsoleAccess
		loginwindow.DisableConsoleAccess = true;
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.loginwindow.SHOWFULLNAME
		loginwindow.SHOWFULLNAME = false;

		# === スリープ・再起動・システム終了ボタンを表示 ===
		# 以下、デフォルトのまま。
#	system.defaults.loginwindow.PowerOffDisabledWhileLoggedIn = false;
#	system.defaults.loginwindow.RestartDisabled = false;
#	system.defaults.loginwindow.ShutdownDisabled = false;
#	system.defaults.loginwindow.SleepDisabled = false;



		# --- 【ユーザとグループ設定】 ---
		# === ゲストログインを無効化 ===
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.loginwindow.GuestEnabled
		#	※セキュリティの問題で、ゲストログインを不可にする。
		loginwindow.GuestEnabled = false;



		# --- 【iCloud設定】 ---
		# デフォルトで新しいドキュメントをiCloudに保存しない。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.NSDocumentSaveNewDocumentsToCloud
		NSGlobalDomain.NSDocumentSaveNewDocumentsToCloud = false;


		# --- 【キーボード設定】 ---

		# キーリピート開始までの遅延(短い = 早い)
		#	15 = 標準より少し早い
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.InitialKeyRepeat
		#system.defaults.NSGlobalDomain.InitialKeyRepeat = 25;
		# キーリピート速度(速い = 小さい値)
		#	2 = 最速に近い
		#system.defaults.NSGlobalDomain.KeyRepeat = 7;
#		NSGlobalDomain.KeyRepeat = 25;
		NSGlobalDomain.KeyRepeat = 7;

		# 自動大文字開始を無効化
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.NSAutomaticCapitalizationEnabled
		NSGlobalDomain.NSAutomaticCapitalizationEnabled = false;

		# 自動スペル修正を無効化
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.NSAutomaticSpellingCorrectionEnabled
		NSGlobalDomain.NSAutomaticSpellingCorrectionEnabled = false;

		# スマートダッシュ置換を無効化
		NSGlobalDomain.NSAutomaticDashSubstitutionEnabled = false;

		# インライン予測テキストを無効化
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.NSAutomaticInlinePredictionEnabled
		NSGlobalDomain.NSAutomaticInlinePredictionEnabled = false;

		# スマートなピリオド置換を無効化
		NSGlobalDomain.NSAutomaticPeriodSubstitutionEnabled = false;

		# スマート引用符を無効化
		NSGlobalDomain.NSAutomaticQuoteSubstitutionEnabled = false;
		#	現行OSでは有効化していると思うが、とりあえず無効化で設定してみる。

		# Fnキーの動作を変更(ファンクションキー扱いしない動作)
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain._com.apple.keyboard.fnState_
		NSGlobalDomain."com.apple.keyboard.fnState" = false;

		# キーボードナビゲーションを有効化(画面操作をTabキーから移動可能になる)。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.AppleKeyboardUIMode
		NSGlobalDomain.AppleKeyboardUIMode = 2;

		# 押し続け機能を有効(デフォルト：有効)
		#system.defaults.NSGlobalDomain.ApplePressAndHoldEnabled = true;
#		NSGlobalDomain.ApplePressAndHoldEnabled = true;
		NSGlobalDomain.ApplePressAndHoldEnabled = false;


		# --- 【マウス設定】 ---
		# マウスの追跡速度を設定(デフォルト-1.0)。
		#	https://support.apple.com/ja-jp/guide/mac-help/mh29222/26/mac/26
		#	詳細設定-オプション-ポインタを加速
		#system.defaults.".GlobalPreferences"."com.apple.mouse.scaling" = 
#		".GlobalPreferences"."com.apple.mouse.scaling" = 2.5;
		CustomUserPreferences = {
			".GlobalPreferences" = {
				"com.apple.mouse.scaling" = 2.5;
			};
		};


		# --- 【トラックパッド設定】 ---
		# ---> ポイントとクリック <---
		# 軌道の速さ(0〜3の値)
		NSGlobalDomain."com.apple.trackpad.scaling" = 1.5;


		# 副ボタンのクリックを有効化(2本指のタップ/クリック)
		trackpad.TrackpadRightClick = true;


		# “OneButton”: タップは左クリックです。 “TwoButton”: 左を許可- そして右クリック。
		#system.defaults.magicmouse.MouseButtonMode

		# サイレントクリックを有効にするには0・無効1(デフォルト：1)。
		#system.defaults.trackpad.ActuationStrength = 0;

		# タップでクリックを有効化
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.trackpad.Clicking
		#system.defaults.trackpad.Clicking = true;
		# タップを無効のまま。
		trackpad.Clicking = false;	# 無効化。

		# ---> スクロールとズーム <---
		# スクロールの方向(ナチュラルスクロール)
		NSGlobalDomain."com.apple.swipescrolldirection" = true;

		# ズームインとズームアウトのために2本指のピンチジェスチャを有効。
		#system.defaults.trackpad.TrackpadPinch = true;

		# 2本の指でダブルタップするときにスマートズームを有効(デフォルト：無効false)。
		#system.defaults.trackpad.TrackpadTwoFingerDoubleTapGesture = true;

		# 2本指回転ジェスチャーを有効(デフォルト：無効false)。
		trackpad.TrackpadRotate = true;

		# ---> その他のジェスチャ <---

		# 右端から2本指でスワイプするジェスチャーを有効(デフォルト：無効0)
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.trackpad.TrackpadTwoFingerFromRightEdgeSwipeGesture
		trackpad.TrackpadTwoFingerFromRightEdgeSwipeGesture = 3;

		# トラックパッドジェスチャ(3本指または4本指の垂直スワイプ)を有効にしてミッションコントロールを表示する。
		dock.showMissionControlGestureEnabled = true;

		# 3本指の水平スワイプジェスチャを有効(デフォルト：2)。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.trackpad.TrackpadThreeFingerHorizSwipeGesture
		#system.defaults.trackpad.TrackpadThreeFingerHorizSwipeGesture = 2;

		# 3本指のタップジェスチャを有効(デフォルト：2)。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.trackpad.TrackpadThreeFingerTapGesture
		#system.defaults.trackpad.TrackpadThreeFingerTapGesture = 2;



		# --- 【Finder設定】 ---
		# ファインダー サイドバー アイコンのサイズを設定(1小・2中・3大)デフォルト3。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.NSTableViewDefaultSizeMode
		#system.defaults.NSGlobalDomain.NSTableViewDefaultSizeMode = 2;

		# 保存パネル(保存ダイアログボックス)を常に展開状態で開く
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.NSNavPanelExpandedStateForSaveMode2
		NSGlobalDomain.NSNavPanelExpandedStateForSaveMode2 = true;

		# デフォルトで展開された印刷パネルを使用するかどうか(デフォルト：false)。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.PMPrintingExpandedStateForPrint2
		#system.defaults.NSGlobalDomain.PMPrintingExpandedStateForPrint2

		# すべてのファイル拡張子を表示
		#system.defaults.finder.AppleShowAllExtensions = true;
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.AppleShowAllExtensions
		# Finderを含むそれ以外以外(システム全体のデフォルト値)も制御。
		NSGlobalDomain.AppleShowAllExtensions = true;

		# ファイルのファイル拡張子を変更するときに警告を表示しない。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.finder.FXEnableExtensionChangeWarning
		finder.FXEnableExtensionChangeWarning = false;

		# 隠しファイルを表示
		finder.AppleShowAllFiles = true;
		#system.defaults.NSGlobalDomain.AppleShowAllFiles = true;	# システム全体のデフォルト値

		# ファインダーウィンドウにPathバーを表示。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.finder.ShowPathbar
		finder.ShowPathbar = true;


		# ファインダーウィンドウの下部に、ステータスバーを表示。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.finder.ShowStatusBar
		finder.ShowStatusBar = true;


		# 新規Finderウィンドウで表示する場所(デスクトップフォルダ)。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.finder.NewWindowTarget
#	finder.NewWindowTarget = "Home";
		finder.NewWindowTarget = "Desktop";


		# ファイル検索時のデフォルト範囲(現在のフォルダ)
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.finder.FXDefaultSearchScope
		finder.FXDefaultSearchScope = "SCcf";

		# リスト表示をデフォルトにする
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.finder.FXEnableExtensionChangeWarning
		finder.FXPreferredViewStyle = "Nlsv";

		# ゴミ箱を空にする前の警告を無効化
		#system.defaults.finder.WarnOnEmptyTrash = false;

		# デスクトップにアイコンを表示しない
		# system.defaults.finder.CreateDesktop = false;

		# デスクトップにハードディスクを表示(デフォルト：非表示)。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.finder.ShowHardDrivesOnDesktop
		#system.defaults.finder.ShowHardDrivesOnDesktop = true;

		# 接続されているサーバーをデスクトップに表示。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.finder.ShowMountedServersOnDesktop
		finder.ShowMountedServersOnDesktop = true;

	};
}
