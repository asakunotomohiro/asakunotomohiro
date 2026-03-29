package perlStudyguiPrimaButton;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application);
use Prima::ComboBox;
#use Encode;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発でのコンボボックス";

sub asakunoGUIcomboBox() {
	my $window = Prima::MainWindow->new(
		text => 'タイトル',
		font => {	# 効果をなさず、日本語が文字化けする。
			name => 'Arial Unicode MS',
#botu			name => 'fonts-vlgothic',
			size => 14,
		},
		size => [300, 200],
	);

	my $combo = $window->insert( ComboBox =>
		origin => [20, 100],
		size   => [220, 40],
		style  => cs::DropDownList,
		items  => [
					'Apple',
					'Banana',
					decode('utf8', '葡萄'),
					'Orange',
				],
		onChange => sub {
			my $self = shift;
			print "selected: ", $self->text, "\n";
			# ※表示するときは、エンコードが必須？
			# Wide character in print at ComboBox.pl line 40.
		},
	);

	$combo->text(decode('utf8', '葡萄'));

#		単体起動だが、フォント指定について以下のエラーが発生する。
#			X Error: BadValue (integer parameter out of range for operation), request: 45(X_OpenFont), after unix/corefont.c:914
#		そのため、単体起動については不可能扱いする。
#	my $combo = Prima::ComboBox-> new(
#									style => cs::DropDown,
#									items => [ 1 .. 10 ],
#									font => { name => 'Fixed', size => 12 },
#								);
#	$combo-> style( cs::DropDownList );
#	print $combo-> text(3);

	Prima->run;
	say "終了。";
}
&asakunoGUIcomboBox(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
