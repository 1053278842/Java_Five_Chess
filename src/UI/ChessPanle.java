package UI;

import java.awt.Color;
import java.awt.Font;
import java.awt.Graphics;
import java.awt.event.MouseAdapter;
import java.awt.event.MouseEvent;
import java.awt.image.BufferedImage;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.imageio.ImageIO;
import javax.swing.*;


public class ChessPanle extends JPanel{
	static int cow=15;//列
	static int row=15;//行
	static int margin=30;//边界
	static int grid_span=35;
	//棋盘 555 × 555，右侧留 250 作为信息栏
	static int toolWidth=250;
	int w=margin+grid_span*row+toolWidth,h=margin+grid_span*cow;
	//图片
	BufferedImage img_b,img_w,BackGround,Tool_Bg;
	//坐标
	int m_x,m_y;
	int cxindex,cyindex;
	int gcx,gcy;
	int move_x,move_y;
	//棋子
	List<Chesses> chs=new ArrayList<Chesses>();
	int[][] chessbackground=new int[row][cow];
	int chesses[][]=new int[cow][row];
	static int bw;
	//胜利条件
	int bcount=0,wcount=0;
	//对局结果：空串表示未结束
	String result="";
	
	public ChessPanle()  {
		BackGround=Tool.getImage("/img/BackGround2.jpg");
		Tool_Bg=Tool.getImage("/img/Tool_bg.jpg");
//		//初始化棋子
		bw=1;	//黑先行
		repaint();
		setSize(w,h);
		MouseAdapter M_adapter=new MouseAdapter() {
			@Override
			public void mouseClicked(MouseEvent e) {
				if(!result.isEmpty()) {
					return;//对局已结束，不再落子
				}
				if(move_x<=margin+14*grid_span&&move_x>=margin&&move_y>=margin&&move_y<=margin+14*grid_span) {
					m_x=e.getX();
					m_y=e.getY();
//					System.out.println("x="+m_x+"y="+m_y);
					if(bw%2==1) {
						alignCoordinate("black");
					}else {
						alignCoordinate("white");
					}
					bw++;
					repaint();
				}
			}
			@Override
			public void mouseMoved(MouseEvent e) {
				move_x=e.getX();
				move_y=e.getY();
				if(move_x<=margin+14*grid_span&&move_x>=margin&&move_y>=margin&&move_y<=margin+14*grid_span) {
					alignBackGroundChess();
					repaint();
				}
			}
		};
		addMouseListener(M_adapter);
		addMouseMotionListener(M_adapter);
	}
	@Override
	public java.awt.Dimension getPreferredSize() {
		return new java.awt.Dimension(w,h);
	}
	protected void alignBackGroundChess() {
		// TODO Auto-generated method stub
		cxindex=(move_x-margin)/grid_span;
		cyindex=(move_y-margin)/grid_span;
		cxindex+=(move_x-margin)%grid_span>=grid_span/2? 1:0;
		cyindex+=(move_y-margin)%grid_span>=grid_span/2? 1:0;
		chessbackground[cxindex][cyindex]=1;
	}
	protected void alignCoordinate(String s) {
		cxindex=(m_x-margin)/grid_span;
		cyindex=(m_y-margin)/grid_span;
		cxindex+=(m_x-margin)%grid_span>=grid_span/2? 1:0;
		cyindex+=(m_y-margin)%grid_span>=grid_span/2? 1:0;
		gcx=margin+cxindex*grid_span;
		gcy=margin+cyindex*grid_span;
		if(chesses[cxindex][cyindex]==0) {
			Chesses chess=new Chesses(s);
			chess.x=gcx-7;
			chess.y=gcy-7;
			chess.isClick=true;
			chs.add(chess);
			if(s=="black") {
				chesses[cxindex][cyindex]=1;//黑色为1
//				五子检测
				FiveLine(cxindex,cyindex,1);
			}else {
				chesses[cxindex][cyindex]=2;//白色为2
				FiveLine(cxindex,cyindex,2);
			}

		}else {
			bw--;
		}
	}
	private void FiveLine(int x,int y,int index) {
		//四个方向：横、竖、左下-右上、左上-右下；以刚落下的棋子为中心向两边数
		int[][] dirs={{1,0},{0,1},{1,1},{1,-1}};
		for(int[] d:dirs) {
			int count=1;
			int i=x+d[0],j=y+d[1];
			while(i>=0&&i<cow&&j>=0&&j<row&&chesses[i][j]==index) {
				count++; i+=d[0]; j+=d[1];
			}
			i=x-d[0]; j=y-d[1];
			while(i>=0&&i<cow&&j>=0&&j<row&&chesses[i][j]==index) {
				count++; i-=d[0]; j-=d[1];
			}
			if(count>=5) {
				winShow(index);
				return;
			}
		}
	}
	private void winShow(int index) {
		result=(index==1)?"黑棋胜利":"白棋胜利";
		System.out.println(result+"！");
		repaint();
	}
	@Override
	public void paint(Graphics g) {
		super.paint(g);
		g.drawImage(BackGround, 0, 0, margin+grid_span*row,margin+grid_span*row,null);
		g.drawImage(Tool_Bg, margin+grid_span*row, 0,250,ChessPanle.cow*ChessPanle.grid_span+2*ChessPanle.margin, null);
		g.setFont(new Font("黑体", Font.BOLD, 25));
		if(result.isEmpty()) {
			if(bw%2==1)
				g.drawString(String.valueOf("黑行"), 600, 100);
			else
				g.drawString(String.valueOf("白行"), 600, 100);
		}

		if(!result.isEmpty()) {
			g.setColor(new Color(178,34,34));
			g.setFont(new Font("黑体", Font.BOLD, 26));
			g.drawString(result, 588, 150);
			g.setColor(Color.BLACK);
		}
		
		g.setFont(new Font("黑体", 0, 15));
		for(int i=0;i<row;i++) {//行
			g.drawLine(margin, margin+i*grid_span, margin+grid_span*(row-1), margin+i*grid_span);
			g.drawString(String.valueOf(i+1), margin-20,margin+i*grid_span+5 );
		}
		for(int i=0;i<cow;i++) {//列
			g.drawLine(margin+i*grid_span, margin,margin+i*grid_span, margin+(cow-1)*grid_span);
			g.drawString(String.valueOf((char)(i+65)), margin+i*grid_span,margin-15);
		}
		for(int i=0;i<chs.size();i++) {
			Chesses ch=chs.get(i);
			g.drawImage(ch.img,ch.x,ch.y, ch.cw,ch.ch,null);
		}
		for(int i=0;i<row;i++) {
			for(int j=0;j<cow;j++) {
				if(chessbackground[i][j]==1) {
					g.setColor(Color.yellow);
					g.fillOval(margin+i*grid_span-7,margin+j*grid_span-7, 14, 14);
					chessbackground[i][j]=0;
				}
			}
		}
	}
}
