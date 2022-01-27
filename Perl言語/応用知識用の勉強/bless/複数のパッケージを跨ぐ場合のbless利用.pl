$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Bless演算子利用(複数のパッケージを跨いでいない)";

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
my $scalar = perlStudyBless::asa->asakuno();
say $scalar->[0];
say $scalar->[1];
# 以下、出力結果。
#			asakuno
#			tomohiro

my $scalar = perlStudyBless::tomo->asakuno();
say $scalar->[0];
say $scalar->[1];
# 以下、出力結果。
#			朝来野
#			智博

package perlStudyBless::asaasa;
sub asakuno() {
	my $breath = ['朝来野', '智博', ];	# 無名配列リファレンス

	return $breath;
}

package perlStudyBless::tomotomo;
sub asakuno() {
	my $breath = ['asakuno', 'tomohiro', ];	# 無名配列リファレンス

	return $breath;
}

package perlStudyBless::main;
say "以下、perlStudyBless::main";
sub asakuno() {
	my $class = shift;
	my $breath = [];	# 無名配列リファレンス
	bless $breath, $class;

	return $breath;
}
my $scalar = &asakuno('perlStudyBless::asaasa');
say $scalar->asakuno->[0];
say $scalar->asakuno->[1];
#			朝来野
#			智博

my $scalar = &asakuno('perlStudyBless::tomotomo');
say $scalar->asakuno->[0];
say $scalar->asakuno->[1];
#			asakuno
#			tomohiro

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
