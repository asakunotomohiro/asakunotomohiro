import java.awt.event.*;
import javax.swing.*;

public class dialog_In_window_closingEvent4jframe extends JFrame {
	private static final long serialVersionUID = 1L;	// 「WindowEventとWindowListener.java|3 error| 警告:[serial] 直列化可能なクラスWindowEventとWindowListenerには、serialVersionUIDが定義されていません」への対策。

	public static void main(String[] args){
		new dialog_In_window_closingEvent4jframe ( "GUI window_closingイベント挙動確認(ダイアログにて終了確認)" );
	}

	public dialog_In_window_closingEvent4jframe( String title ) {
		super( title );
		setDefaultCloseOperation( JFrame.DO_NOTHING_ON_CLOSE );
		addWindowListener( new WindowClosing() );
		setSize( 400, 300 );	// ウィンドウの大きさ
		setVisible( true );	// ウィンドウの可視化
	}

	class WindowClosing extends WindowAdapter {
		public void windowClosing( WindowEvent e ) {
			int ans = JOptionPane.showConfirmDialog( dialog_In_window_closingEvent4jframe.this, "終了しますか？");
			if( ans == JOptionPane.YES_OPTION ) {
				System.exit( 0 );
			}
		}

	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
