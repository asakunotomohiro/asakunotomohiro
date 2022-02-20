package perlStudyObjectOrientedProgramming;
$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-メソッド継承時のUniversalの扱い。";

package UNIVERSAL;
sub AUTOLOAD {
	# どこからも呼び出していないのだが、存在しない関数を呼んだ場合、ここが使われる。
	my $self = shift;
	$self = ref $self;
	return "$selfパッケージのAUTOLOADが呼ばれた。";
}

sub DESTROY {
	# 呼び出さなければ、呼び出されないようだ。
	my $self = shift;
	$self = ref $self;
	say "$selfパッケージのDESTROYが呼ばれた。";
#	以下、気持ち悪いぐらい呼ばれているのだが、これは何？
#			versionパッケージのDESTROYが呼ばれた。
#			versionパッケージのDESTROYが呼ばれた。
#			versionパッケージのDESTROYが呼ばれた。
#			versionパッケージのDESTROYが呼ばれた。
#			package::tomohiroパッケージのDESTROYが呼ばれた。
#			package::asakunotomohiroパッケージのDESTROYが呼ばれた。
#			versionパッケージのDESTROYが呼ばれた。
#			IO::FileパッケージのDESTROYが呼ばれた。
#			IO::FileパッケージのDESTROYが呼ばれた。
}

sub asakunotomohiro {
	my $self = shift;
	$self = ref $self;
	return "$selfパッケージのasakunotomohiroが呼ばれた。";
}

package package::asakunotomohiro;
sub asakuno() {
	my $pkg = shift;	# 第1引数：パッケージ名
	my $name = shift;	# 第2引数：ブレス内容。

	# 以下、無名ハッシュリファレンスを指定パッケージにブレスする。
	bless { created => $name }, $pkg;	# 第2引数は必須。
}

package package::tomohiro;
our @ISA = qw( package::asakunotomohiro );	# 継承作業。

sub tomohiro() {
	my $self = shift;
	#my $ref = ref $self;	←☆不要。
	#if( $ref->isa('package::asakunotomohiro') ) {	←☆不要。
	#if( $self->isa('package::asakunotomohiro') ) {
	if( eval {$self->isa('package::asakunotomohiro') } ) {
		say 'package::tomohiroは、package::asakunotomohiroから継承している。';
	}

	return "$selfパッケージのtomohiro関数";
}

package perlStudyObjectOrientedProgramming::main;
say "クラス利用";
sub main() {
	my $objectMsg = asakuno package::asakunotomohiro( qw(asakuno) );
	if( perlStudyObjectOrientedProgramming::main->isa('package::asakunotomohiro') ) {
		say 'perlStudyObjectOrientedProgramming::mainは、package::asakunotomohiroから継承している。';	# 当たり前だが呼ばれない。
	}

	my $object = asakuno package::tomohiro( 20220129 );
	say $object->tomohiro();	# package::tomohiroは、package::asakunotomohiroから継承している。
								# package::tomohiro=HASH(0x7fc1cd81a6a8)パッケージのtomohiro関数
	say $object->asakunotomohiro();	# package::tomohiroパッケージのasakunotomohiroが呼ばれた。
	say $object->tomohiroasakuno();	# package::tomohiroパッケージのAUTOLOADが呼ばれた。

	say package::tomohiro::tomohiro();	# パッケージのtomohiro関数
										# Can't call method "isa" without a package or object reference at 継承時のuniversal呼び出し.pl line 57.


	# objectが破棄される直前に、以下が呼ばれる。
	# package::tomohiroパッケージのDESTROYが呼ばれた。

	if( $object->can('tomohiroasakuno') ) {
		say 'tomohiroasakunoメソッド存在する。';
	}
	elsif( $object->can('asakunotomohiro') ) {
		say 'asakunotomohiroメソッド存在する。';
	}
	# 出力結果：asakunotomohiroメソッド存在する。
}

main();


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
