package objectOrientedProgramming::parent;
$VERSION = "0.003";
use v5.24;
BEGIN { push @INC, "."; };


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-3章用(親)";

package parent::asakuno;
use Carp;	# パッケージ外に出した場合、利用できなくなる。
use vars '$AUTOLOAD';	# strictの検査対象外。

{
	my %hash = (	# ここでの宣言はほぼ無駄(機能していない？)。
		_name => undef,
		_editor => 'vi',
		@_,
	);
	sub instanceHash() {
		# ボツ関数
		return \%hash;
	}
	sub _accessible() {
		exists $hash{$_[1]};
	}

	sub AUTOLOAD() {
		# ここでゲッターメソッドを定義する。
		#my $self = @_;	# 引数1つを渡すのでは失敗する。	←☆そんなことなかったどころか、@_では失敗する。
		my $self = shift;

		#say "呼び出しメソッド名：$AUTOLOAD";
		$AUTOLOAD =~ /.*::get(_\w+)/	# 属性名取りだし。
			or croak "メソッドが存在しない：$AUTOLOAD";	# getから始まらないメソッドの場合に呼び出される(hoge)。
#		exists $self->{$1}	# 属性を探す。
#			or croak "属性が存在しない：$1";
		$self->_accessible($1)	# getから始まるがそれ以降に存在しない変数の場合に呼び出される(例：get_hoge)。
			or croak "属性発見できず($1)。";
		$self->{_read_count}++;	# 本メソッドの呼び出し回数を数える。  

		return $self->{$1};	# 属性を返す。
	}

	my $_count = 0;
	sub get_count() {
		$_count
	}
	my $_incrementCount = sub {
		# クロージャにより、関数の存在を隠蔽している。
		++$_count
	};

	sub new() {
		my $self = shift;
		$self = ref($self) || $self;
#		my $instance = instanceHash();
		$_incrementCount->();

		# インスタンス生成。
#		bless {
#			_name => undef,
#			_editor => 'vi',
#			@_,
#		}, $self;
		bless \%hash, $self;
	}
}

sub readOnly() {
	my ($self, @tmp) = @_;

	croak "読み取り専用-引数不要(@tmp)" if @tmp > 0;
}

sub showEditor() {
	my ($self, @tmp) = @_;
	&readOnly;	# この呼び出し方をすることで、引数も自動的に渡る？

	return $self->{_editor};
}

sub set_editor() {
	my ($self, $editor, @option) = @_;
	$self->{_editor} = $editor if $editor;

	return ($self->{_editor}, );
}

say "以上(親)。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
