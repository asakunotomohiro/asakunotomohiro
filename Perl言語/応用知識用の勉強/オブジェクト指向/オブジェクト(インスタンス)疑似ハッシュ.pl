package perlStudyObjectOrientedProgramming;
$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-オブジェクト";
	# 全体的に使い方が分からない。

package instancePackage::asakuno;
use fields qw( name position tmp );	# パッケージの外に置くことが出来ない。
sub asakuno() {
	# new(インスタンス)関数。
	my $self = shift;
	my instancePackage::asakuno $self = fields::new( ref $self || $self);

	$self->{name} = '名無し';
	$self->{position} = '立場無し';
	$self->{tmp} = [];	# ハッシュ-立場キー設定(値の部分を無名配列リファレンスにしている)

	# インスタンス生成？
	return $self;
}

sub name() {
	my instancePackage::asakuno $pkg = shift;
	$pkg->{name} = shift if @_;

	return $pkg->{name};
}

sub position() {
	my instancePackage::asakuno $pkg = shift;
	$pkg->{position} = shift if @_;

	return $pkg->{position};
}

sub tmp() {
	my instancePackage::asakuno $pkg = shift;
	#$pkg->{tmp} = shift if @_;
	push @{$pkg->{tmp}}, @_ if @_;

	return @{$pkg->{tmp}};
}


package instancePackage::tomohiro;
#our @ISA = qw( instancePackage::asakuno );	# 継承作業。
use base qw( instancePackage::asakuno );
use fields qw( hoge );

sub hoge() {
	# 失敗しているよね。
	my instancePackage::tomohiro $pkg = shift;
	$pkg->{hoge} = shift if @_;
	#push @{$pkg->{hoge}}, @_ if @_;

	return $pkg->{hoge};
	#return @{$pkg->{hoge}};
}


package perlStudyObjectOrientedProgramming::main;
sub main() {
	my $object = instancePackage::tomohiro->asakuno();
	say $object->name();
	$object->name('朝来野智博');
	say $object->name();
	#$object->{'hash'} = 'ハッシュ';	Attempt to access disallowed key 'hash' in a restricted hash at オブジェクト(インスタンス)疑似ハッシュ.pl line 54.
#	say $object->tmp();	# ARRAY(0x7f89ae0de720)
#	my $one = $object->hoge( '配列' );
#	my $two = $object->hoge( '配列1' );
#	say $object->hoge();	# 配列1
#	say $object->hoge();	# 配列1
	$object->tmp('配列1');
	$object->tmp('配列2');
	$object->tmp('配列3');
	say $object->tmp();	# 配列1配列2配列3
	say $object->tmp();	# 配列1配列2配列3
}
main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
