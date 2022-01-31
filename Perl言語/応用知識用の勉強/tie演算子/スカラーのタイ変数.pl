package perlStudyTiefuncProgramming;
$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "スカラーのタイ変数";

package perlStudyTiefuncProgramming::sample;
sub TIESCALAR() {
	bless \my $self, shift;
}

sub STORE() {
	# この関数がない場合、
	#	Can't locate object method "STORE" via package "perlStudyTiefuncProgramming::sample" at スカラーのタイ変数.pl line 35.
	# というエラーが発生した。
	#$_[0] = $_[1];	# 直接の代入は出来ないようだ。
	#	Can't locate object method "FETCH" via package "asakuno" (perhaps you forgot to load "asakuno"?) at スカラーのタイ変数.pl line 36.
	${ $_[0] } = $_[1];	# 何も変更せずに代入する。
}

sub FETCH() {
	# この関数がない場合、
	#	Can't locate object method "FETCH" via package "perlStudyTiefuncProgramming::sample" at スカラーのタイ変数.pl line 36.
	# というエラーが発生した。
	sprintf "[%s]", ${ my $self = shift}
}

package perlStudyTiefuncProgramming::main;
sub main() {
	tie my $asakuno , "perlStudyTiefuncProgramming::sample";
	$asakuno = 'asakuno';
	$asakuno .= 'tomohiro';
	say $asakuno;	# [[asakuno]tomohiro]
}

main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
