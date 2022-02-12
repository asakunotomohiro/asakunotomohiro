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

sub asakunotomohiro() {
	my $pkg = shift;
	my $data = shift;

	my $name = $pkg->classname();
	return "asakunotomohiroメソッド($name, $data)";
}

sub classname() {
	my $pkg = shift;
	my $ret = ref $pkg
		? $$pkg
		: 'リファレンスではない($pkg)。';
}

package perlStudyObjectOrientedProgramming::main;
say "クラス利用";
sub main() {
	my $objectAsakuno = asakuno instancePackage::asakuno;
	say $objectAsakuno;	# instancePackage::asakuno=SCALAR(0x7f9fb281be48)
	say $$objectAsakuno;	# 朝来野智博

	say $objectAsakuno->tomohiro();	# [instancePackage::asakuno=SCALAR(0x7f9fb281be48)パッケージの]tomohiroメソッド(引数：)
	say instancePackage::asakuno::tomohiro();	# [パッケージの]tomohiroメソッド(引数：)
	#say instancePackage::asakuno::tomohiro('朝来野智博');	# Too many arguments for instancePackage::asakuno::tomohiro at オブジェクト(インスタンス).pl line 42, near "'朝来野智博')"
	
	say "-" x 30;

	my $objectTomohiro = asakuno instancePackage::asakuno('我思う故に我あり');
	say $objectTomohiro;	# instancePackage::asakuno=SCALAR(0x7f9fb2817fa0)
	say $objectTomohiro->tomohiro();	# [instancePackage::asakuno=SCALAR(0x7f9fb2817fa0)パッケージの]tomohiroメソッド(引数：)
	say $objectTomohiro->tomohiro('我思う故に我あり');	# [instancePackage::asakuno=SCALAR(0x7f9fb2817fa0)パッケージの]tomohiroメソッド(引数：我思う故に我あり)

	say "-" x 30;

	my $objectAsakunoTomohiro = asakuno instancePackage::asakuno('我思う故に我あり');
	say $objectTomohiro;					# instancePackage::asakuno=SCALAR(0x7fccc50061a0)
	say $objectTomohiro->asakunotomohiro();	# asakunotomohiroメソッド(朝来野智博, )
	say $objectTomohiro->asakunotomohiro('無職は辛い');	# asakunotomohiroメソッド(朝来野智博, 無職は辛い)
	#say instancePackage::asakuno::asakunotomohiro('引数');	# Too many arguments for instancePackage::asakuno::asakunotomohiro at オブジェクト(インスタンス).pl line 69, near "'引数')"
	#say instancePackage::asakuno::asakunotomohiro();	# Can't call method "classname" on an undefined value at オブジェクト(インスタンス).pl line 38.	←☆speakメソッドのように呼べなくなった。
	say instancePackage::asakuno->asakunotomohiro('引数');	# asakunotomohiroメソッド(リファレンスではない($pkg)。, 引数)
}

main();


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
