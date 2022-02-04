package perlStudyTiefuncProgramming;
$VERSION = "0.002";
use v5.24;
#use Tie::Scalar;
#our @ISA = 'Tie::StdScalar';


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "スカラーのタイ変数";

package perlStudyTiefuncProgramming::sample;
sub TIESCALAR() {
	bless \my $self, shift;
}

sub STORE() {
	${ $_[0] } = $_[1];	# 何も変更せずに代入する。
}

sub FETCH() {
	sprintf "[%s]", ${ my $self = shift}
}

package perlStudyTiefuncProgramming::main;
sub main() {
	tie my $asakuno , "perlStudyTiefuncProgramming::sample";
	$asakuno = 'asakuno';
	#	STOREメソッドを定義していない場合、以下のエラーが発生した。
	#	Can't locate object method "STORE" via package "perlStudyTiefuncProgramming::sample" at スカラーのタイ変数(StdScalar).pl line 29.
	$asakuno .= 'tomohiro';
	#	FETCHメソッドを定義していない場合、以下のエラーが発生した。
	#	Can't locate object method "FETCH" via package "perlStudyTiefuncProgramming::sample" at スカラーのタイ変数(StdScalar).pl line 32.
	say $asakuno;	# [[asakuno]tomohiro]
	say "-" x 30;
}

main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
