package perlStudyObjectOrientedProgramming;
$VERSION = "0.001";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "非オブジェクト指向プログラミング";

sub asakuno() {
	my $type = shift;

	if( $type->{type} eq 'LogMsg' ) {
		return "type == LogMsg";
	}
	elsif( $type->{type} eq 'errMsg' ) {
		return "type == errMsg";
	}
	elsif( $type->{type} eq 'warnMsg' ) {
		return "type == warnMsg";
	}
	else{
		return "？";
	}
}

sub main() {
	my %type = ();

	$type{'type'} = 'LogMsg';
	say "LogMsg：" . &asakuno(\%type);

	$type{'type'} = 'errMsg';
	say "errMsg：" . &asakuno(\%type);

	$type{'type'} = 'warnMsg';
	say "warnMsg：" . &asakuno(\%type);
}

main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
