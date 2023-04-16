#!/usr/bin/env bash

# 以下、変数。
string='Hello#World string.'
echo ${string}

# 以下、シェル固有に依存しない汎用性の高い配列。
#	以下、変数。
asakuno1=sh
asakuno2=ash
asakuno3=dash
asakuno4=bash
asakuno5=ksh
asakuno6=zsh
#	以下、変数出力。
echo $asakuno1	# sh

#	以下、配列として出力。
tomohiro=4
eval echo \"\$asakuno$tomohiro\"	# bash
eval echo \"\$asakuno6\"	# zsh
tomohiro=`expr "$tomohiro" + 1`
eval echo \"\$asakuno$tomohiro\"	# ksh
tomohiro=`expr "$tomohiro" + 1`
eval echo \"\$asakuno$tomohiro\"	# zsh
asakuno7=end
tomohiro=`expr "$tomohiro" + 1`
eval echo \"\$asakuno$tomohiro\"	# end
tomohiro=`expr "$tomohiro" + 1`
eval asakuno$tomohiro=\''one day.'\'	# 代入
echo "${asakuno8}"	# one day.

eval asakuno999=\''hello World.'\'	# 代入
echo "${asakuno999}"	# hello World.


exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
