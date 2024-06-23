use utf8;
#binmode STDIN, ':encoding(UTF-8)';
#binmode STDOUT, ':encoding(UTF-8)';
#binmode STDERR, ':encoding(UTF-8)';
#binmode STDOUT, ':decoding(UTF-8)';
#binmode STDERR, ':decoding(UTF-8)';

package perlStudyObjectOrientedProgramming;
$VERSION = "0.003";
use v5.24;

my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-オブジェクト";

#use lib './応用知識用の勉強/オブジェクト指向/3章用プログラム';	# asakunoParent.pmファイルがあるディレクトリごとファイルを読み込む。
use lib './応用知識用の勉強/オブジェクト指向/chapterThreeProgram';	# asakunoParent.pmファイルがあるディレクトリごとファイルを読み込む。

#print "カレントディレクトリ：", `pwd`;	# ←☆ここを起点に、上記の相対Pathがつながる。
print "カレントディレクトリ：", Encode::decode('UTF-8', `pwd`);	# ←☆ここを起点に、上記の相対Pathがつながる。

#use asakunoParent;	←☆親クラス。
use tomohiroChild;	# 子クラス。
#use chapterThreeProgram;
#use chapterThreeProgram::asakunoParent;
#use objectOrientedProgramming::parent;
#use parent::asakuno;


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

	#my $object = chapterThreeProgram->new;
	#my $object = chapterThreeProgram::tomohiroChild->new;
	#
	#my $object = tomohiroChild->new;	←☆呼び出せず、エラーになった(継承できていないのが原因だろう)。
	#my $object = asakunoParent->new;	←☆呼び出せた。
	# 以下、use parent -norequire, 'Animal';を追記後の実施。
	my $object = tomohiroChild->new;
	say $object->showEditor();	# read/write
	$object->set_editor('vim');	#	←☆引数に名前を渡す。
	say $object->showEditor();	# vim
#	say $object->_count();	# 不明メソッド：tomohiroChild::_count at 〜
	say $object->_accessible();	# 1
	say $object->get_count();	# 1
	my $objec2 = tomohiroChild->new;
	say $objec2->get_count();	# 2
	say $object->get_count();	# 2
	my $objec3 = tomohiroChild->new;
	say $object->get_count();	# 3
	my $objecP = asakunoParent->new;
	$objecP->readOnly('オブジェクト親');
	undef $objec3;
	say $object->get_count();	# 3	←☆なぜ、減らない？	←☆本物の破棄は手動でできない(しかし、手動で破棄しておくことで、あとは待つだけになる)。
say '-' x 30;
	my $objec4 = tomohiroChild->new;
	say $objec4->get_count();	# 4
	$objec4->release();	# 解放したつもり。
	say $objec4->get_count();	# 3
say '-' x 30;
	say $object->{_editor};	# vim	←☆直接値を触れるようになっているのは製造失敗(隠蔽ができていない)。
#	$object->set_test('2024/04/07(日)');	# 不明メソッド：tomohiroChild::set_test at 〜
#	say $object->get_test();	# 不明メソッド：tomohiroChild::get_test at 〜
	$object->readOnly('引数1', '引数2');
	undef $object;	# プログラム終了。
#	say $object->showEditor();	# Can't call method "showEditor" on an undefined value at 〜
}
main();

print "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
