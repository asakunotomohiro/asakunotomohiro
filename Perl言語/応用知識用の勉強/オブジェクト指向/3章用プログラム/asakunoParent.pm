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
#botu	my %hash = (	# ここでの宣言はほぼ無駄(機能していない？)。
#botu		_name => 'read',
#botu		_editor => 'read/write',
#botu		@_,
#botu	);
	# クラス共通のアクセス権限定義（インスタンスデータとは分離する）
	my %PERMISSIONS = (
		_name   => 'read',
		_editor => 'read/write',
	);
#botu	sub instanceHash() {
#botu		# ボツ関数
#botu		return \%hash;
#botu	}
	sub _accessible() {
		my ($self, $attr, $mode) = @_;
#		$hash{$attr} =~ /$mode/;

		# 権限テーブルに属性が存在し、指定されたモードが含まれているかチェック
		return exists $PERMISSIONS{$attr} && ($PERMISSIONS{$attr} =~ /$mode/);
	}

	sub AUTOLOAD() {
		# ここでゲッターメソッドを定義する。
		#my $self = @_;	# 引数1つを渡すのでは失敗する。	←☆そんなことなかったどころか、@_では失敗する。
		my ($self, $newval) = @_;

		# 以下、ゲッター
#		if( $AUTOLOAD =~ /.*::get(_\w+)/ && $self->_accessible($1, 'read') ) {
#			my $attr_name = $1;
#			say $_[0]->{$attr_name};
#			*{$AUTOLOAD} = sub { return $_[0]->{$attr_name} };
#			return $self->{$attr_name};
#		}
#botu		$AUTOLOAD =~ /.*::get(_\w+)/ and $self->_accessible($1, 'read') and return $self->{$1};
		# 以下、ゲッター処理(get_xxx)
		if ($AUTOLOAD =~ /.*::get(_\w+)/) {
			my $attr = $1;
			if ($self->_accessible($attr, 'read')) {
				return $self->{$attr};
			}
			croak "読み取り権限がありません: $attr";
		}

		# 以下、セッター
#		if( $AUTOLOAD =~ /.*::set(_\w+)/ && $self->_accessible($1, 'write') ) {
#			my $attr_name = $1;
#			*{$AUTOLOAD} = sub { $_[0]->{$attr_name} = $_[1]; return };
#			$self->{$1} = $newval;
#			return;
#		}
#botu		$AUTOLOAD =~ /.*::set(_\w+)/ and $self->_accessible($1, 'write') and return do {$self->{$1} = $newval; return };
		# 以下、セッター処理(set_xxx)
		if ($AUTOLOAD =~ /.*::set(_\w+)/) {
			my $attr = $1;
			if ($self->_accessible($attr, 'write')) {
				$self->{$attr} = $newval;
				return $self->{$attr};
			}
			croak "書き込み権限がありません: $attr";
		}

		# プログラム終了時の自動クリーンアップ用メソッドを拾わないようにする。
		return if $AUTOLOAD =~ /::DESTROY$/;

		# 現在のオートロードメソッドの役割は、ゲッターとセッターを自動生成することに特化している(そのため、それ以外の呼び出しでは強制終了する)。  
		croak "不明メソッド：$AUTOLOAD";
	}

	my $_count = 0;
	sub get_count() {
#		$_count
		return $_count;
	}
	my $_incrementCount = sub {
		# クロージャにより、関数の存在を隠蔽している。
		++$_count
	};

	sub new() {
#		my $self = shift;
#		$self = ref($self) || $self;
##		my $instance = instanceHash();
#		$_incrementCount->();
#
#		# インスタンス生成。
##		bless {
##			_name => undef,
##			_editor => 'vi',
##			@_,
##		}, $self;
#		bless \%hash, $self;
		my $class = shift;
		$class = ref($class) || $class;
#		$_count++;
		$_incrementCount->();

		# インスタンスごとに独立したハッシュを生成する
		my $self = {
			_name   => 'Default Name',
			_editor => 'Default Editor',
		};

		return bless $self, $class;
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
