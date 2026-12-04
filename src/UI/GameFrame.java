package UI;

import java.awt.Color;

import javax.swing.*;


public class GameFrame extends JFrame {
	private static final long serialVersionUID = 1L;

	public GameFrame(String s) {
		super(s);
		setDefaultCloseOperation(EXIT_ON_CLOSE);
		setBackground(Color.WHITE);
		ChessPanle p = new ChessPanle();
		add(p);
		//按棋盘的 preferredSize 反推窗口大小，否则 JFrame.setSize 会把棋盘最后一行裁掉
		pack();
		setResizable(false);
		setLocationRelativeTo(null);
	}

	public static void main(String[] args) {
		GameFrame f = new GameFrame("五子棋 · Five Chess");
		f.setVisible(true);
	}
}