--参赛流程
--1、与主入口的Npc对话，选择进入第几个战区
--2、如果符合参赛条件则进入战区内（另一张地图），并以0阵营模式进入
--3、玩家与两边的Npc对话，自由选择参与的阵营。
--4、玩家Pk死亡后将自动被仍出场外，但在本地图内
--5、当玩家死亡时，会自动向同地图的所有玩家公布当前的战况。
--6、如果可以，可以从Npc对话中了解当前的总排行
--7、比赛可以按照等级分成各种赛场
--入战区的Npc、选择阵营的Npc
Include("\\script\\missions\\citywar_arena\\head.lua");
MapTab = {};
MapTab[1]= {213, 1633, 3292};
MapTab[2]= {214, 1633, 3292};
MapTab[3]= {215, 1633, 3292};
MapTab[4]= {216, 1633, 3292};
MapTab[5]= {217, 1633, 3292};
MapTab[6]= {218, 1633, 3292};
MapTab[7]= {219, 1633, 3292};
MapTab[8]= {220, 1633, 3292};
MapCount = getn(MapTab);

function main()
	--设置返回点
	M,X,Y = GetWorldPos();
	SetTask(300, M);
	SetTask(301, X);
	SetTask(302, Y);
	Say("Ngươi muốn vào đấu trường khiêu chiến à?", 9, "Đấu trường 1 /EnterBattle", "Đấu trường 2 /EnterBattle", "Đấu trường 3 /EnterBattle", "Đấu trường 4 /EnterBattle", "Đấu trường 5 /EnterBattle", "Đấu trường 6 /EnterBattle", "Đấu trường 7 /EnterBattle", "Đấu trường 8 /EnterBattle","Không đi nữa/OnCancel");
end;

function EnterBattle(nBattleId)
	SetFightState(0)
	NewWorld(MapTab[nBattleId + 1][1], MapTab[nBattleId + 1][2], MapTab[nBattleId + 1][3]);
end;

function OnHelp()
	Talk(8, "",	"Lôi đài bang hội là nơi học hỏi võ nghệ giữa các bang hội trên giang hồ! Đây sẽ là nơi thi đấu công bằng",	"Muốn tham gia Lôi đài bang hội, trước hết phải gặp ta để xin phép! Người xin phép phải là bang chủ của bang hội thi đấu!",	"Sau khi tổ đội, đội trưởng 2 bên sẽ đến báo danh. Bang chủ hai bên  mỗi người phải đặt cược thi đấu 1000 vạn lượng. ",	"Sau khi đặt cược xong, xin phép thi đấu đã hoàn thành. Trong lúc có 2 bang hội khác đang thi đấu, không cho phép báo danh",	"Xin phép thành công xong, thành viên của hai bang hội có10 phút gia nhập đấu trường. Sau đó thi đấu sẽ chính thức bắt đầu!" ,"Thắng bại phụ thuộc vào điểm tích lũy thi đấu của hai bên. Mỗi thành viên bang hội làm trọng thương đối phương sẽ được 3 điểm, đối phương bị trừ 1 điểm", 	"Kết thúc thi đấu, bang hội nào tích lũy điểm cao hơn sẽ giành thắng lợi!",	"Ngoài ra, trong lúc thi đấu một bên nào không còn thành viên nào ở lại đấu trường thì thắng lợi sẽ thuộc về bên kia. ","Bang hội chiến thắng có thể thu hồi 1000 vạn lượng đã đóng, ngoài ra còn được 800 vạn lượng tiền thưởng và 12.000 điểm kinh nghiệm bang hội. Bang hội thua cuộc sẽ không lấy lại được tiền đã đóng, mà còn bị trừ 14.000 điểm kinh nghiệm bang hội");
end;

function OnCancel()

end;
