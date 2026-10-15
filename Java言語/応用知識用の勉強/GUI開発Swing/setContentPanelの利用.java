import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class setContentPanelの利用 extends JFrame {
	private static final long serialVersionUID = 1L;	// 「WindowEventとWindowListener.java|3 error| 警告:[serial] 直列化可能なクラスWindowEventとWindowListenerには、serialVersionUIDが定義されていません」への対策。

	public static void main(String[] args){
		new setContentPanelの利用("GUI コンテンツパネルの自作" );
	}

	public setContentPanelの利用(String title) {
		super(title);
		setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。

		setContentPane(new MyContentPanel());	// ここで今回作成した自作パネルを呼び出す(設定する)。

		setSize( 400, 300 );	// ウィンドウの大きさ
		setVisible( true );	// 可視化
	}

	class MyContentPanel extends JPanel{
		// 自作したコンテンツパネル(こいつをコンテンツパネルとして利用する)。
		private static final long serialVersionUID = 1L;

		MyContentPanel() {
			setLayout(null);
			JLabel label = new JLabel("自作パネルをContentPaneにする。");
			label.setBounds(0, 0, 300, 28);	// 配置場所と大きさの指定。
			JButton b1 = new JButton("ボタン1");
			b1.setBounds(0, 30, 100, 28);	// 配置場所と大きさの指定。
			JButton b2 = new JButton("ボタン2");
			b2.setBounds(0, 60, 100, 28);	// 配置場所と大きさの指定。
			add(label);
			add(b1);
			add(b2);
		}
	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
