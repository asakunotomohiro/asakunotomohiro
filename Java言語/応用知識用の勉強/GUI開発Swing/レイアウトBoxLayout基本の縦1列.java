import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class レイアウトBoxLayout基本の縦1列 extends JFrame {
	private static final long serialVersionUID = 1L;	// 「WindowEventとWindowListener.java|3 error| 警告:[serial] 直列化可能なクラスWindowEventとWindowListenerには、serialVersionUIDが定義されていません」への対策。

	public static void main(String[] args){
		レイアウトBoxLayout基本の縦1列 layout = new レイアウトBoxLayout基本の縦1列( "GUI レイアウトboxLayout" );
		layout.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。
		layout.setSize( 400, 300 );	// ウィンドウの大きさ
		layout.setVisible( true );	// 可視化
	}

	public レイアウトBoxLayout基本の縦1列(String title) {
		super(title);
		JPanel pane = (JPanel)getContentPane();

		// 以下が、今回の目的の処理確認のために、利用するオブジェクト。
		pane.setLayout( new BoxLayout( pane, BoxLayout.Y_AXIS));	// ここでレイアウトを決める(縦1列)。

		for( int ii = 0; ii < 10; ii++ ) {
			JButton bt = new JButton( Integer.toString(ii));	// ボタン生成。
			//縦では指定が無視される。	bt.setPreferredSize( new Dimension( 240, 25));	// ボタンの大きさ決め。
			pane.add( bt );	// ボタン配置。
		}
	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
