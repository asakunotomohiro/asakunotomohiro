use v5.24;

my $asakuno = "朝来野智博";
my @asakuno = ("朝来野", "智博");

say "クロージャと無名関数";

sub closure
{
	my $asakunotomohiro = "asakunotomohiro" . $_[0];	# 初回のみ呼び出される処理。
	my $func = sub {	#	←☆初回から存在し続ける無名関数。
		#	無名関数定義
		my $args = shift;
		$asakunotomohiro .= $args if defined $args;
		return "$asakunotomohiro";
	};
	return $func;
}
my $cloFunc = &closure('関数生成');
say $cloFunc->();	# asakunotomohiro関数生成


say "-" x 30;

say $cloFunc->("関数呼び出し。");	# asakunotomohiro関数生成関数呼び出し。

say "-" x 30;

say $cloFunc->("2回目呼び出し。");	# asakunotomohiro関数生成関数呼び出し。2回目呼び出し。

say "-" x 30;

say $cloFunc->("無名サブルーチン呼び出し。");	# asakunotomohiro関数生成関数呼び出し。2回目呼び出し。無名サブルーチン呼び出し。


'以上。'
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
