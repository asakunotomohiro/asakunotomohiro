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

#	my $combo = $window->insert( ComboBox =>
#		origin => [20, 100],
#		size   => [220, 40],
#		style  => cs::DropDownList,
#		items  => [
#					'Apple',
#					'Banana',
#					decode('utf8', '葡萄'),
#					'Orange',
#				],
#		onChange => sub {
#			my $self = shift;
#			print "selected: ", $self->text, "\n";
#		},
#	);

	my $combo = Prima::ComboBox -> new(
										origin => [20, 100],
										size   => [220, 40],
										style => cs::DropDownList,
#										items => [ 1..10 ],
#										items => [ 1 ],
#										items => [ '1', ],
#										items => [ '1', '2', '3', ],
#										items => [ 'aaa', 'bbb', 'ccc', ],
										items => [ '1', 'aaa', 'bbb', 'ccc', ],
									);
#	$combo -> style( cs::DropDownList );
#	print $combo -> text;
#	$combo -> text;
#	$combo -> text(1);
#	$window -> insert(
#						$combo,
#					);
	$combo -> text('1');

#	$combo->text(decode('utf8', '葡萄'));


	Prima->run;
	say "終了。";
}
&asakunoGUIcomboBox(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
