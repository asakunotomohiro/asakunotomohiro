package perlStudyObjectOrientedProgramming;
$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-メソッド";

package instancePackage::asakuno;
sub asakuno() {	# newメソッドのつもり。
	# インスタンスメソッドの第1引数は、$pkgではなく、$selfを使うのが伝統とのこと。
	my $self = shift;
	my $data = [];

	# インスタンス生成。
	bless $data, $self;
}

sub AUTOLOAD {
	return if our $AUTOLOAD =~ /::DESTROY$/;	# DESTROYメソッドの代わりにAUTOLOADが呼ばれた場合の対処。

	my $self = shift;
	return "$selfパッケージのAUTOLOADが呼ばれた。";
}

package instancePackage::tomohiro;
our @ISA = qw( instancePackage::asakuno );	# 継承作業。

my $asakunotomohiro = '智博';

my $set = sub {
	my $pkg = shift;
	push @{$pkg}, @_;
};

my $get = sub {
	my $pkg = shift;
	shift @{$pkg};
};

sub tomohiro() {
	my $pkg = shift;
	my $arg = shift;

	if( "$arg" eq 'set' ) {
		return $pkg->$set(@_);
	}
	elsif( "$arg" eq 'get' ) {
		return $pkg->$get;
	}
	else{
		say '第1引数はsetもしくはget。setの場合は、第2引数以降に配列に代入する値を設定すること。';
	}
}


package perlStudyObjectOrientedProgramming::main;
sub main() {
	my $object = instancePackage::tomohiro->asakuno();
	$object->tomohiro();	# 第1引数はsetもしくはget。setの場合は、第2引数以降に配列に代入する値を設定すること。
	my $ret = $object->tomohiro(qw(get));
	say "$ret";	# 空文字列(undef)
	my $ret = $object->tomohiro(qw(set asakuno 朝来野智博 tomohiro) );
	$ret = $object->tomohiro(qw(get));
	say "$ret";	# asakuno
	$ret = $object->tomohiro(qw(get));
	say "$ret";	# 朝来野智博
	$ret = $object->tomohiro('get');
	say "$ret";	# tomohiro
	$ret = $object->tomohiro(qw(get));
	say "$ret";	# 空文字列(undef)
	say '-' x 30;
	my $tomohiro = instancePackage::tomohiro->tomohiro();	# 第1引数はsetもしくはget。setの場合は、第2引数以降に配列に代入する値を設定すること。
	#my $tomohiro = instancePackage::tomohiro->tomohiro(qw(set 設定));	Can't use string ("instancePackage::tomohiro") as an ARRAY ref while "strict refs" in use at プライベートメソッド.pl line 33.
	my $set_tomohiro = instancePackage::tomohiro->set('値');
	say "$set_tomohiro";	# instancePackage::tomohiroパッケージのAUTOLOADが呼ばれた。
	my $get_tomohiro = instancePackage::tomohiro->get();
	say "$get_tomohiro";	# instancePackage::tomohiroパッケージのAUTOLOADが呼ばれた。
	say instancePackage::tomohiro->asakunotomohiro();	# instancePackage::tomohiroパッケージのAUTOLOADが呼ばれた。
	say instancePackage::tomohiro::asakunotomohiro;	# 無反応(そりゃそうか)。
	say '-' x 30;
}
main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
