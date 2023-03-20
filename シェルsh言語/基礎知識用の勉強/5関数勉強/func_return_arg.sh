#!/usr/bin/env bash

string='Hello$World 関数.'

(
	subfunc='サブシェル'
	echo "サブシェルto($subfunc)。"
	#return 8	←☆関数ではないため、戻り値はつけられない。
	#	/Users/asakunotomohiro/study勉強用Githubリポジトリ/シェルsh言語/基礎知識用の勉強/5関数勉強/func_return_arg.sh: 8 行: return: `return' は関数または source されたスクリプト内のみで利用できます
)
echo $?

echo '------------------------------'

asakuno_arg_noret1()
(
	sub='引数ありの戻り値なし関数プログラム'
	echo "${sub}($1)($2)($3)。"
)
asakuno_arg_noret1 tomohiro 朝来野	# 引数ありの戻り値なし関数プログラム(tomohiro)(朝来野)()。
echo "$?"	# 0

asakuno_arg_noret2()
(
	sub='引数ありの戻り値なし関数プログラム'
	echo "($0)($1)($9)($10)。"	# (/Users/asakunotomohiro/study勉強用Githubリポジトリ/シェルsh言語/基礎知識用の勉強/5関数勉強/func_return_arg.sh)(a)(i)(a0)。	←☆$0の場合はプログラム名を取得し、$10を指定した場合は$1だけしか認識しない。
)
asakuno_arg_noret2 a b c d e f g h i j k l m n o p q r s t u v w x y z
echo "$?"	# 0

asakuno_arg_noret3()
(
	sub='引数ありの戻り値なし関数プログラム'
	shift 9
	ten=$1
	echo "($1)($9)($ten)。"	# (j)(r)(j)。	←☆シフトさせたことで引数内容がずれ込んだため、完全に意味不明な状態になっている。
	echo "($1)($9)。"	# (j)(r)。
)
asakuno_arg_noret3 a b c d e f g h i j k l m n o p q r s t u v w x y z

asakuno_arg_noret4()
(
	sub='引数ありの戻り値なし関数プログラム'
	ten=`(shift 9; echo "$1")`
	echo "($1)($9)($ten)。"	# (a)(i)(j)。	←☆シフトをサブシェル内に閉じ込めて行ったことで意図した出力が得られた。
)
asakuno_arg_noret4 a b c d e f g h i j k l m n o p q r s t u v w x y z

asakuno_arg_noret5()
(
	sub='引数ありの戻り値なし関数プログラム'
	echo "($1)($9)(${10})(${11})。"	# (a)(i)(j)(k)。	←☆括弧付きの場合は10以降の引数も参照できる場、Bashなどの限られたシェルのみになる(汎用性がなくなる)。
)
asakuno_arg_noret5 a b c d e f g h i j k l m n o p q r s t u v w x y z


echo '------------------------------'

asakuno_notarg_ret()
(
	sub='引数なしの戻り値あり関数プログラム。'
	echo "${sub}"
	return 8	# 戻り値として扱う値。
)
asakuno_notarg_ret
echo "$?"	# 8

echo '------------------------------'



exit 0

# 以上。
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=bash noexpandtab:
