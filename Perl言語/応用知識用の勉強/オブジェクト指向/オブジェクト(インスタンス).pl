package perlStudyObjectOrientedProgramming;
$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-オブジェクト(インスタンス)";

package instancePackage::asakuno;
sub asakuno() {
	my $pkg = shift;

	# スカラーリファレンス(変数ポインタ・変数リファレンス・無名変数リファレンス)
	my $asakuno = '朝来野智博';
	my $asakunop = \$asakuno;

	# インスタンス生成。
	bless $asakunop, $pkg;
}

package perlStudyObjectOrientedProgramming::main;
say "クラス利用";
sub main() {
	my $objectAsakuno = asakuno instancePackage::asakuno;
	say $objectAsakuno;	# instancePackage::asakuno=SCALAR(0x7f7f1b018a48)
	say $$objectAsakuno;	# 朝来野智博
}

main();


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
