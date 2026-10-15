import java.awt.event.*;
import javax.swing.*;

//class window_closingイベント挙動確認jframe {
public class window_closingイベント挙動確認jframe extends JFrame {
	private static final long serialVersionUID = 1L;	// 「WindowEventとWindowListener.java|3 error| 警告:[serial] 直列化可能なクラスWindowEventとWindowListenerには、serialVersionUIDが定義されていません」への対策。

	public static void main(String[] args){
		JFrame frame = new JFrame ( "GUI window_closingイベント挙動確認" );

		//frame.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );

		frame.addWindowListener( new WindowAdapter() {
				public void windowClosing( WindowEvent e ) {
					System.exit( 0 );
				}
			}
		);

		frame.setSize( 400, 300 );	// ウィンドウの大きさ
		frame.setVisible( true );	// ウィンドウの可視化

	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
