package objectOrientedProgramming::child;
$VERSION = "0.003";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-3章用(子)";

package child::tomohiro;
use Carp;
BEGIN { push @INC, "."; };
#require 'asakunoParent.pl';
#require 'asakunoParent.pm';
use asakunoParent;
our @ISA = qw( parent::asakuno );	# 継承作業。

sub DESTROY() {
	'プログラム終了。';
}

#sub new() {
#	my $self = shift;
#	$self = ref($self) || $self;
#
#	# インスタンス生成。
#	bless {
#		_name => undef,
#		_editor => undef,
#		@_,
#	}, $self;
#}

#sub main() {
#	my $object = parent::asakuno->new();
#}
#&main();

say "以上(子)。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
