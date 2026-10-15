import java.awt.*;
import java.awt.event.*;
import java.util.*;
import javax.swing.*;
import javax.swing.plaf.metal.*;
//	import com.sun.java.swing.plaf.motif.*;		error| エラー: パッケージcom.sun.java.swing.plaf.motifは表示不可です
//	import com.sun.java.swing.plaf.mac.*;		error| エラー: パッケージcom.sun.java.swing.plaf.macは存在しません
//	import com.sun.java.swing.plaf.windows.*;	error| エラー: パッケージcom.sun.java.swing.plaf.windowsは存在しません


public class ルックフィール表示切り替え extends JFrame implements ActionListener {
	private static final long serialVersionUID = 1L;	// 「WindowEventとWindowListener.java|3 error| 警告:[serial] 直列化可能なクラスWindowEventとWindowListenerには、serialVersionUIDが定義されていません」への対策。

	UIManager.LookAndFeelInfo[] laf;	// error| 警告: [serial] 直列化可能なクラスの常駐インスタンス・フィールドは、直列不可のベース・コンポーネント・タイプLookAndFeelInfoを持つ配列で宣言されています

	public static void main(String[] args){
		ルックフィール表示切り替え w = new ルックフィール表示切り替え("ルックフィール表示切り替え");
		w.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);	// 即終了引数の処理。
		w.setSize( 400, 300 );	// ウィンドウの大きさ
		w.setVisible(true);
	}

	ルックフィール表示切り替え(String title) {
		super(title);
		JToolBar toolBar = new JToolBar();
		getContentPane().add(toolBar, BorderLayout.NORTH);
		JSlider slider = new JSlider();
		getContentPane().add(slider, BorderLayout.SOUTH);

		laf = UIManager.getInstalledLookAndFeels();

		JButton[] button = new JButton[laf.length];
		for( int ii = 0; ii < laf.length; ii++ ) {
			String text = ii + " " + laf[ii].getName();
			button[ii] = new JButton(text);
			toolBar.add(button[ii]);
			button[ii].addActionListener(this);
		}
	}

	public void actionPerformed(ActionEvent ev) {
		JButton button = (JButton)ev.getSource();
		String text = button.getText();
		int index = (int)(text.charAt(0)) - '0';	// 事前に(ボタンのラベル文字列の先頭に)仕込んだ識別番号を取り出す。

		try {
			UIManager.setLookAndFeel(laf[index].getClassName());	// ルックアンドフィールのクラス名を指定するが、変化はまだ起こらない。
			SwingUtilities.updateComponentTreeUI(this);	// 上記のクラス名指定がここで反映される。
		}
		// 以下の4種類でルックアンドフィールの指定時に発生する可能性のある例外を処理する(この4種類を用いるのは必須)。
		catch(UnsupportedLookAndFeelException ex) {
			System.out.println( ex );
		}
		catch(ClassNotFoundException ex) {
			System.out.println( ex );
		}
		catch(InstantiationException ex) {
			System.out.println( ex );
		}
		catch(IllegalAccessException ex) {
			System.out.println( ex );
		}
	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
