import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class contentPaneの利用 extends JFrame {
	private static final long serialVersionUID = 1L;	// 「WindowEventとWindowListener.java|3 error| 警告:[serial] 直列化可能なクラスWindowEventとWindowListenerには、serialVersionUIDが定義されていません」への対策。
	JPanel contentPane;	// 今回の目的の処理確認(インスタンス生成)。

	public static void main(String[] args){
		new contentPaneの利用( "GUI コンテンツパネルの利用" );
	}

	public contentPaneの利用(String title) {
		super(title);
		setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。

		super.setSize( 400, 300 );	// ウィンドウの大きさ
		super.setVisible( true );	// 可視化
	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
