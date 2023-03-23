import javax.swing.*;

class dispose_on_close挙動確認jframe {
	public static void main(String[] args){
		JFrame frame = new JFrame ( "GUI dispose_on_close引数挙動確認" );

		frame.setDefaultCloseOperation( JFrame.DISPOSE_ON_CLOSE );

		frame.setSize( 400, 300 );	// ウィンドウの大きさ
		frame.setVisible( true );	// ウィンドウの可視化

	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
