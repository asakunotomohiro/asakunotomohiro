import java.awt.event.*;
import javax.swing.*;

public class WindowEventとWindowListener extends JFrame {
	private static final long serialVersionUID = 1L;	// 「WindowEventとWindowListener.java|3 error| 警告:[serial] 直列化可能なクラスWindowEventとWindowListenerには、serialVersionUIDが定義されていません」への対策。

	public static void main(String[] args){
		new WindowEventとWindowListener( "GUI WindowEventとWindowListener" );
	}

	public WindowEventとWindowListener(String title) {
		super(title);
		setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。
		addWindowListener(new WindowEventHandler() );
		setSize( 400, 300 );	// ウィンドウの大きさ
		System.out.println("ウィンドウの準備完了");	// 今回の目的の処理確認。
		setVisible(true);	// 今回の目的の処理。
		System.out.println("ウィンドウの表示完了");	// 今回の目的の処理確認。
		setVisible(false);	// 今回の目的の処理。
		setVisible(true);	// 今回の目的の処理。
	}
}

class WindowEventHandler implements WindowListener {
	// 今回の目的のクラス(メソッド処理)。
	// 下記7種類を実装しなければエラーになる。
	public void windowOpened(WindowEvent e) {
		System.out.println("ウィンドウ開く");
	}
	public void windowClosing(WindowEvent e) {
		System.out.println("ウィンドウ閉じる手前");
	}
	public void windowClosed(WindowEvent e) {
		System.out.println("ウィンドウ閉じる実施");
	}
	public void windowIconified(WindowEvent e) {
		System.out.println("ウィンドウ最小化実施");
	}
	public void windowDeiconified(WindowEvent e) {
		System.out.println("ウィンドウ標準化実施");
	}
	public void windowActivated(WindowEvent e) {
		System.out.println("ウィンドウ活性化実施");
	}
	public void windowDeactivated(WindowEvent e) {
		System.out.println("ウィンドウ非活性化実施");
	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
