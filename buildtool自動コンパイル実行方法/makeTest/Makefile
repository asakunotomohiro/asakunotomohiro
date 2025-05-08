today = today
variable= hoge
dependent = ${variable}
dependent += bar
#testcfile=$(shell ./*.c)
testcfile=*.c
cfile=asakuno.c test.c

# ターゲット:事前要件 事前要件 事前要件
# [TAB文字]レシピ

test:
#botu	$(testcfile:.c=):
	@echo ${testcfile}
#	@echo ${testcfile:.c=}
	@echo ${testcfile:.c=.o}
	@echo ---------------
	@echo ${cfile}
	@echo ${cfile:.c=}


$(today): ${dependent}
	# 自動変数($^事前要件のすべての記入が置き換え対象)
	cat $^ > $(today)
	#断念。	tmp = $<; $(echo $(tmp:=.o))
	#tmp = $($^:=.o)	右辺が意図した動きをしてくれない。
	#tmp = $(shell $($^:=.o))
	#echo $(tmp)

${variable}: boo
	# 自動変数($@ターゲット名に置き換えられる・事前要件の先頭1つの記入箇所が置き換えられる)。
	cat $< > $@
	echo 'hogeファイル生成完了。'

clean:
	@echo 'ターゲット名によるファイル出力ではない場合にPHONYを使う。'

.PHONY: clean	# これがなければ'clean'ファイルが存在しているため、cleanターゲットが実行されない(最新版だとメッセージが出るため)。
	echo 'PHONYターゲット実行。'
