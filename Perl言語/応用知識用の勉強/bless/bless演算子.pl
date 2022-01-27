package perlStudyBless;
$VERSION = "0.001";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Bless演算子利用";

sub asakuno() {
	#my $breath = \"asakuno";	←☆Modification of a read-only value attempted at bless演算子.pl line 16.
					# 無名変数リファレンスは使えないようだ。
	my $breath = ['asakuno', '朝来野', '朝来野智博', '智博', ];	# 無名配列リファレンス
	#bless $breath, "perlStudyBless";
	bless $breath;

	return $breath;
}

package perlStudyBless::main;
my $scalar = perlStudyBless->asakuno();
say $scalar->[0];
say $scalar->[1];
say $scalar->[2];
say $scalar->[3];
# 以下、出力結果。
#			asakuno
#			朝来野
#			朝来野智博
#			智博


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
