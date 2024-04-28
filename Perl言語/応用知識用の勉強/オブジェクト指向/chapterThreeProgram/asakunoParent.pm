package asakunoParent;
$VERSION = "0.003";
use v5.24;
#BEGIN { push @INC, "."; };


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング(親)-オブジェクト(インスタンス)ver3.plから参照される。";

use Carp;	# パッケージ外に出した場合、利用できなくなる。
use vars '$AUTOLOAD';	# strictの検査対象外。

{
	my %hash = (	# ここでの宣言はほぼ無駄(機能しているだけでなく、直接触れるようになっている)。
		_name => 'read',
		_editor => 'read/write',
		@_,
	);
	sub instanceHash() {
		# ボツ関数
		return \%hash;
	}
	sub _accessible() {
		my ($self, $attr, $mode) = @_;
		$hash{$attr} =~ /$mode/;
	}

	sub AUTOLOAD() {
		# ここでゲッターメソッドを定義する。	←☆私にはまだ早かった実装のようで、全く使い方が理解できていない。
		my ($self, $newval) = @_;

		# 以下、ゲッター
		$AUTOLOAD =~ /.*::get(_\w+)/ and $self->_accessible($1, 'read') and return $self->{$1};

		# 以下、セッター
		$AUTOLOAD =~ /.*::set(_\w+)/ and $self->_accessible($1, 'write') and return do {$self->{$1} = $newval; return };

		# 現在のオートロードメソッドの役割は、ゲッターとセッターを自動生成することに特化している(そのため、それ以外の呼び出しでは強制終了する)。  
		croak "不明メソッド：$AUTOLOAD";
	}

	my $_count = 0;
	sub get_count() {
		$_count
	}
	my $_incrementCount = sub {
		# クロージャにより、関数の存在を隠蔽している(隠蔽できているとは思っていない)。
		++$_count
	};

	my $_decrementCount = sub {
		# クロージャにより、関数の存在を隠蔽している。
		$_count--;
		say '_decrementCount', $_count;
	};

	sub release{
		$_count--;
		my $self = shift;
		$self = ref($self) || $self;
		$self->DESTROY();
		undef $self;	# 破棄。	←☆無駄な処理(やりたいことは実態となったオブジェクトであり、クラス名ではない・・・と思っている)。
				# 本来は、undefで破棄できるのだが、確実に手動で破棄させる方法は用意されていない。
#		say 'release', $_count, $self;
#		'破棄失敗';
	};

	sub new() {
		my $self = shift;
		$self = ref($self) || $self;
		$_incrementCount->();

		# インスタンス生成。
		bless \%hash, $self;
	}

	sub DESTROY() {	#	←☆単体で呼ばないような関数の説明書が必須になるだろう。
		say 'say';
#		$_decrementCount->();	#	←☆呼び出され、実行されるのだが、なぜか減らない(破棄は、実装依存のようで、確実に実行される保証がないようだ)。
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
