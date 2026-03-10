package perlStudyExecProgramming;
$VERSION = "0.001";
use v5.24;

# TODO: [ ] 子プロセスの終了を親プロセスが検知する方法を調べる(`waitpid($pid, 0);`であっている？)。
#			https://perldoc.jp/docs/perl/5.14.1/perlfaq8.pod
#			execコマンドを使った場合、検知できない？
# TODO: [ ] 子プロセスによる変数変更を親プロセスに反映する方法を調べる。
# TODO: [ ] パイプとの組み合わせも調べる。



my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "execとforkの組み合わせ実行プログラム(WindowsOSはforkに未対応：疑似対応)。";
	# fork.plと同じ内容。

package execANDfork::sample;
sub main() {
	my $date = `'date'`;
	chomp $date;
	$date = "<$date>";
	say $date;	# dateコマンドが実行される(これはOS依存)	←☆バッククォート実行結果。

	my $pid = fork;
	die "フォーク失敗：$?" unless defined $pid;	# undefの時のみフォーク失敗(要は、forkコマンド実行失敗)。
	if($pid) {
		# ここを親プロセスが実行する(forkの戻り値が0以外であるため)。
		say "親プロセス実行(子プロセスID：$pid)<$date>";
	}
	else {
		# 子プロセス実行(親プロセスはここにはこれない)。
		sleep 2;
#		exec 'date';	OSのdateコマンドがそのまま実行できると言うことか？
		exec 'date';
#		exec "$date";	# sh: -c: line 0: syntax error near unexpected token `newline'
#						# sh: -c: line 0: `<Tue Mar 10 17:51:16 JST 2026>'
		say '子プロセスとして実行できない行。';
		die "失敗(exec date)$!";	# execコマンドが成功した場合、この行以降(子プロセスとして)実行されない。
	}

	waitpid($pid, 0);	# 親プロセスが子プロセス実行終了を待機する(待機していないように思う)。

	say "子プロセス終了($pid)<$date>";	# 子プロセス実行に無関係で、この行は実行される。
		# execコマンド単体の場合は、実行箇所以降実行されなかったが、今回は実行されている(それが組み合わせる理由なのだろう)。
}
&main();


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
