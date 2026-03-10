package perlStudyForkProgramming;
$VERSION = "0.001";
use v5.24;

my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "forkの実行プログラム。";

package fork::sample;
sub main() {
	my $date = `'date'`;
	chomp $date;
	say "<$date>";			# 2022年 3月16日 水曜日 08時24分56秒 JST

	defined(my $pid = fork) or die "フォーク失敗：$?";	# undefの時のみフォーク失敗(要は、forkコマンド実行失敗)。
	unless( $pid ) {
		# 子プロセス
		sleep(5);
		exec 'date';	# 2022年 3月16日 水曜日 08時25分01秒 JST
		die "失敗(exec date)";	# execコマンドが成功した場合、この行以降実行されない。
	}

	# 親プロセス
	waitpid($pid, 0);
}
&main();


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
