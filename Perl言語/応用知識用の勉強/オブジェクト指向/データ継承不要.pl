package perlStudyObjectOrientedProgramming;
$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-データ継承不要";

package package::asakunotomohiro;
sub asakuno() {
	my $pkg = shift;	# 第1引数：パッケージ名

	# 以下、無名ハッシュリファレンスを指定パッケージにブレスする。
	bless { @_ }, $pkg;	# 第2引数必須。
}

sub tomohiro() {
	my $pkg = shift;	# 第1引数：パッケージ名

	for my $key (keys(%$pkg)) {
		my $value = $pkg->{$key};
		say "$key -> $value";
	}
}

package package::asakuno;
our @ISA = qw( package::asakunotomohiro );	# 継承作業。


package perlStudyObjectOrientedProgramming::main;
say "クラス利用";
sub main() {
	my $objectAsakuno = asakuno package::asakuno( asakuno=>'asakuno', tomohiro=>'智博', );
	$objectAsakuno->tomohiro();
#	以下、出力結果。
#			asakuno -> asakuno
#			tomohiro -> 智博

say "-" x 30;

	my $objectTomohiro = asakuno package::asakunotomohiro( asakuno=>'朝来野', tomohiro=>'tomohiro', );
	$objectTomohiro->tomohiro();
#	以下、出力結果。
#			asakuno -> 朝来野
#			tomohiro -> tomohiro
}

main();


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
