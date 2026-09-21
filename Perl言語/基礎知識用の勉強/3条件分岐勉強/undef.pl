use v5.24;

my @asakuno = (20211205, 20211206, );
my $tomohiro = 20211205;
my $asakuno = 0;

if ( 0 == undef ) {
	say 'undefと0の比較, $asakuno[1]';
}
#	出力結果：undefと0の比較, $asakuno[1]	←☆出力されたため失敗(別物のはずなのに真になる・意図していない結果だろう)。

if ( defined 0 ) {
	say 'undefと0の比較, 出力されたら成功';
}
#	出力結果：undefと0の比較, 出力されたら成功	←☆本来0は偽だが、今回は真になる。

if ( defined $asakuno ) {
	say "出力されるため、成功($asakuno)。";
}
#	出力結果：出力されるため、成功(0)。	←☆変数に0が代入されていても関係なく真になる(値があれば真になるが、本来は0の場合例外として偽になる)。

if ( $asakuno[1] == undef ) {
	say 'undefとの比較成功, $asakuno[1]';
}
#	出力結果：	←☆出力されない(undefではないため、当然のこと)(変数内に値あり)。

if ( $asakuno[2] == undef ) {
	say 'undefとの比較成功, $asakuno[2]';
}
#	出力結果：undefとの比較成功, $asakuno[2]	←☆空文字列で本来偽だが、undefと比較することで真になる。

if ( "$asakuno[2]" == undef ) {
	say 'undefとの比較成功, $asakuno[2]';
}
#	出力結果：undefとの比較成功, $asakuno[2]	←☆空文字列で本来偽だが、undefと比較することで真になる。

if ( "$asakuno[0]" eq undef ) {
	say 'undefとの比較成功, $asakuno[0] eq';
}
#	出力結果：	←☆出力されない(文字列があるのだから当たり前)。

if ( $asakuno[0] eq undef ) {
	say 'undefとの比較成功, $asakuno[0] eq';
}
#	出力結果：	←☆出力されない(文字列があるのだから当たり前)。

if ( $asakuno[2] eq undef ) {
	say 'undefとの比較成功, $asakuno[2] eq';
}
#	出力結果：undefとの比較成功, $asakuno[2] eq	←☆空文字列で本来偽だが、undefと比較することで真になる。

if ( "$asakuno[2]" eq undef ) {
	say 'undefとの比較成功, $asakuno[2] eq';
}
#	出力結果：undefとの比較成功, $asakuno[2] eq	←☆空文字列で本来偽だが、undefと比較することで真になる。

if ( defined "$asakuno[2]" ) {
	say "ここが出力されたら失敗";
}
#	出力結果：ここが出力されたら失敗	←☆文字列として定義されている認識をされた。
#		いわば、この比較方法は失敗。

if ( defined $asakuno[2] ) {
	say "出力されないため、成功。";
}
#	出力結果：	←☆出力されない。

unless ( defined $asakuno[2] ) {
	say "出力されるため、成功。";
}
#	出力結果：	←☆出力されない。

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
