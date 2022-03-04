package objectOrientedProgramming::parent;
$VERSION = "0.003";
use v5.24;
BEGIN { push @INC, "."; };


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-3章用(親)";

package parent::asakuno;
sub new() {
	my $self = shift;
	$self = ref($self) || $self;
#	my $data = {};	 # ハッシュ変数の準備

#	$data->{_name} = undef;	# ハッシュ-名前キー設定
#	$data->{_position} = [];	# ハッシュ-立場キー設定(値の部分を無名配列リファレンスにしている)
#	$data->

	# インスタンス生成。
	bless {
		_name => undef,
		_editor => undef,
		@_,
	}, $self;
}


say "以上(親)。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
