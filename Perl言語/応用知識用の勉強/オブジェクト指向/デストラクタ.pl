package perlStudyObjectOrientedProgramming;
$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-デストラクタ";

package package::asakunotomohiro;
say "asakunotomohiroクラス作成";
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
sub DESTROY {
	my $self = shift;
	say "破棄$self->{created}";
}

package perlStudyObjectOrientedProgramming::main;
sub main() {
	my $object = asakuno package::asakunotomohiro( qw(asakuno tomohiro) );
	say $object->tomohiro();	# ASAKUNO
	say '変数に代入';
	$object = '代入';
	say 'main抜け出る。';
}

say "main関数呼び出し開始。";
main();
say "main関数呼び出し終了。";

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
