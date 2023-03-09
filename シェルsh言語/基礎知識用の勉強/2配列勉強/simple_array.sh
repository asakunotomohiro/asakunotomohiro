#!/usr/bin/env bash

# 以下、変数。
string='Hello#World string.'
echo ${string}

# 以下、シェル固有に依存しない汎用性の高い配列。
#	以下、変数。
array1=sh
array2=ash
array3=dash
array4=bash
array5=ksh
array6=zsh
#	以下、変数出力。
echo $array1	# sh

#	以下、配列として出力。
suffix=4
eval echo \"\$array$suffix\"	# bash
eval echo \"\$array6\"	# zsh
suffix=`expr "$suffix" + 1`
eval echo \"\$array$suffix\"	# ksh
suffix=`expr "$suffix" + 1`
eval echo \"\$array$suffix\"	# zsh
array7=end
suffix=`expr "$suffix" + 1`
eval echo \"\$array$suffix\"	# end
suffix=`expr "$suffix" + 1`
eval array$suffix=\''one day.'\'	# 代入
echo "${array8}"	# one day.

eval array999=\''hello World.'\'	# 代入
echo "${array999}"	# hello World.


exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
