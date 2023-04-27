import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class レイアウトborderLayoutの均等縦1列 extends JFrame {
	private static final long serialVersionUID = 1L;	// 「WindowEventとWindowListener.java|3 error| 警告:[serial] 直列化可能なクラスWindowEventとWindowListenerには、serialVersionUIDが定義されていません」への対策。

	public static void main(String[] args){
		レイアウトborderLayoutの均等縦1列 layout = new レイアウトborderLayoutの均等縦1列( "GUI レイアウトborderLayout" );
		layout.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。
		layout.setSize( 400, 300 );	// ウィンドウの大きさ
		layout.setVisible( true );	// 可視化
	}

	public レイアウトborderLayoutの均等縦1列(String title) {
		super(title);
		JPanel pane = (JPanel)getContentPane();

		// 以下が、今回の目的の処理確認のために、利用するオブジェクト。
		JButton centerButton = new JButton("Center");	// 中央配置のボタン。
		centerButton.setPreferredSize( new Dimension( 300, 50 ));	// レイアウトマネージャの指定表示サイズから変更。
		pane.add( centerButton, BorderLayout.CENTER );	// 実際の配置。

		JButton northButton = new JButton("北(North)");	// 北配置のボタン。
		northButton.setPreferredSize( new Dimension( 300, 50 ));	// レイアウトマネージャの指定表示サイズから変更。
		pane.add( northButton, BorderLayout.NORTH );	// 実際の配置。

//		JButton eastButton = new JButton("東(East)");	// 東配置のボタン。
//		pane.add( eastButton, BorderLayout.EAST );	// 実際の配置。

		JButton southButton = new JButton("南(South)");	// 南配置のボタン。
		southButton.setPreferredSize( new Dimension( 300, 50 ));	// レイアウトマネージャの指定表示サイズから変更。
		pane.add( southButton, BorderLayout.SOUTH );	// 実際の配置。

//		JButton westButton = new JButton("西(West)");	// 西配置のボタン。
//		pane.add( westButton, BorderLayout.WEST );	// 実際の配置。

	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
