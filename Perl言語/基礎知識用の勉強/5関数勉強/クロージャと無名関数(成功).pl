use v5.24;

my $asakuno = "朝来野智博";
my @asakuno = ("朝来野", "智博");

say "クロージャと無名関数の正しい関係";

sub closure() {
	my $asakunotomohiro = 3;
	sub {
		#	無名関数定義
		my $arg = shift @_;
		return $asakunotomohiro * $arg;
	};
}
say &closure();
#	出力結果：CODE(0x7fbfc8803610)

say "-" x 30;

say "引数なし： ", &closure->();
#	出力結果：0

say "-" x 30;

say "引数   2： ", &closure->(2);
#	出力結果：6

say "-" x 30;

say "引数  -1：", &closure->(-1);
#	出力結果：-3

say "-" x 30;

say "引数  -2：", &closure->(-2);
#	出力結果：-6

say "-" x 60;

my $myClosure2;	# ここにクロージャ関数のリファレンスを保存する。
sub closure2() {
	my $asakunotomohiro = 3;
	$myClosure2 = sub {
		#	無名関数定義
		my $arg = shift @_;
		$asakunotomohiro += $arg;	# 加算し、保存している。
		return $asakunotomohiro;
	};
}
say &closure2();
#	出力結果：CODE(0x143027960)

say "-" x 30;

say "引数なし： ", &closure2->();
say "引数なし： ", &closure2->();	# 何度呼び出しても結果は変わらない(今回は3)。
#	出力結果：3						その理由は、引数に何も渡していないため。

say "-" x 3;
say $myClosure2->();
#	出力結果：3


say "-" x 30;

say "引数   2： ", &closure2->(2);
say "引数   2： ", $myClosure2->();
#	出力結果：5	←☆加算した結果を保存している。

say "-" x 6;
say $myClosure2->();	# 引数に何も渡さない。
#	出力結果：5	←☆上記で加算した結果が保存されている。


say "-" x 3;
say $myClosure2->(2);
#	出力結果：7	←☆これも加算する。


say "-" x 30;

say "引数  -1：", &closure2->(-1);
say "引数  -1：", $myClosure2->();
#	出力結果：2

say "-" x 30;

say "引数  -2：", &closure2->(-2);
say "引数  -2：", $myClosure2->();
#	出力結果：1

say "-" x 90;

my $myClosure3;	# ここにクロージャ関数のリファレンスを保存する。
sub closure3() {
	my $asakunotomohiro = 3;
	return sub {
		#	無名関数定義
		my $arg = shift @_;
		$asakunotomohiro += $arg;	# 加算し、保存している。
		return $asakunotomohiro;
	};
}
$myClosure3 = &closure3();	# ここにクロージャ関数のリファレンスを保存する。
say $myClosure3->();
#	出力結果：3

say "-" x 30;

say "引数なし： ", $myClosure3->();
#	出力結果：3

say "-" x 3;
say $myClosure3->();
#	出力結果：3


say "-" x 30;

say "引数   2： ", $myClosure3->(2);
#	出力結果：5	←☆加算した結果を保存している。

say "-" x 6;
say $myClosure3->();	# 引数に何も渡さない。
#	出力結果：5	←☆上記で加算した結果が保存されている。


say "-" x 3;
say $myClosure3->(2);
#	出力結果：7	←☆これも加算する。


say "-" x 30;

say "引数  -1：", $myClosure3->(-1);
#	出力結果：6	←☆7+(-1)=6

say "-" x 30;

say "引数  -2：", $myClosure3->(-2);
#	出力結果：1



print "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
