package perlStudyObjectOrientedProgramming;
$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-メソッド継承時のAutoloadの扱い。";

package package::asakunotomohiro;
sub asakuno() {
	my $pkg = shift;	# 第1引数：パッケージ名
	my $name = shift;	# 第2引数：ブレス内容。

	# 以下、無名ハッシュリファレンスを指定パッケージにブレスする。
	bless { created => $name }, $pkg;	# 第2引数は必須。
}
sub AUTOLOAD {
	return if our $AUTOLOAD =~ /::DESTROY$/;	# DESTROYメソッドの代わりにAUTOLOADが呼ばれた場合の対処。

	my $self = shift;
	return "$selfパッケージのAUTOLOADが呼ばれた。";
}
sub DESTROY {
	# 呼び出さずとも呼ばれる。
	my $self = shift;
	$self = ref $self;
	say "$selfパッケージのDESTROYが呼ばれた。";
#			package::tomohiroパッケージのDESTROYが呼ばれた。
#			package::asakunotomohiroパッケージのDESTROYが呼ばれた。
}

package package::tomohiro;
our @ISA = qw( package::asakunotomohiro );	# 継承作業。

sub tomohiro() {
	my $self = shift;
	return "$selfパッケージのtomohiro関数";
}

package perlStudyObjectOrientedProgramming::main;
say "クラス利用";
sub main() {
	#my $objectMsg = asakuno package::asakunotomohiro( qw(asakuno) );	古い宣言方法。
	my $objectMsg = package::asakunotomohiro->asakuno( qw(asakuno) );

	#my $object = asakuno package::tomohiro( 20220129 );	古い宣言方法。
	my $object = package::tomohiro->asakuno( 20220129 );
	say $object->tomohiro();	# package::tomohiro=HASH(0x7fb34a811c78)パッケージのtomohiro関数
	say '-' x 30;
	say $object->asakunotomohiro();	# package::tomohiro=HASH(0x7fb34a811c78)パッケージのAUTOLOADが呼ばれた。
	say '-' x 30;

	say package::tomohiro::tomohiro();	# パッケージのtomohiro関数
	#say package::tomohiro::asakunotomohiro();	# Use of inherited AUTOLOAD for non-method package::tomohiro::asakunotomohiro() is no longer allowed at 継承時のautoload呼び出し.pl line 44.
	#	過去のPerlバージョンでは呼び出せていたようだが、バグ扱いされており、呼び出せなくなった。

	say '-' x 30 . '以下、デストロイ。';
	#	失敗とは言うが、実際はデストロイの呼び出しに成功しているため、問題ない(失敗ではない)。
	#$object->DESTROY();	呼び出し失敗。
	#$object->destroy();	呼び出し失敗。
	#$objectMsg->DESTROY();	呼び出し失敗。
	#$objectMsg->destroy();	呼び出し失敗。
	$object::DESTROY;#	呼び出し失敗。	←☆これは本当に失敗している(呼び出せない)。
	$DESTROY::object;#	呼び出し失敗。	←☆これは本当に失敗している(呼び出せない)。
	#my $destroy = package::tomohiro::DESTROY;	err
	#my $destroy = package::tomohiro::DESTROY();	err
	#my $destroy = &package::tomohiro::DESTROY();	err
	#my $destroy = &package::tomohiro->DESTROY();	err
	my $destroy = package::tomohiro->DESTROY();	# パッケージのDESTROYが呼ばれた。	←☆これを期待したわけではない。
				# やりたかったことは、DESTROYメソッドではないDESTROYメソッドを呼び出したときに、AUTOLOADメソッドが呼ばれるようにしたかった。
	say '-' x 48;
}

main();


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
