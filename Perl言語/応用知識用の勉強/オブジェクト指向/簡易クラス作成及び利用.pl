package perlStudyObjectOrientedProgramming;
$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-クラス作成後に使う";

package package::asakunotomohiro;
say "クラス作成";
sub asakuno() {
	my $pkg = shift;	# 第1引数：パッケージ名
	my $name = shift;	# 第2引数：ブレス内容。

	# 以下、無名ハッシュリファレンスを指定パッケージにブレスする。
	bless { created => $name }, $pkg;
}
sub tomohiro() {
	# ブレス内容を大文字化して呼び出す。
	my $self = shift;
	return "\U$self->{created}";
}

package perlStudyObjectOrientedProgramming::main;
say "クラス利用";
sub main() {
	my $objectMsg = asakuno package::asakunotomohiro( qw(asakuno tomohiro) );
	say $objectMsg->tomohiro();	# ASAKUNO

	$objectMsg = asakuno package::asakunotomohiro( qw(asakuno) );
	say $objectMsg->tomohiro();	# ASAKUNO
}

main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
