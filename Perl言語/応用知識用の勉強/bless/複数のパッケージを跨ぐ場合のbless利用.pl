$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Bless演算子利用。";
say "\t\t間違っている可能性がある。";
say "\t\t使い方としてはあっているだろうが、オブジェクト指向プログラミングの使い方としては、間違っている。";

package perlStudyBless::asa;
sub asakuno() {
	my $breath = ['朝来野', '智博', ];	# 無名配列リファレンス

	return $breath;
}

package perlStudyBless::tomo;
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

#	今回の関数呼び出しは、&記号を付けて良い物なのか？

my $scalar = &asakuno('perlStudyBless::asa');	# blessに関係のある呼び出し方。
say $scalar->asakuno->[0];
say $scalar->asakuno->[1];
#			朝来野
#			智博

my $scalar = &asakuno('perlStudyBless::tomo');	# blessに関係のある呼び出し方。
say $scalar->asakuno->[0];
say $scalar->asakuno->[1];
#			asakuno
#			tomohiro

say "-" x 30;

#my $scalar = asakuno('perlStudyBless::asa') perlStudyBless::main;	err
#my $scalar = perlStudyBless::main::asakuno('perlStudyBless::asa');	err
#my $scalar = &asakuno('perlStudyBless::asa') perlStudyBless::main;	err

my $scalar = asakuno perlStudyBless::asa;	# bless無関係の呼び出し方。
say $scalar->[0];	# 朝来野
say $scalar->[1];	# 智博

say "-" x 30;

my $scalar = &perlStudyBless::main::asakuno('perlStudyBless::asa');
say $scalar->asakuno->[0];	# 朝来野
say $scalar->asakuno->[1];	# 智博

my $scalar = &perlStudyBless::main::asakuno('perlStudyBless::tomo');
say $scalar->asakuno->[0];	# asakuno
say $scalar->asakuno->[1];	# tomohiro

#my $scalar = asakuno perlStudyBless::main;
#say $scalar->asakuno->[0];	# asakuno
#	Attempt to bless into a reference at 複数のパッケージを跨ぐ場合のbless利用.pl line 29.

#my $scalar = asakuno perlStudyBless::asa;
#say $scalar->asakuno->[0];	# asakuno
#	Can't call method "asakuno" on unblessed reference at 複数のパッケージを跨ぐ場合のbless利用.pl line 63.

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
