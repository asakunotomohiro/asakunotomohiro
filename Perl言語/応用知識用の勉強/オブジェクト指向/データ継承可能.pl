package perlStudyObjectOrientedProgramming;
$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-データ継承可能";

package package::asakunotomohiro;
sub asakuno() {
	my $pkg = shift;	# 第1引数：パッケージ名

	# 以下、無名ハッシュリファレンスを指定パッケージにブレスする。
	bless { asakuno=>'asakuno',
			@_
		}, $pkg;	# 第2引数必須。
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

sub asakuno() {
	my $pkg = shift;	# 第1引数：パッケージ名

	# 以下、無名ハッシュリファレンスを指定パッケージにブレスする。
	SUPER::asakuno $pkg (
				tomohiro=>'tomohiro',
				@_
			);
}

package perlStudyObjectOrientedProgramming::main;
say "クラス利用";
sub main() {
	my $objectAsakuno = asakuno package::asakuno( asakuno=>'朝来野', tomohiro=>'智博', );
	$objectAsakuno->tomohiro();
#	以下、出力結果。
#			tomohiro -> 智博
#			asakuno -> 朝来野

say "-" x 30;

	my $objectTomohiro = asakuno package::asakunotomohiro( asakuno=>'転職', tomohiro=>'就職', );
	$objectTomohiro->tomohiro();
#	以下、出力結果。
#			asakuno -> 転職
#			tomohiro -> 就職

say "-" x 30;

	my $objectAsakunoTomohiro = asakuno package::asakuno( asakunotomohiro=>'転職頑張る', );
	$objectAsakunoTomohiro->tomohiro();
#	以下、出力結果。
#			tomohiro -> tomohiro	←☆デフォルト値(呼び出し関数の初期データ)。
#			asakuno -> asakuno		←☆デフォルト値(親の初期データ)。
#			asakunotomohiro -> 転職頑張る
}

main();


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
