package perlStudyTiefuncProgramming;
$VERSION = "0.002";
use v5.24;
use Tie::Hash;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "ハッシュのタイ変数";

package perlStudyTiefuncProgramming::sample;
our @ISA = ('Tie::StdHash');	# 必須メソッドを定義を省略する場合に必要な呼び出し。

sub DESTROY() {
	# ハッシュオブジェクト破棄時に呼び出される。
	my $pkg = shift;

	say "ハッシュのタイ変数破棄。";
}

package perlStudyTiefuncProgramming::main;
sub main() {
	tie my %asakuno, "perlStudyTiefuncProgramming::sample";
	$asakuno{asakuno} = '朝来野';
	say $asakuno{asakuno};	# 朝来野
}

main();	# ハッシュのタイ変数破棄。

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
