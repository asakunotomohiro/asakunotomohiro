package perlStudyPodProgramming;
$VERSION = "0.001";
use v5.24;

my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Pod開始";

=encoding utf-8

=head1 PODの利用勉強プログラム。

sample.pl - 簡単な関数を提示した例

=head1 FUNCTIONS

=head2 asakunoPod()

	asakunoPod()

この関数は、引数に<>記号を挟んで出力する。

=cut

sub asakunoPod() {
	# 以下、リストの文字列を<>記号で挟む。
	say "@asakuno";
	my @tomohiro = map { "<$_>" } @asakuno;
	say "@tomohiro";
}

=head2 asakunoNotPod()

	asakunoNotPod()

この関数は、引数に{}記号を挟んで出力する。

=cut

sub asakunoNotPod() {
	my @tomohiro;
	# 以下、リストの文字列を<>記号で挟む。
	say "@asakuno";	# 朝来野 智博 朝来野智博
	foreach my $value (@asakuno) {
		push @tomohiro, "{$value}";
	}
	say "@tomohiro";	# <朝来野> <智博> <朝来野智博>

	say "以降、Mapを使う。";
	&asakunoPod();
}
&asakunoNotPod();

=head1 著者

asakunotomohiro

=cut

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
