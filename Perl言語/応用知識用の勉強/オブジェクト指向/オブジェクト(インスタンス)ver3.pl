package perlStudyObjectOrientedProgramming;
$VERSION = "0.003";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-オブジェクト";

#use asakunoParent;
#use chapterThreeProgram;

#package instancePackage::asakuno;
#sub asakuno() {
#	my $self = shift;
#	my $data = {};
#
#	$data->{name} = undef;	# ハッシュ-名前キー設定
#	$data->{position} = [];	# ハッシュ-立場キー設定(値の部分を無名配列リファレンスにしている)
#
#	# インスタンス生成。
#	bless $data, $self;
#}
#
#sub classname() {
#	my $pkg = shift;
#	my $ret = ref $pkg
#		? ref $pkg
#		: 'リファレンスではない($pkg)。';
#}
#
#package instancePackage::tomohiro;
#our @ISA = qw( instancePackage::asakuno );	# 継承作業。
#
#sub get_tomohiro() {
#	my $pkg = shift;
#	my $index = shift;
#	my $data;
#
#	if( defined $index ) {
#		if( $index =~ /[0-9]*/ ) {
#			$data = @{$pkg->{position}}[$index];	# 第2引数($index)の数値を元に要素を取り出す。
#		}
#	}
#	else{
#		$data = @{$pkg->{position}}[0];	# 第2引数($index)が空のため、先頭要素を取り出す。
#	}
#	"[<$data>]";
#}
#
#sub classname() {
#	my $pkg = shift;
#	my $ret = ref $pkg
#		? $pkg
#		: 'リファレンスではない($pkg)。';
#	"classname[$ret]" . 'instancePackage::tomohiroパッケージ';
#}

package perlStudyObjectOrientedProgramming::main;
sub main() {
#	my $object = instancePackage::tomohiro->asakuno;	# 好手のインスタンス生成方法。
#	say $object->get_tomohiro();	# [<>]
#	say $object->classname();	# [<>]
#	my $object = chapterThreeProgram->new;	# 継承を理解していないため、呼び出せず。
#	say $object->get_tomohiro();	# [<>]
#	say $object->classname();	# [<>]

}
main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
