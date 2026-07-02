{ ... }:

{
	# === Nix基本設定 ===
	nix.enable = false;
	nix.settings.experimental-features = [
		"nix-command"
		"flakes"
	];
	# 利用するシェルを指定する。
	# programs.fish.enable = true;
#	programs.zsh.enable = true;
	programs.zsh = {
		enable = true;
		enableCompletion = true;
	};

	system.stateVersion = 6;
	nixpkgs.hostPlatform = "aarch64-darwin";



	environment.shellAliases = {
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-environment.shellAliases
		ll = "ls -Flt";
	};

	#environment.systemPackages = [
	#	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-environment.systemPackages
	#	pkgs.firefox
	#	pkgs.thunderbird
	#];

	# スクリーンキャプチャの保存先
	system.defaults.screencapture.location = "~/Documents/Screenshots";

	# スクリーンキャプチャの形式
	system.defaults.screencapture.type = "png";
	# 利用可能な値: png, jpg, gif, tiff, pdf

	# スクリーンショットに影を付けない
	system.defaults.screencapture.disable-shadow = true;

	# === DNS ===
	# networking.computerName = "asakunotomohiroMacBook";
	# networking.hostName = "asakunotomohiroMacBook";

	# MacOSのソフトウェアアップデートを自動的にインストールしない。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.SoftwareUpdate.AutomaticallyInstallMacOSUpdates
#err	system.defaults.softwareupdate.AutomaticallyInstallMacOSUpdates = false;



	# --- 【Dock設定】 ---
	system.defaults.dock.tilesize = 36;	# サイズ。

	#	https://daiderd.com/nix-darwin/manual/index.html#opt-system.defaults.dock.persistent-apps
	# 以下、インストールされていなくても枠を用意するようで、とりあえず設定する(当然クリックしても何も起動しない)。
	system.defaults.dock.persistent-apps = [
		"/System/Applications/Utilities/Terminal.app"
		"/Applications/LibreWolf.app"
		"/Applications/Vivaldi.app"
		"/Applications/Mullvad Browser.app"
		"/Applications/DuckDuckGo.app"
		"/Applications/Firefox.app"
		"/Applications/Brave Browser.app"
		"/Applications/ProtonVPN.app"
		"/Applications/Slack.app"
		"/Applications/Thunderbird.app"
		"/Applications/MacVim.app"
	];

	# 最近の使用状況に基づいてスペースを自動的に再配置しない。	←☆どういう意味？
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.dock.mru-spaces
	system.defaults.dock.mru-spaces = false;

	# 最近使ったアプリケーションをDockに表示しない
	system.defaults.dock.show-recents = false;

	# Dockを自動的に隠さない。
	system.defaults.dock.autohide = false;

	# --- ホットコーナ ---
	# 左下(Bottom Left)のコーナーをロック画面(13)に設定
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.dock.wvous-bl-corner
	system.defaults.dock.wvous-bl-corner = 13;
	#system.defaults.dock.w-bl-tr-modifier = 0;  # 修飾キーなし


	# --- 【メニューバ設定】 ---
	system.defaults.menuExtraClock.ShowSeconds = false;
	system.defaults.menuExtraClock.ShowDayOfMonth = true;
	system.defaults.menuExtraClock.IsAnalog = false;

	# 24時間表記の時計に設定。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.menuExtraClock.FlashDateSeparators
	system.defaults.menuExtraClock.Show24Hour = true;

	# 曜日表記の時計に設定。
	system.defaults.menuExtraClock.ShowDayOfWeek = true;

	# バッテリー残量をパーセント表示
	# ※macOS Sonoma以降は別途設定が必要な場合あり
	system.defaults.menuExtraClock.FlashDateSeparators = false;



	# --- 【外観設定】 ---
	# --- スクロールバー設定 ---
	# スクロールバーの表示設定
	# "Automatic" | "WhenScrolling" | "Always"
	system.defaults.NSGlobalDomain.AppleShowScrollBars = "Always";
	
	# スクロールバーをクリックした時の動作
	# "JumpToNextPage" | "JumpToHere"
	# JumpToHere = クリックした部分へジャンプ
	system.defaults.NSGlobalDomain.NSScrollAnimationEnabled = true;
	# ※スクロールバーのクリック動作は現在のnix-darwinでは直接指定できない場合があるため、defaultsコマンドで設定が必要な可能性あり。
	# スクロールバーのクリック動作を「クリックした部分へジャンプ」に設定
	#system.activationScripts.scrollbarSettings.text = ''
	#  defaults write -g AppleScrollerPagingBehavior -bool true
	#'';



	# --- 【ロック画面設定】 ---
	# === バッテリー駆動時のディスプレイオフ ===
	# バッテリー駆動時にディスプレイをオフにするまでの時間(秒)
	#	18分 = 1080秒
#err	system.defaults.dock.battery-displays-sleep = 1080;
	# ※実際には以下の設定で管理される場合が多い
	# system.defaults.actionBattery = {
	#   displaysSleep = 18;  # 分単位
	# };

	# === 電源アダプタ接続時のディスプレイオフ ===
	#	56分 = 3360秒
#err	system.defaults.dock.ac-displays-sleep = 3360;
	# ※同様に以下で管理される場合が多い
	# system.defaults.actionAC = {
	#   displaysSleep = 56;  # 分単位
	# };

	# 電源管理設定(PMSet)	←☆上記が駄目だった場合、こっちを使う。
	#	https://ss64.com/mac/pmset.html
	system.activationScripts.powerSettings.text = ''
	  # バッテリー駆動時: ディスプレイオフまで18分
	  sudo pmset -b displaysleep 18
	  # 電源アダプタ接続時: ディスプレイオフまで56分
	  sudo pmset -c displaysleep 56
	  # ディスプレイオフ後に即座にパスワードを要求（5秒後）
	  # 以下は screensaver の設定で行う
	'';
	
	# === スクリーンセーバー開始後のパスワード要求までの遅延 ===
	#	単位は秒
	system.defaults.screensaver.askForPassword = true;
	system.defaults.screensaver.askForPasswordDelay = 5;

	# === ログインウィンドウにユーザのリストを表示 ===
	# ユーザが">console"と入力してコンソールにアクセスする機能を無効。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.loginwindow.DisableConsoleAccess
	system.defaults.loginwindow.DisableConsoleAccess = true;
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.loginwindow.SHOWFULLNAME
	system.defaults.loginwindow.SHOWFULLNAME = false;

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
	system.defaults.loginwindow.GuestEnabled = false;



	# --- 【Game Center設定】 ---
	# Game Centerを無効化
	system.activationScripts.gameCenter.text = ''
	  launchctl unload -w /System/Library/LaunchAgents/com.apple.gamed.plist 2>/dev/null || true
	'';



	# --- 【iCloud設定】 ---
	# デフォルトで新しいドキュメントをiCloudに保存しない。
	system.defaults.NSGlobalDomain.NSDocumentSaveNewDocumentsToCloud = false;


	# --- 【キーボード設定】 ---
	# キーリピート速度(速い = 小さい値)
	#	2 = 最速に近い
	system.defaults.NSGlobalDomain.KeyRepeat = 7;
	
	# キーリピート開始までの遅延(短い = 早い)
	#	15 = 標準より少し早い
	system.defaults.NSGlobalDomain.InitialKeyRepeat = 25;
	
	# 自動大文字開始を無効化
	system.defaults.NSGlobalDomain.NSAutomaticCapitalizationEnabled = false;
	
	# 自動スペル修正を無効化
	system.defaults.NSGlobalDomain.NSAutomaticSpellingCorrectionEnabled = false;

	# スマートダッシュを無効化
#err	system.defaults.NSGlobalDomain.NSSmartQuotes = false;

	# インライン予測テキストを無効化
	system.defaults.NSGlobalDomain.NSAutomaticInlinePredictionEnabled = false;

	# スマートな期間置換を無効化
	system.defaults.NSGlobalDomain.NSAutomaticPeriodSubstitutionEnabled = false;
	#	期間置換って何？

	# スマート引用符を無効化
#err	system.defaults.NSGlobalDomain.NSSmartDashes = false;
	#	現行OSでは有効化していると思うが、とりあえず無効化で設定してみる。
	
	# Fnキーの動作を変更(ファンクションキー扱いしない動作)
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain._com.apple.keyboard.fnState_
	system.defaults.NSGlobalDomain."com.apple.keyboard.fnState" = false;



	# --- 【マウス設定】 ---
	# マウスの追跡速度を設定(デフォルト-1.0)。
	#system.defaults.".GlobalPreferences"."com.apple.mouse.scaling" = 

	# カーソルのサイズを設定(デフォルト1)。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.universalaccess.mouseDriverCursorSize
#err	system.defaults.universalaccess.mouseDriverCursorSize = 3;



	# --- 【トラックパッド設定】 ---
	# ---> ポイントとクリック <---
	# 軌道の速さ(0〜3の値)
	system.defaults.NSGlobalDomain."com.apple.trackpad.scaling" = 1.5;


	# 副ボタンのクリックを有効化(2本指のタップ/クリック)
	system.defaults.trackpad.TrackpadRightClick = true;

	# トラックパッドのタップ動作を設定(デフォルト：タップしてクリック)。
#err	system.defaults.NSGlobalDomain."com.apple.mouse.tapBehavior" = false;

	# “OneButton”: タップは左クリックです。 “TwoButton”: 左を許可- そして右クリック。
	#system.defaults.magicmouse.MouseButtonMode

	# サイレントクリックを有効にするには0・無効1(デフォルト：1)。
	#system.defaults.trackpad.ActuationStrength = 0;

	# タップでクリックを有効化
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.trackpad.Clicking
	#system.defaults.trackpad.Clicking = true;
	# タップを無効のまま。
	system.defaults.trackpad.Clicking = false;	# 無効化。

	# ---> スクロールとズーム <---
	# スクロールの方向(ナチュラルスクロール)
	system.defaults.NSGlobalDomain."com.apple.swipescrolldirection" = true;

	# ズームインとズームアウトのために2本指のピンチジェスチャを有効。
	#system.defaults.trackpad.TrackpadPinch = true;

	# 2本の指でダブルタップするときにスマートズームを有効(デフォルト：無効false)。
	#system.defaults.trackpad.TrackpadTwoFingerDoubleTapGesture = true;

	# 2本指回転ジェスチャーを有効(デフォルト：無効false)。
	system.defaults.trackpad.TrackpadRotate = true;

	# ---> その他のジェスチャ <---

	# 右端から2本指でスワイプするジェスチャーを有効(デフォルト：無効0)
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.trackpad.TrackpadTwoFingerFromRightEdgeSwipeGesture
	system.defaults.trackpad.TrackpadTwoFingerFromRightEdgeSwipeGesture = 3;

	# トラックパッドジェスチャ(3本指または4本指の垂直スワイプ)を有効にしてミッションコントロールを表示する。
	system.defaults.dock.showMissionControlGestureEnabled = true;

	# 3本指の水平スワイプジェスチャを有効(デフォルト：2)。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.trackpad.TrackpadThreeFingerHorizSwipeGesture
	#system.defaults.trackpad.TrackpadThreeFingerHorizSwipeGesture = 2;

	# 3本指のタップジェスチャを有効(デフォルト：2)。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.trackpad.TrackpadThreeFingerTapGesture
	#system.defaults.trackpad.TrackpadThreeFingerTapGesture = 2;



	# --- 【Finder設定】 ---
	# すべてのファイル拡張子を表示
	system.defaults.finder.AppleShowAllExtensions = true;

	# 隠しファイルを表示
	system.defaults.finder.AppleShowAllFiles = true;

	# パスバーを表示
	system.defaults.finder.ShowPathbar = true;

	# ステータスバーを表示
	system.defaults.finder.ShowStatusBar = true;

	# 新規Finderウィンドウで表示する場所(デスクトップフォルダ)
	system.defaults.finder.NewWindowTarget = "Home";

	# ファイル検索時のデフォルト範囲(現在のフォルダ)
	system.defaults.finder.FXDefaultSearchScope = "SCcf";

	# リスト表示をデフォルトにする
	system.defaults.finder.FXPreferredViewStyle = "Nlsv";

	# ゴミ箱を空にする前の警告を無効化
	#system.defaults.finder.WarnOnEmptyTrash = false;

	# デスクトップにアイコンを表示しない
	# system.defaults.finder.CreateDesktop = false;
}
