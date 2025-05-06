yesterday: hoge bar
	cat hoge bar > today

hoge: boo
	echo 'boo生成'
	cat boo > hoge

#gomi	yesterday: hoge bar
#gomi		cat hoge bar > today
#gomi	
#gomi	boooo: boo
#gomi		cat boo >> today

#gomi	yesterday: hoge boo bar
#gomi		cat hoge boo bar > today

#gomi	boo:hoge
#gomi		cat hoge > boo




#today = today
#variable= hoge
#
#$(today): hoge bar	# ターゲットを指定しなければ、実行される。
#	# 自動変数(事前要件のすべての記入が置き換え対象)
#	cat $^ > $(today)
#
#${variable}: boo	# 依存関係として、先に実行される。
#	# 自動変数(ターゲット名に置き換えられる・事前要件の先頭1つの記入箇所が置き換えられる)。
#	cat $< > $@
#	echo 'hogeファイル生成完了。'
#
#.PHONY: clean
#	echo 'PHONYターゲット実行。'
