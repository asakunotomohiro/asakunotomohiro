package perlStudyPodProgramming;
$VERSION = "0.001";
use v5.24;

my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Pod開始";

# POD用の文字コード(どこに記載しても同ファイルで適用される)
=encoding utf-8

=pod

=head1 NAME

# C<=head1 NAME>題名(このファイルについての説明)

=for comment
PODのなかに出力したくないコメントアウト部分は、この形式を使う。

sample.pl - PODの利用勉強プログラム。

=head1 SYNOPSIS

# C<=head1 SYNOPSIS>簡易説明。

=begin text

PODを利用するための簡易プログラム(テキスト表記)。

=end text

=begin html

<strong>PODを利用するための簡易プログラム(HTML表記)。</strong>

=end html

=head1 DESCRIPTION

# C<=head1 DESCRIPTION>詳細説明。

本ファイル(簡易プログラム)にPODを埋め込み、どのような使い方をするのが一般的なのかを示すためのプログラムとして作成した。  
B<※>プログラムそのものは無意味なものになっている。  

=head1 EXAMPLES

# C<=head1 EXAMPLES>使用例。

本ファイルが例であり、PODで変換して確認するよりは、プログラムファイルとして開くのがいいだろう。  

=cut


# 以下、プログラム。

=pod

=head2 asakunoPod()

	asakunoPod($arg1)

この関数は、引数C<$arg1>に<>記号を挟んで出力する。

=over 4

=item 1. C<$arg1> - <>で挟むための引数。

=back

=cut

sub asakunoPod() {
	# 以下、リストの文字列を<>記号で挟む。
	say "@asakuno";
	my @tomohiro = map { "<$_>" } @asakuno;
	say "@tomohiro";
}



# 以下、プログラム。

=pod

=head2 asakunoNotPod()

	asakunoNotPod($arg1, $arg2)

この関数は、引数に{}記号を挟んで出力する。

=over 4

=item 1. C<$arg1> - {}で挟むための引数1つ目。

=item 2. C<$arg2> - {}で挟むための引数2つ目。

=back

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

=pod

=head1 SEE ALSO

# C<=head1 SEE ALSO>他リンク。

L<公式PerlPOD解説ページ|https://perldoc.jp/docs/perl/5.38.0/perlpod.pod>

=head1 BUGS

# C<=head1 BUGS>残作業。

残作業としては詳細な説明をすることだが、、、未定なまま。  

=head1 AUTHOR

# C<=head1 AUTHOR>著者名。

asakunotomohiro

=head1 COPYRIGHT AND LICENSE

# C<=head1 COPYRIGHT AND LICENSE>使用許可証。

copyright (c) 2024 asakunotomohiro

ライセンス内容：自由に使うのはかまわないが、改変後も必ずコピーライトを付けて公開すること。

=cut

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
