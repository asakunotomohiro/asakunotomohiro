import java.awt.*;	// 他のプログラムに比べて範囲が広くなっているぞ。
import javax.swing.*;

public class コンポーネント位置サイズ占有矩形の変更 extends JFrame {
	private static final long serialVersionUID = 1L;	// 「WindowEventとWindowListener.java|3 error| 警告:[serial] 直列化可能なクラスWindowEventとWindowListenerには、serialVersionUIDが定義されていません」への対策。

	public static void main(String[] args){
		JFrame frame = new JFrame("GUI コンポーネント位置の変更・サイズの変更・占有矩形の変更");
		frame.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。

		Dimension screenSize = Toolkit.getDefaultToolkit().getScreenSize();	// 今回の目的の処理。
		int w = screenSize.width;	// 幅
		int h = screenSize.height;	// 高さ
		frame.setBounds( w / 4, h / 4, w / 2, h / 2 );	// 今回の目的の処理。
		frame.setMinimumSize( new Dimension( 300, 200 ));	// 今回の目的の処理。

		frame.setVisible( true );
	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
