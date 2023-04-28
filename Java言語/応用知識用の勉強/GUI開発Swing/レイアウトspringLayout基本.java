import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

/*	インポートにより、記述量を減らした。 */
import static javax.swing.SpringLayout.EAST;	// 東
import static javax.swing.SpringLayout.WEST;	// 西
import static javax.swing.SpringLayout.SOUTH;	// 南
import static javax.swing.SpringLayout.NORTH;	// 北
/*
 *		北
 *	西		東
 *		南
 */

public class レイアウトspringLayout基本 extends JFrame {
	private static final long serialVersionUID = 1L;	// 「WindowEventとWindowListener.java|3 error| 警告:[serial] 直列化可能なクラスWindowEventとWindowListenerには、serialVersionUIDが定義されていません」への対策。

	public static void main(String[] args){
		レイアウトspringLayout基本 layout = new レイアウトspringLayout基本();
		layout.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。
		layout.setTitle( "GUI レイアウトspringLayout" );	// タイトル(なぜここで宣言する？)。
		layout.setSize( 400, 300 );	// ウィンドウの大きさ
		layout.setVisible( true );	// 可視化
	}

	public レイアウトspringLayout基本() {
		SpringLayout layout = new SpringLayout();	// 今回の目的の処理(宣言)。
		Container pane = getContentPane();	// なぜ他と宣言方法が異なる？
		pane.setLayout( layout );
		JButton bt1 = new JButton( "1つ目" );	// ボタン生成。
		JButton bt2 = new JButton( "2つ目" );	// ボタン生成。
		JButton bt3 = new JButton( "3つ目" );	// ボタン生成。
		pane.add( bt1 );	// ボタン配置。
		pane.add( bt2 );	// ボタン配置。
		pane.add( bt3 );	// ボタン配置。

		// 以下が、今回の目的の処理確認のために、コンテナに配置するオブジェクト。
		layout.putConstraint( NORTH, bt1, 50, NORTH, pane );	// ここでレイアウトを決める。
		layout.putConstraint( WEST, bt1, 80, WEST, pane );	// ここでレイアウトを決める。
		layout.putConstraint( NORTH, bt2, 20, NORTH, pane );	// ここでレイアウトを決める。
		layout.putConstraint( WEST, bt2, 30, WEST, bt1 );	// ここでレイアウトを決める。
		layout.putConstraint( NORTH, bt3, 70, SOUTH, bt2 );	// ここでレイアウトを決める。
		layout.putConstraint( WEST, bt3, 0, WEST, bt2 );	// ここでレイアウトを決める。
	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
