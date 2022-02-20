package perlStudyObjectOrientedProgramming;
$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-オーバーライド";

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
	my $pkgname = ref $pkg;

	say "$pkgname：ハッシュ内容出力。";
	for my $key (keys(%$pkg)) {
		my $value = $pkg->{$key};
		say "\t$key -> $value";
	}
}

package package::asakuno;
our @ISA = qw( package::asakunotomohiro );	# 継承作業。

sub tomohiro() {
	# オーバーライド
	my $pkg = shift;	# 第1引数：パッケージ名
	my $pkgname = ref $pkg;

	#&package::asakunotomohiro::tomohiro($pkg);	# 親クラスのメソッドを呼び出している(間違った呼び出し方法)。
	#$pkg->package::asakunotomohiro::tomohiro(@_);	# 親クラスのメソッドを呼び出している(改善した呼び出し方法ではあるが、改善余地はまだある)。
	#$pkg->SUPER::tomohiro;	# 親クラスのメソッドを呼び出している(本来のオーバーライドプログラム)引数なし。
	$pkg->SUPER::tomohiro(@_);	# 親クラスのメソッドを呼び出している(本来のオーバーライドプログラム)shiftで引かれた残りの引数を渡す。
	say "$pkgnameでの実行(オーバーライド)";		# 親クラスのメソッドにない処理を追加している。
}

package perlStudyObjectOrientedProgramming::main;
say "クラス利用";
sub main() {
	my $objectAsakuno = asakuno package::asakuno( asakuno=>'朝来野', tomohiro=>'智博', );
	$objectAsakuno->tomohiro();
#	以下、出力結果。
#			package::asakuno：ハッシュ内容出力。
#				asakuno -> 朝来野
#				tomohiro -> 智博
#			package::asakunoでの実行(オーバーライド)

say "-" x 30;

	my $objectAsakunoTomohoro = asakuno package::asakunotomohiro( today => 20220209, now => '就職活動期間', );
	$objectAsakunoTomohoro->tomohiro();
#	以下、出力結果。
#			package::asakunotomohiro：ハッシュ内容出力。
#				today -> 20220209
#				asakuno -> asakuno	←☆デフォルト値。
#				now -> 就職活動期間
}

main();


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
