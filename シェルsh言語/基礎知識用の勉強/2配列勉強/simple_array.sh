#!/usr/bin/env bash

# 以下、変数。
string='Hello#World string.'
echo ${string}

# 以下、bashシェル固有。
asakuno[3]='asakuno tomohiro'
echo "1つ目：${asakuno[0]}"	# 空文字列。
echo "2つ目：${asakuno[1]}"	# 空文字列。
echo "3つ目：${asakuno[2]}"	# 空文字列。
echo "4つ目：${asakuno[3]}"	# asakuno tomohiro
echo "5つ目：${asakuno[4]}"	# 空文字列。

fuffix=0
asakuno[fuffix]='tomohiro'
echo "出力：${asakuno[fuffix]}"	# tomohiro	←☆添え字にドル記号は不要。

unset asakuno	# これで配列内容すべてが消える。
echo "配列内容出力1：${asakuno[fuffix]}"	# 空文字列。
echo "配列内容出力2：${asakuno[3]}"	# 空文字列。

asakuno=(asakuno tomohiro study シェルの勉強 \\\ ???)
echo "${asakuno[@]}"	# asakuno tomohiro study シェルの勉強 \ ???	←☆円記号が消えている。
fuffix=1
echo "${asakuno[fuffix]}"	# tomohiro	←☆添え字が0から始まることが分かる。
unset "asakuno[fuffix]"	# 要素1つに限定して削除。
echo "要素削除：${asakuno[fuffix]}"	# 空文字列。
echo "配列内容すべて出力：${asakuno[@]}"	# asakuno study シェルの勉強 \ ???

asakuno=('asakuno tomohiro' study シェルの勉強 '\\\' '???')
echo "${asakuno[@]}"	# asakuno tomohiro study シェルの勉強 \\\ ???	←☆円記号が意図した通りに付いている。
echo "${asakuno[0]}"	# asakuno tomohiro	←☆スペースを含む文字もクォーテーションで囲めば設定できる。
tomohiro=("${asakuno[@]}")	# 一括代入。
echo "一括代入後の出力：${tomohiro[@]}"	# asakuno tomohiro study シェルの勉強 \\\ ???
echo "${tomohiro[0]}"	# asakuno tomohiro	←☆問題なくコピーされている。


exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
