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

package perlStudyObjectOrientedProgramming::LogMsg;
sub message() {
	my ($pkg, $data) = @_;
	bless { value => $data }, $pkg;
}
sub output() {
	my $self = shift;
	say "$self->{value}";
}

package perlStudyObjectOrientedProgramming::errMsg;
sub message() {
	my ($pkg, $data) = @_;
	bless { errValue => $data }, $pkg;
}
sub output() {
	my $self = shift;
	#warn "$self->{data}";
	#warn $self->{data};
	say STDERR "$self->{errValue}";
}


package perlStudyObjectOrientedProgramming::main;
sub main() {
	my %type = ();

	$type{'type'} = 'LogMsg';
	say "LogMsg：" . &perlStudyObjectOrientedProgramming::asakuno(\%type);

	$type{'type'} = 'errMsg';
	say "errMsg：" . &perlStudyObjectOrientedProgramming::asakuno(\%type);

	$type{'type'} = 'warnMsg';
	say "warnMsg：" . &perlStudyObjectOrientedProgramming::asakuno(\%type);

	say "以下、上記をオブジェクト指向にしたやりかた。";
	#my $objectMsg = &perlStudyObjectOrientedProgramming::message &perlStudyObjectOrientedProgramming::LogMsg('正常メッセージ');
	#my $objectMsg = &message &perlStudyObjectOrientedProgramming::LogMsg('正常メッセージ');
	my $objectMsg = message perlStudyObjectOrientedProgramming::LogMsg('正常メッセージ');
	$objectMsg->output();
	$objectMsg = message perlStudyObjectOrientedProgramming::errMsg('異常メッセージ');
	$objectMsg->output();
}

main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
