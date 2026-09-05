#!/usr/bin/env zsh

echo "Nixディレクトリ作成開始"


#ln -f --symbolic ./_vimrc ~/.vimrc
filedir=`pwd`
echo "$filedir"

VIMDIR=~/.vim/pack/minpac/opt


if type "git" > /dev/null 2>&1; then
	echo "gitコマンドあり。環境構築開始"
	# 以下、新規(追跡されていない)ディレクトリに含まれているファイルを表示する。
	#	https://qiita.com/m-yamazaki/items/45ea4a71ebb769995043
	#	https://git-scm.com/docs/git-status
#	git config status.showUntrackedFiles all	←☆すでに設定済み(gitconfig)。

	if [ -d $VIMDIR ]; then
		echo "vim環境がある。"
	else
		echo "vim環境がないため、作成する。"
		mkdir -p $VIMDIR
	fi
	cd $VIMDIR
	echo "git clone https://github.com/k-takata/minpac"
	git clone https://github.com/k-takata/minpac
else
	echo "gitコマンドなし。"
fi

mkdir -p ~/.config/home-manager/
echo "(cd ~/;ln -fs --symbolic  ${filedir}/ ~/.config/)"
(cd ~/;`ln -fs "${filedir}/"* ./.config/home-manager/`;echo "実行結果"$?)


echo "Nixディレクトリ作成終了"


# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=sh noexpandtab:
