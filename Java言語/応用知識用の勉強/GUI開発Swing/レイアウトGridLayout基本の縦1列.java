import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class レイアウトGridLayout基本の縦1列 extends JFrame {
	private static final long serialVersionUID = 1L;	// 「WindowEventとWindowListener.java|3 error| 警告:[serial] 直列化可能なクラスWindowEventとWindowListenerには、serialVersionUIDが定義されていません」への対策。

	public static void main(String[] args){
		レイアウトGridLayout基本の縦1列 layout = new レイアウトGridLayout基本の縦1列( "GUI レイアウトgridLayout" );
		layout.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。
		layout.setSize( 400, 300 );	// ウィンドウの大きさ
		layout.setVisible( true );	// 可視化
	}

	public レイアウトGridLayout基本の縦1列(String title) {
		super(title);
		JPanel pane = (JPanel)getContentPane();

		// 以下が、今回の目的の処理確認のために、利用するオブジェクト。
		//pane.setLayout( new GridLayout( 8, 1) );	// ここでレイアウトを決める(8行1列)。	←☆要は、縦に長い(10個のボタンのうち、2個は指定していないのだが、どこに配置される？)。
		//	答え：気にせずに10個配置される。そして、なぜか2列に分割される。
		pane.setLayout( new GridLayout( 10, 1) );	// ここでレイアウトを決める(8行1列)。	←☆要は、縦に長い。

		for( int ii = 0; ii < 10; ii++ ) {
			pane.add( new JButton( Integer.toString(ii)));	// ボタン生成および配置。
		}
	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
