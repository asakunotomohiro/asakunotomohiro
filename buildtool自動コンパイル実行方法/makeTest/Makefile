today = today
variable= hoge

$(today): hoge bar	# ターゲットを指定しなければ、実行される。
	cat hoge bar > $(today)

$(variable): boo	# 依存関係として、先に実行される。
	cat boo > $@	# 自動変数(ターゲット名に置き換えられる)。
