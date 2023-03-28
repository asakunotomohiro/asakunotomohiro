import javax.swing.*;

class iconifiedアイコン化jframe {
	public static void main(String[] args){
		JFrame frame = new JFrame ( "GUI iconifiedアイコン化jframe" );

		frame.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。

		frame.setState( JFrame.ICONIFIED );	// アイコン化。
		frame.setIconImage( new ImageIcon( "asakuno.jpg" ).getImage() );	// 画像ファイルを指定(なくてもエラーにならずに動く)。

		frame.setSize( 400, 300 );	// ウィンドウの大きさ
		frame.setVisible( true );	// ウィンドウの可視化

	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
