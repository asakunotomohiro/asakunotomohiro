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

sub tomohiro() {
	my $pkg = shift;
	my $data = shift;

	return "[$pkgパッケージの]tomohiroメソッド(引数：$data)";
	#return "パッケージのtomohiroメソッド";	←☆この場合は、この文字列だけが出力される。
}
#say tomohiro('テスト呼び出し');
	# Too many arguments for instancePackage::asakuno::tomohiro at オブジェクト(インスタンス).pl line 29, near "'テスト呼び出し')"
	# Execution of オブジェクト(インスタンス).pl aborted due to compilation errors.

package perlStudyObjectOrientedProgramming::main;
say "クラス利用";
sub main() {
	my $objectAsakuno = asakuno instancePackage::asakuno;
	say $objectAsakuno;	# instancePackage::asakuno=SCALAR(0x7f7f1b018a48)
	say $$objectAsakuno;	# 朝来野智博

	say $objectAsakuno->tomohiro();	# [instancePackage::asakuno=SCALAR(0x7fb40c806448)パッケージの]tomohiroメソッド
	say instancePackage::asakuno::tomohiro();	# [パッケージの]tomohiroメソッド
	#say instancePackage::asakuno::tomohiro('朝来野智博');	# Too many arguments for instancePackage::asakuno::tomohiro at オブジェクト(インスタンス).pl line 42, near "'朝来野智博')"
	
	say "-" x 30;

	my $objectTomohiro = asakuno instancePackage::asakuno('我思う故に我あり');
	say $objectTomohiro;	# instancePackage::asakuno=SCALAR(0x7f848a0159a0)
	say $objectTomohiro->tomohiro();	# [instancePackage::asakuno=SCALAR(0x7f848a0159a0)パッケージの]tomohiroメソッド(引数：)	←☆当たり前だった。
	say $objectTomohiro->tomohiro('我思う故に我あり');	# [instancePackage::asakuno=SCALAR(0x7f96a7006ba0)パッケージの]tomohiroメソッド(引数：我思う故に我あり)
}

main();


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
