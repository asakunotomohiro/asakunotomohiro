import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class レイアウトGridLayout基本 extends JFrame {
	private static final long serialVersionUID = 1L;	// 「WindowEventとWindowListener.java|3 error| 警告:[serial] 直列化可能なクラスWindowEventとWindowListenerには、serialVersionUIDが定義されていません」への対策。

	public static void main(String[] args){
		レイアウトGridLayout基本 layout = new レイアウトGridLayout基本( "GUI レイアウトgridLayout" );
		layout.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。
		layout.setSize( 400, 300 );	// ウィンドウの大きさ
		layout.setVisible( true );	// 可視化
	}

	public レイアウトGridLayout基本(String title) {
		super(title);
		JPanel pane = (JPanel)getContentPane();

		// 以下が、今回の目的の処理確認のために、利用するオブジェクト。
		pane.setLayout( new GridLayout( 4, 3) );	// ここでレイアウトを決める(4行3列)。

		for( int ii = 0; ii < 10; ii++ ) {
			pane.add( new JButton( Integer.toString(ii)));	// ボタン生成および配置。
		}
	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
