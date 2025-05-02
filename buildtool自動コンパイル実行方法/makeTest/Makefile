today = today
hoge= hoge

$(today): hoge bar	# ターゲットを指定しなければ、実行される。
	cat hoge bar > $(today)

$(hoge): boo	# 依存関係として、先に実行される。
	cat boo > $(hoge)
