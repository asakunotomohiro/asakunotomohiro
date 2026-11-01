import java.awt.*;	// 他のプログラムに比べて範囲が広くなっているわけではないようだ。
import java.awt.event.*;
import javax.swing.*;

public class コンポーネント位置サイズ占有矩形の取得 extends JFrame {
	private static final long serialVersionUID = 1L;	// 「WindowEventとWindowListener.java|3 error| 警告:[serial] 直列化可能なクラスWindowEventとWindowListenerには、serialVersionUIDが定義されていません」への対策。

	public static void main(String[] args){
		new コンポーネント位置サイズ占有矩形の取得( "GUI コンポーネント位置の取得・サイズの取得・占有矩形の取得" );
	}

	public コンポーネント位置サイズ占有矩形の取得(String title) {
		super(title);
		setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。

		addComponentListener(new ComponentEventHandler() );	// 今回の目的の処理確認。
		addWindowListener(new WindowEventHandler() );	// (ちょっと違うけど)今回の目的のメソッド。

		setLocation( 136, 127 );	// ウィンドウの位置。
		setSize( 400, 300 );	// ウィンドウの大きさ

		System.out.println("ウィンドウの準備完了");
		setVisible(true);
		System.out.println("ウィンドウの表示完了");
		setVisible(false);
		setVisible(true);
	}
}

class ComponentEventHandler implements ComponentListener {
	// 今回の目的のクラス(メソッド処理)。
	// 下記4種類を実装しなければエラーになる。
	public void componentMoved(ComponentEvent e) {
		System.out.println("ウィンドウの移動");
	}

	public void componentResized(ComponentEvent e) {
		System.out.println("ウィンドウのサイズ変更");
	}

	public void componentShown(ComponentEvent e) {
		System.out.println("ウィンドウの表示");
	}

	public void componentHidden(ComponentEvent e) {
		System.out.println("ウィンドウの非表示");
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
