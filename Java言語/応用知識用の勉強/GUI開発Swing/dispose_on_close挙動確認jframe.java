import javax.swing.*;

//class dispose_on_close挙動確認jframe {
public class dispose_on_close挙動確認jframe extends JFrame {
	private static final long serialVersionUID = 1L;	// 「WindowEventとWindowListener.java|3 error| 警告:[serial] 直列化可能なクラスWindowEventとWindowListenerには、serialVersionUIDが定義されていません」への対策。

	public static void main(String[] args){
		JFrame frame = new JFrame ( "GUI dispose_on_close引数挙動確認" );

		frame.setDefaultCloseOperation( JFrame.DISPOSE_ON_CLOSE );

		frame.setSize( 400, 300 );	// ウィンドウの大きさ
		frame.setVisible( true );	// ウィンドウの可視化

	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
