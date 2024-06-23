use utf8;
#binmode STDIN, ':encoding(UTF-8)';
#binmode STDOUT, ':encoding(UTF-8)';
#binmode STDERR, ':encoding(UTF-8)';
#binmode STDOUT, ':decoding(UTF-8)';
#binmode STDERR, ':decoding(UTF-8)';

package tomohiroChild;
$VERSION = "0.003";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング(子)-オブジェクト(インスタンス)ver3.plから参照される。";

use Carp 'verbose';
#BEGIN { push @INC, "."; };
#use asakunoParent;
#use parent -norequire, 'asakunoParent';	# 継承作業(norequireオプション付きでは継承失敗)。
use parent 'asakunoParent';	# 継承作業。
#use parent -norequire, 'asakunoParent';	# 継承作業(子クラスにnewメソッドを追加していないことが原因で利用失敗していた。そう思っていたが、違った。すでに親クラスが読み込まれていた場合に限って、有効なオプションだった。読み込まれていない場合、同時に読み込む必要があるため、オプション付きでは失敗する)。
#our @ISA = qw( chapterThreeProgram );	# 継承作業(指定あっているのか？とりあえず、コメントアウト)。
#our @ISA = qw( asakunoParent );	# 継承作業(完全に失敗なようだ)。

sub new() {
#	my $self = shift;
#	$self = ref($self) || $self;
	my ($class, @args) = @_;	#	←☆上記の書き方よりいいらしいのだが、、、本当か？

	# 親クラスのnewメソッドを呼び出してオブジェクトを生成
	my $self = $class->SUPER::new(@args);

	return $self;
}

sub DESTROY() {
	my $self = shift;
	$self->SUPER::DESTROY();
	say 'プログラム終了。';
}

"以上(子)。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
