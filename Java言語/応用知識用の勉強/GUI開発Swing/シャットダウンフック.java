import java.awt.event.*;
import javax.swing.*;

public class シャットダウンフック extends JFrame {
	private static final long serialVersionUID = 1L;	// 「WindowEventとWindowListener.java|3 error| 警告:[serial] 直列化可能なクラスWindowEventとWindowListenerには、serialVersionUIDが定義されていません」への対策。

	public static void main(String[] args){
		new シャットダウンフック( "GUI シャットダウンフック" );
	}

	public シャットダウンフック(String title) {
		super(title);
		setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。

		Runtime.getRuntime().addShutdownHook(new Shutdown1());	// 今回の目的の処理。
		Runtime.getRuntime().addShutdownHook(new Shutdown2());	// 今回の目的の処理。

		addWindowListener(new WindowEventHandler() );
		setSize( 400, 300 );	// ウィンドウの大きさ
		setVisible(true);
	}

	class Shutdown1 extends Thread {
		// 今回の目的のクラス(メソッド処理)。
		public void run() {
			System.out.println("シャットダウンフック1が呼び出された。");
		}
	}

	class Shutdown2 extends Thread {
		// 今回の目的のクラス(メソッド処理)。
		public void run() {
			System.out.println("シャットダウンフック2が呼び出された。");
		}
	}

	class WindowEventHandler implements WindowListener {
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
			;
		}
		public void windowDeiconified(WindowEvent e) {
			;
		}
		public void windowActivated(WindowEvent e) {
			;
		}
		public void windowDeactivated(WindowEvent e) {
			;
		}
	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
