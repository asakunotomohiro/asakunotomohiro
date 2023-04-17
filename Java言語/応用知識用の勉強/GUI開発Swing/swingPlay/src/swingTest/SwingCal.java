package swingTest;

import java.awt.GridLayout;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

import javax.swing.JButton;
import javax.swing.JFrame;
import javax.swing.JLabel;
import javax.swing.JPanel;
import javax.swing.JTextField;

public class SwingCal extends JFrame {
private static final long serialVersionUID = 1L;

	private JTextField[] inputFields;	// 入力ボックス用のテキストフィールド
	private JLabel[] taxOutput;	// 消費税のみの結果出力用ラベル
	private JLabel[] calOutput;	// 計算結果出力用ラベル
	//private JLabel label = new JLabel("合算結果");	// 出力ボックス用のラベル

	public SwingCal(String stitle) {
		super(stitle);
		super.setLayout(new GridLayout(2,3));	// 縦4*横3
		JPanel paneBase = new JPanel();	// この中に以下の3種類パネルを入れたい。
		JPanel paneLeft = new JPanel();	// Baseパネルの左側に配置したい。
		JPanel paneCenter = new JPanel();	// Baseパネルの中側に配置したい。
		JPanel paneRight = new JPanel();	// Baseパネルの右側に配置したい。

		paneLeft.setLayout(new GridLayout(10,1));	// 縦10*横1のグリッドレイアウト
		paneCenter.setLayout(new GridLayout(10,1));	// 縦10*横1のグリッドレイアウト
		paneRight.setLayout(new GridLayout(10,1));	// 縦10*横1のグリッドレイアウト
                super.add(paneBase);

		// 入力ボックス用のテキストフィールドを生成
		inputFields = new JTextField[10];
		for (int ii = 0; ii < 10; ii++) {
			inputFields[ii] = new JTextField(10);
			paneLeft.add(inputFields[ii]);
		}
                paneBase.add(paneLeft);
                super.add(paneLeft);

		// 消費税計算結果出力用のラベル生成
		taxOutput = new JLabel[10];
		for (int ii = 0; ii < 10; ii++) {
                        taxOutput[ii] = new JLabel("消費税計算結果");
			paneCenter.add(taxOutput[ii]);
		}
                paneBase.add(paneCenter);
                super.add(paneCenter);

		// 計算結果出力用のラベル生成
		calOutput = new JLabel[10];
		for (int ii = 0; ii < 10; ii++) {
                        calOutput[ii] = new JLabel("計算結果");
			paneRight.add(calOutput[ii]);
		}
                paneBase.add(paneRight);
                super.add(paneRight);

		// ボタンの設定
		JButton sumButton = new JButton("合算ボタン");
		super.add(sumButton);

		// ボタン押下時の処理
		sumButton.addActionListener(new ActionListener() {
			@Override
			public void actionPerformed(ActionEvent e) {
				// 入力ボックスの値を計算
				for (int ii = 0; ii < 10; ii++) {
					String inputText = inputFields[ii].getText();	// 入力ボックスから値を取り出す。
					try {
						double inputValue = Double.parseDouble(inputText);	// 浮動小数点演算
						String tax = String.valueOf(inputValue * 0.1);	// 合算
						taxOutput[ii].add(tax, sumButton);
						String cal = String.valueOf(inputValue * 0.1);	// 合算
						calOutput[ii].add(cal, sumButton);
					} catch (NumberFormatException ex) {
							// 数値変換に失敗した場合は無視
					}
				}
			}
		});
		paneBase.setVisible(true);
		paneLeft.setVisible(true);
		paneCenter.setVisible(true);
		paneRight.setVisible(true);
	}


	public static void main(String[] args) {
		SwingCal window = new SwingCal("合算アプリケーション");
		window.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);	// 即終了。
		window.setVisible(true);	// 可視化
		window.setSize(320, 280);	// 横・縦
	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab: