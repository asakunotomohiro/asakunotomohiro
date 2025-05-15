testcfile=$(wildcard *.c)

# ターゲット:事前要件 事前要件 事前要件
# [TAB文字]レシピ

test.h:
	@echo 'ターゲット名：' $@
	@echo 'ターゲット名から拡張子を除く：' $*
	@echo ---------------
	@echo '拡張子を除く：' ${testcfile:.c=}

