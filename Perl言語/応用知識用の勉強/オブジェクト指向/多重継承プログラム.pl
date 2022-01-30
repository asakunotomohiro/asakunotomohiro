package perlStudyObjectOrientedProgramming;
$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-多重継承";

package package::asakuno;
sub asakuno() {
	return "asakuno::asakuno";
}
sub output() {
	return "asakuno::output";
}

package package::tomohiro;
sub tomohiro() {
	return "tomohiro::tomohiro";
}
sub output() {
	return "tomohiro::output";
}

package asakunotomohiro;
our @ISA = qw( package::asakuno package::tomohiro );	# 多重継承作業。

sub new {
	bless{};
}

#sub output() {
#	'asakunotomohiro::output'
#}

package perlStudyObjectOrientedProgramming::main;
sub main() {
	my $objectAsakuno = asakuno package::asakuno( qw(asakuno) );
	my $objectTomohiro = tomohiro package::tomohiro( qw(asakuno) );
	my $objectAsakunoTomohiro = new asakunotomohiro( qw(asakuno) );
	#say $objectAsakuno->output();
	#	Can't locate object method "output" via package "asakuno::asakuno" (perhaps you forgot to load "asakuno::asakuno"?) at 多重継承プログラム.pl line 39.

	say $objectAsakunoTomohiro->asakuno();	# asakuno::asakuno
	say $objectAsakunoTomohiro->tomohiro();	# tomohiro::tomohiro
	say $objectAsakunoTomohiro->output();	# asakuno::output	←☆最初に継承したのを呼び出す。

	@asakunotomohioro::ISA = qw( package::tomohiro package::asakuno );
	say $objectAsakunoTomohiro->output();	# asakuno::output	←☆出力結果が同じになっている・・・可笑しい。

	@ISA = qw( package::tomohiro package::asakuno );
	say $objectAsakunoTomohiro->output();	# tomohiro::output	←☆パッケージ名を付けずに代入したら意図した結果になった(どういうこと？)。

	say "継承階層構造から探さずに、意図したパッケージから探し出すようにして欲しい場合は、そのパッケージ名を付けて呼び出す";
	say $objectAsakunoTomohiro->output();	# tomohiro::output
	say $objectAsakunoTomohiro->package::asakuno::output();	# asakuno::output

	say "スーパークラス";
	#say $objectAsakunoTomohiro->SUPER::output();
	#	Can't locate object method "output" via package "perlStudyObjectOrientedProgramming::main" at 多重継承プログラム.pl line 61.
}
sub output() {
	'main::output'
}

main();


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
