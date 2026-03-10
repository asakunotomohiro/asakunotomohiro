package perlStudyExecProgramming;
$VERSION = "0.001";
use v5.24;

my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "execとforkの組み合わせ実行プログラム(WindowsOSはforkに未対応)。";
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
	}
	else {
		# 子プロセス実行(親プロセスはここにはこれない)。
		sleep 2;
		exec 'date';
		die "失敗(exec date)$!";	# execコマンドが成功した場合、この行以降(子プロセスとして)実行されない。
	}

	waitpid($pid, 0);	# 親プロセスが子プロセス実行終了を待機する。

	say '子プロセス終了';	# 子プロセス実行に無関係で、この行は実行される。
}
&main();


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
