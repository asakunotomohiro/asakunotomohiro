package perlStudyObjectOrientedProgramming;
$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-オブジェクト";

package instancePackage::asakuno;
sub asakuno() {
	# new(インスタンス)関数。
	my $self = shift;
	my $data = {};

	$data->{name} = undef;	# ハッシュ-名前キー設定
	$data->{position} = [];	# ハッシュ-立場キー設定(値の部分を無名配列リファレンスにしている)

	# インスタンス生成。
	bless $data, $self;
}

sub set_asakuno() {
	my $pkg = shift;
	my @data = @_;

	if( defined wantarray ) {
		my $old = $pkg->{name};	# 書き換え前の値を保存。
		push @{$pkg->{position}}, @data;	# 立場キーのハッシュに無名配列リファレンスがあるため、そこに格納する。
		$old;	# 書き換え前を返却する。
	}
	else{
		push @{$pkg->{position}}, @data;	# 受取手がいない場合、ここの処理が走る。
	}
}

sub get_asakuno() {
	my $pkg = shift;
	my $index = shift;

	if( defined $index ) {
		if( $index =~ /[0-9]*/ ) {
	#say "index：$index";
	#say "@{$pkg->{position}}";
			@{$pkg->{position}}[$index];	# 第2引数($index)の数値を元に要素を取り出す。
		}
	}
	else{
		#shift @{$pkg->{position}};	# 第2引数($index)が空のため、先頭要素を取り出す。
		@{$pkg->{position}}[0];	# 第2引数($index)が空のため、先頭要素を取り出す。
	}
}

sub classname() {
	my $pkg = shift;
	my $ret = ref $pkg
		? ref $pkg
		: 'リファレンスではない($pkg)。';
}

package instancePackage::tomohiro;
our @ISA = qw( instancePackage::asakuno );	# 継承作業。

sub get_tomohiro() {
	my $pkg = shift;
	my $index = shift;

	my $data = $pkg->SUPER::get_asakuno($index);
	"[<$data>]";
}

sub classname() {
	my $pkg = shift;
	my $ret = ref $pkg
		? $$pkg
		: 'リファレンスではない($pkg)。';
}

package perlStudyObjectOrientedProgramming::main;
sub main() {
	my $object = asakuno instancePackage::tomohiro;	# 悪手のインスタンス生成方法。
	say $object->get_asakuno();	# 空文字列(undef)
	$object->set_asakuno('朝来野智博');
	say $object->get_asakuno();	# 朝来野智博
	$object->set_asakuno( qw( asakuno tomohiro ) );
	my $data = $object->get_asakuno(1);	# asakuno
	say "$data";
	say $object->get_asakuno();	# 朝来野智博
	say $object->get_asakuno('2');	# tomohiro

	say '-' x 30;

	my $object = instancePackage::tomohiro->asakuno;	# 好手のインスタンス生成方法。
	say $object->get_asakuno();	# 空文字列(undef)
	$object->set_asakuno('朝来野智博');
	say $object->get_asakuno();	# 朝来野智博
	say $object->get_tomohiro();	# [<朝来野智博>]

	say '<' . '-' x 28 . '>';
		# 新しく作成した場合、当然だが上記とは別物になる。
	my $asakuno = instancePackage::tomohiro->asakuno;	# 好手のインスタンス生成方法。
	say $asakuno->get_asakuno();	# 空文字列(undef)
	$asakuno->set_asakuno( qw( 朝来野 智博) );
	say $asakuno->get_asakuno();	# 朝来野
	say $asakuno->get_tomohiro();	# [<朝来野>]
	say $asakuno->get_asakuno(1);	# 智博
	say $asakuno->get_tomohiro(1);	# [<智博>]

	say '-' x 30;
	say $object->get_asakuno();		# 朝来野智博
	say $object->get_tomohiro();	# [<朝来野智博>]
	say '-' x 30;
	$object->{'hash'} = 'ハッシュ';	# 御法度処理(オブジェクト指向プログラミングから逸脱している)。
	say $object->{'hash'};	# ハッシュ
}
main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
