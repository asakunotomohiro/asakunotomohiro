import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class menuBarの利用 extends JFrame {
	private static final long serialVersionUID = 1L;	// 「WindowEventとWindowListener.java|3 error| 警告:[serial] 直列化可能なクラスWindowEventとWindowListenerには、serialVersionUIDが定義されていません」への対策。

	public static void main(String[] args){
		new menuBarの利用( "GUI メニューバーの利用" );
	}

	public menuBarの利用(String title) {
		super(title);
		setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。

		JMenuBar menuBar = new JMenuBar();	// 今回の目的の処理確認(インスタンス生成)。要はオブジェクト。
		super.setJMenuBar(menuBar);	// そのオブジェクトを引数に渡したことにより、タイトルバー直下に配置する。

		JMenu file = new JMenu("ファイル");	// メニューバー上の各項目インスタンス生成
		JMenu edit = new JMenu("編集");
		JMenu help = new JMenu("ヘルプ");

		menuBar.add(file);	// メニューバーオブジェクトの引数に渡すことにより、メニューバー上に項目として並べることができる。
		menuBar.add(edit);
		menuBar.add(help);

		super.setSize( 400, 300 );	// ウィンドウの大きさ
		super.setVisible( true );	// 可視化
	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
