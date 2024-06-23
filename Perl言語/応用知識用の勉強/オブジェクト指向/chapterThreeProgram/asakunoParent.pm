use utf8;
#binmode STDIN, ':encoding(UTF-8)';
binmode STDOUT, ':encoding(UTF-8)';
binmode STDERR, ':encoding(UTF-8)';
#binmode STDOUT, ':decoding(UTF-8)';
#binmode STDERR, ':decoding(UTF-8)';

package asakunoParent;
$VERSION = "0.003";
use v5.24;
#BEGIN { push @INC, "."; };


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング(親)-オブジェクト(インスタンス)ver3.plから参照される。";

#use Carp;	# パッケージ外に出した場合、利用できなくなる。
use Carp qw'croak verbose';
use vars '$AUTOLOAD';	# strictの検査対象外。

BEGIN {
	my $_farg = \&Carp::format_arg;
#触るな	my $_trace = \&Carp::ret_backtrace;
	no warnings 'redefine';
	*Carp::format_arg = sub {
		my $arg = shift;
		if( ref($arg) ) {
			# リファレンスの場合は、処理を飛ばす。
#print "親リファレンス：($arg)\n";
		}
		else {
#print "親ノンリファレンス：$arg\n";
			my $org = $_farg->($arg);
#			my $decodeStr = '';
#不要			$_farg->($arg) =~ s#\\x\{([0-9a-f]{4,})\}#$1 =~ /([0-9a-f]{4,})/ ? $decodeStr = Encode::decode('UTF-8', $0)||exit : quotemeta pack 'U*', hex $1#egr;
			#return "\"".$arg."\"";
			$org =~ s/\\x\{([0-9a-f]+)\}/quotemeta pack 'U*', hex $1/eg;
#今回不要	my $unicode_string = Encode::decode("UTF-8", $org);
#my $unicode_string = $org;
#print $unicode_string, $decodeStr;
			return $org;
#			return $unicode_string;
															# オプション
															#	e：置換部分をPerlの式として実行。
															#	g：全てのマッチ箇所に適用。
															#	r：元の文字列を破壊せずに置換処理を行う。
		}
	};
	use warnings 'redefine';
}

#BEGIN {
#	my $_trace = \&Carp::ret_backtrace;
#	no warnings 'redefine';
#	*Carp::ret_backtrace = sub {
##		binmode STDIN, ':decoding(UTF-8)';
##		binmode STDOUT, ':decoding(UTF-8)';
##		binmode STDERR, ':decoding(UTF-8)';
##		$Carp::Internal{Encode} = 1;
##		use open ':encoding(utf8)';
##モジュール不足		Encode::Locale::decode_argv();
#		my ( $ii, @error ) = @_;
#		$ii += 2;
#		my %info = Carp::caller_info($ii);
#		$info{file} = Encode::decode('UTF-8', $info{file});#	←☆ここでの書き換えは成功するが、結局呼び出した先で新規取得するため、ここでの書き換えが無駄になる。
##print "\t\t$info{file}";
#		$ii--;
#		$_trace->($ii, @error);
#	};
#	use warnings 'redefine';
#}
BEGIN {
	# https://perldoc.jp/docs/perl/5.30.0/perlunicode.pod#When32Unicode32Does32Not32Happen
	#	caller_infoメソッドをいじくるなと言うことがこのURL先に記載されている(直接の記載はないけど)。
	my $_trace = \&Carp::caller_info;
	no warnings 'redefine';
	*Carp::caller_info = sub {
		my $ii = shift(@_) + 1;
		my %call_info;
		my $cgc = Carp::_cgc();
		{
			# Some things override caller() but forget to implement the
			# @DB::args part of it, which we need.  We check for this by
			# pre-populating @DB::args with a sentinel which no-one else
			# has the address of, so that we can detect whether @DB::args
			# has been properly populated.  However, on earlier versions
			# of perl this check tickles a bug in CORE::caller() which
			# leaks memory.  So we only check on fixed perls.
			@DB::args = \$ii if Carp::CALLER_OVERRIDE_CHECK_OK;
			package DB;
			@call_info{
				qw(pack file line sub has_args wantarray evaltext is_require) }
				= $cgc ? $cgc->($ii) : caller($ii);
		}
	 
		unless ( defined $call_info{file} ) {
			return ();
		}
	 
		my $sub_name = Carp::get_subname( \%call_info );
#		if ( $call_info{has_args} ) {
#			# Guard our serialization of the stack from stack refcounting bugs
#			# NOTE this is NOT a complete solution, we cannot 100% guard against
#			# these bugs.  However in many cases Perl *is* capable of detecting
#			# them and throws an error when it does.  Unfortunately serializing
#			# the arguments on the stack is a perfect way of finding these bugs,
#			# even when they would not affect normal program flow that did not
#			# poke around inside the stack.  Inside of Carp.pm it makes little
#			# sense reporting these bugs, as Carp's job is to report the callers
#			# errors, not the ones it might happen to tickle while doing so.
#			# See: https://rt.perl.org/Public/Bug/Display.html?id=131046
#			# and: https://rt.perl.org/Public/Bug/Display.html?id=52610
#			# for more details and discussion. - Yves
#			#		　・・・(処	理)・・・
#			#			・・・(略)・・・というか、削除した。
#			#		　・・・(処	理)・・・
#			# Push the args onto the subroutine
#			$sub_name .= '(' . join( ', ', @args ) . ')';
#		}
		$call_info{sub_name} = $sub_name;
		$call_info{file} = Encode::decode('UTF-8', $call_info{file});	# ここの処理を追加。
		return wantarray() ? %call_info : \%call_info;
	}
}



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
		say 'destroy';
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

"以上(親)。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
