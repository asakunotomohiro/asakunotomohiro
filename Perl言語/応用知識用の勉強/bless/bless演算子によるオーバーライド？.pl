$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Bless演算子利用(複数のパッケージを跨いでいない)。";
	# オーバーライド？
	#	オーバーライドではないかな・・・。
	say 'オーバーライドをもう一度調べる';

package perlStudyBless::asa;
sub asakuno() {
	my $breath = ['asakuno', 'tomohiro', ];	# 無名配列リファレンス
	bless $breath;

	return $breath;
}

package perlStudyBless::tomo;
sub asakuno() {
	my $breath = ['朝来野', '智博', ];	# 無名配列リファレンス
	bless $breath;

	return $breath;
}

package perlStudyBless::main;
my $scalar = perlStudyBless::asa->asakuno();	# この呼び出し方は間違っている(bless利用意味なし)。
say $scalar->[0];
say $scalar->[1];
# 以下、出力結果。
#			asakuno
#			tomohiro

my $scalar = perlStudyBless::tomo->asakuno();	# この呼び出し方は間違っている(bless利用意味なし)。
say $scalar->[0];
say $scalar->[1];
# 以下、出力結果。
#			朝来野
#			智博


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
