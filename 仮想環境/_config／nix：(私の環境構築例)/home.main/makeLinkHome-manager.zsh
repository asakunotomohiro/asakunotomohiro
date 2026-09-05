#!/usr/bin/env zsh

echo "Nixディレクトリ作成開始"


#ln -f --symbolic ./_vimrc ~/.vimrc
filedir=`pwd`
echo "$filedir"

VIMDIR=~/.vim/pack/minpac/opt
VIMMINPACDIR=~/.vim/pack/minpac/opt/minpac

##if [ -d $VIMDIR ]; then
##	echo "vim環境がある。"
##else
##	echo "vim環境がないため、作成する。"
#	mkdir -p $VIMDIR
#	mkdir -p $VIMBACDIR
##	mkdir -p $VIMUNDODIR
##	mkdir -p $VIMSESSIONDIR
#	mkdir -p $VIMDIRAFTER
#
#	mkdir -p $VIMDIRCOLORS
#	mkdir -p $VIMDIRCOMPILER
#	mkdir -p $VIMDIRDOC
#	mkdir -p $VIMDIRFTDETECT
#	mkdir -p $VIMDIRINDENT
#	mkdir -p $VIMDIRKEYMAP
#	mkdir -p $VIMDIRPLUGIN
#	mkdir -p $VIMDIRSYNTAX
#
##	mkdir -p $GITXDGIGNORE
#	mkdir -p $GITCONFIGHOME
#	mkdir -p $SHELLDIR
#	mkdir -p $SSHCONFIGHOME
##fi

if type "git" > /dev/null 2>&1; then
	echo "gitコマンドあり。環境構築開始"
	# 以下、新規(追跡されていない)ディレクトリに含まれているファイルを表示する。
	#	https://qiita.com/m-yamazaki/items/45ea4a71ebb769995043
	#	https://git-scm.com/docs/git-status
#	git config status.showUntrackedFiles all	←☆すでに設定済み(gitconfig)。

	if [ -d $VIMDIR ]; then
#		echo "vim環境がある。"
	else
		echo "vim環境がないため、作成する。"
		mkdir -p $VIMDIR
	fi
	cd $VIMDIR
	if [ -d $VIMMINPACDIR ]; then
		echo "vim環境がある。"
	else
		echo "git clone https://github.com/k-takata/minpac"
		git clone https://github.com/k-takata/minpac
	fi
else
	echo "gitコマンドなし。"
fi

rm -rf ~/.config/home-manager/
sleep 1
mkdir -p ~/.config/home-manager/
echo "(cd ~/;ln -f --symbolic  ${filedir}/ ~/.config/home-manager/)"
#絶対Pathであるため意図しない結果になる　→　(cd ~/;`ln -whnfs "${filedir}/"* ./.config/home-manager/`;echo "実行結果"$?)
#botu	(cd ~/;`ln -whnfs "./"* ./.config/home-manager/`;echo "実行結果"$?)
#(cd ~/;`ln -whnfs "${filedir}/"* ~/.config/home-manager/`;echo "実行結果"$?)
#(cd ~/;`ln -s "${filedir}" ~/.config/home-manager`;echo "実行結果"$?)	ディレクトリごとリンクする。
#(cd ~/;`ln -sf "${filedir}"/* ./.config/home-manager/`;echo "実行結果"$?)
#(cd ~/;`ln -sf "${filedir}/"* ./.config/home-manager/`;echo "実行結果"$?)
#(cd ~/.config/home-manager/;`ln -fs "${filedir}/"* ./`;echo "実行結果"$?)
for onefile in "${filedir}"/*; do
	# ファイル名のみ取得
	filename=$(basename "${onefile}")

	# 相対パスを計算してリンク作成
	# cd しているのがリンク先なので、ORIG_DIR へのパスがそのまま相対パスになる
#	ln -s "${onefile}" "${filename}"
#	echo "ln -whnfs ${onefile} ~/.config/home-manager/${filename}"
	(cd ~/;`ln -whnfs "${onefile}" "./.config/home-manager/${filename}"`;echo "実行結果"$?)
	echo "Linked: ${filename} -> ${onefile}"
done



#	DVDプレーヤーがシステム全体で有効になっているせいか、個別表示に現れてこない。
#	そのため、通常利用に不便なため移動させる(リンクファイルを個別場所に作る)。
#echo "(DVDプレイヤーをアプリケーションディレクトリおよびホームディレクトリに配置)"
#dvdPlayer="/System/Library/CoreServices/Applications/DVD Player.app"
#if type "dvdPlayer" > /dev/null 2>&1; then
#	echo "DVD Playerあり。"
#
##	(cd ~/;`ln -sf "$dvdPlayer" /Applications`;echo "実行結果"$?)
##	(cd ~/;`ln -sf "$dvdPlayer" ~/"DVDPlayer"`;echo "実行結果"$?)
#else
#	echo "DVD Playerコマンドなし。"
#fi



echo "Nixディレクトリ作成終了"

echo "gitconfigを定着させた後に、再度git cloneを実行する必要がある。"
echo "　　勝手に改行を変更するとは思えないが、実際にお試し運用してから本番運用に移行すること。"

# デフォルトのシェルを変更する方法。
#	chsh -s /bin/zsh

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=sh noexpandtab:
