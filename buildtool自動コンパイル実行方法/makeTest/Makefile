today = today
variable= hoge

$(today): hoge bar	# ターゲットを指定しなければ、実行される。
	# 自動変数(事前要件のすべての記入が置き換え対象)
	cat $^ > $(today)

${variable}: boo	# 依存関係として、先に実行される。
	# 自動変数(ターゲット名に置き換えられる・事前要件の先頭1つの記入箇所が置き換えられる)。
	cat $< > $@
	echo 'hogeファイル生成完了。'

clean:
	@echo 'ターゲット名によるファイル出力ではない場合にPHONYを使う。'

.PHONY: clean
	echo 'PHONYターゲット実行。'
