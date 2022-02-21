package perlStudyObjectOrientedProgramming;
$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-オブジェクト(インスタンス)";

package instancePackage::hash::asakuno;
sub asakuno() {
	my $self = shift;

	# インスタンス生成。
	bless {asakuno=>'朝来野', tomohiro=>$self->defaultTomohiro, }, $self;
}

sub defaultTomohiro() {
	'智博'
}

sub set_tomohiro() {
	my $pkg = shift;
	my $tomohiro = shift;

#	$$pkg{tomohiro} = $tomohiro;	この使い方が間違い。
	#my $name = $pkg->classname;
	#$pkg->{$name} = $data;	失敗。
	if( defined wantarray ) {
		my $old = $pkg->{tomohiro};	# 書き換え前の値を保存。
		$pkg->{tomohiro} = $tomohiro;	# 本当にこのやり方で合っているのか？
										# あっているようだ。
		$old;	# 書き換え前を返却する。
	}
	else{
		$pkg->{tomohiro} = $tomohiro;	# 受取手がいない場合、ここの処理が走る。
	}
}

sub classname() {
	my $pkg = shift;
	my $ret = ref $pkg
		? ref $pkg
		: 'リファレンスではない($pkg)。';
}

sub speak() {
	my $pkg = shift;

	while( my( $key, $value ) = each %$pkg ) {
		say "key{$key}=>value{$value}";
	}
}

package instancePackage::scalar::asakuno;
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
sub scalar_main() {
	my $objectAsakuno = asakuno instancePackage::scalar::asakuno;
	say $objectAsakuno;		# instancePackage::scalar::asakuno=SCALAR(0x7fc272800c78)
	say $$objectAsakuno;	# 朝来野智博

	say $objectAsakuno->tomohiro();	# [instancePackage::scalar::asakuno=SCALAR(0x7fc272800c78)パッケージの]tomohiroメソッド(引数：)
	say instancePackage::scalar::asakuno::tomohiro();	# [パッケージの]tomohiroメソッド(引数：)
	#say instancePackage::scalar::asakuno::tomohiro('朝来野智博');	# Too many arguments for instancePackage::scalar::asakuno::tomohiro at オブジェクト(インスタンス).pl line 58, near "'朝来野智博')"
	
	say "-" x 30;

	my $objectTomohiro = asakuno instancePackage::scalar::asakuno('我思う故に我あり');
	say $objectTomohiro;				# instancePackage::scalar::asakuno=SCALAR(0x7f85698029a0)
	say $objectTomohiro->tomohiro();	# [instancePackage::scalar::asakuno=SCALAR(0x7f85698029a0)パッケージの]tomohiroメソッド(引数：)
	say $objectTomohiro->tomohiro('我思う故に我あり');	# [instancePackage::scalar::asakuno=SCALAR(0x7f85698029a0)パッケージの]tomohiroメソッド(引数：我思う故に我あり)

	say "-" x 30;

	my $objectAsakunoTomohiro = asakuno instancePackage::scalar::asakuno('我思う故に我あり');
	say $objectTomohiro;					# instancePackage::scalar::asakuno=SCALAR(0x7f85698029a0)
	say $objectTomohiro->asakunotomohiro();	# asakunotomohiroメソッド(朝来野智博, )
	say $objectTomohiro->asakunotomohiro('無職は辛い');	# asakunotomohiroメソッド(朝来野智博, 無職は辛い)
	#say instancePackage::scalar::asakuno::asakunotomohiro('引数');	# Too many arguments for instancePackage::scalar::asakuno::asakunotomohiro at オブジェクト(インスタンス).pl line 73, near "'引数')"
	#say instancePackage::scalar::asakuno::asakunotomohiro();	# Can't call method "classname" on an undefined value at オブジェクト(インスタンス).pl line 38.
	say instancePackage::scalar::asakuno->asakunotomohiro('引数');	# asakunotomohiroメソッド(リファレンスではない($pkg)。, 引数)
}
#scalar_main();

sub hash_main() {
	my $objectAsakuno = asakuno instancePackage::hash::asakuno;	# 悪手な書き方。
	$objectAsakuno = instancePackage::hash::asakuno->asakuno();	# 好手な書き方。
	say $objectAsakuno;		# instancePackage::hash::asakuno=HASH(0x7fa8ae8037a8)
	say %$objectAsakuno;	# tomohiro智博asakuno朝来野

	$objectAsakuno->speak();
#			key{tomohiro}=>value{智博}
#			key{asakuno}=>value{朝来野}

	$$objectAsakuno{tomohiro} = '本日3連休最終日。';	# そもそものこの書き換え方法ではオブジェクト指向プログラミングに反している。
	$objectAsakuno->speak();
#			key{tomohiro}=>value{本日3連休最終日。}
#			key{asakuno}=>value{朝来野}

	say '-' x 30;
	my $old = $objectAsakuno->set_tomohiro('来週から就活再開。');	# オブジェクト指向プログラミングとしての値の書き換え。
	$objectAsakuno->speak();
#			key{asakuno}=>value{朝来野}
#			key{tomohiro}=>value{来週から就活再開。}
	say "書き換え前の値：$old";	# 書き換え前の値を出力しているが、そもそも書き換え時に値を取得する必要はないため、このプログラムが成立する。
	# 書き換え前の値：本日3連休最終日。

	say '-' x 30;
	say $objectAsakuno->classname();	# instancePackage::hash::asakuno
}
hash_main();

say;
say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
