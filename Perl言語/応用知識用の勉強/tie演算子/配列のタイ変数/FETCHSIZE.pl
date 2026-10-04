package perlStudyTiefuncProgramming;
$VERSION = "0.002";
use v5.24;
use Tie::Array;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "配列のタイ変数";

package perlStudyTiefuncProgramming::sample;
our @ISA = 'Tie::StdArray';
sub STORE() {
	my $pkg = shift;
	my $self = shift;
	my $value = shift;
	chomp $value;
	if( $value =~ /[a-zA-Z]+/ ) {
		$pkg->[ $self ] = "\U$value";	# 大文字化
	}
	else{
		$pkg->[ $self ] = "$value";	# アルファベット以外の場合は、そのまま代入。
	}
}

sub FETCH() {
	my $pkg = shift;
	my $self = shift;
	$pkg->[ $self ];
}

sub FETCHSIZE() {
	# タイ配列の要素数を返却するメソッド。
	my $pkg = shift;
	my $count = scalar @{$pkg};

	$count;
	#"朝来野智博";	←☆これを返却した場合数字が返ってくる。
					# 個数を返す必要があるため、数字でしか返せないのだろう。
	#1000;	←☆これならば返却できるが、配列内容が恐ろしいことになった。
}

package perlStudyTiefuncProgramming::main;
sub main() {
	tie my @asakuno, "perlStudyTiefuncProgramming::sample";
	@asakuno = qw( asakuno tomohiro 朝来野 智博 asakunotomohiro 朝来野智博 );
	say "@asakuno";	# ASAKUNO TOMOHIRO 朝来野 智博 ASAKUNOTOMOHIRO 朝来野智博
	say scalar(@asakuno);	# 6
	say $#asakuno;	# 5
}

main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
