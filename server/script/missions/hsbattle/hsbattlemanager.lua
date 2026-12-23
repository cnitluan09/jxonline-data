--参赛流程
--1、与主入口的Npc对话，选择进入第几个战区
--2、如果符合参赛条件则进入战区内（另一张地图），并以0阵营模式进入
--3、玩家与两边的Npc对话，自由选择参与的阵营。
--4、玩家Pk死亡后将自动被仍出场外，但在本地图内
--5、当玩家死亡时，会自动向同地图的所有玩家公布当前的战况。
--6、如果可以，可以从Npc对话中了解当前的总排行
--7、比赛可以按照等级分成各种赛场
--入战区的Npc、选择阵营的Npc

Include("\\script\\missions\\hsbattle\\hshead.lua");
Include("\\script\\tong\\tong_header.lua");
Include("\\script\\missions\\huashanqunzhan\\dailog.lua");
MapTab = {};
MapCount = 1;
MapTab[1]= {212, 1577, 3288};

function main()
--[DinhHQ]
--20110330: change request 30/03/2011
-- do
	-- Talk(1, "", "Chức năng tạm đóng")
	-- return
-- end
	local tbSay = 
	{
		"<dec><npc>Đại hiệp tìm ta có việc gì?",
		-- "Lôi đài Hoa Sơn tuyệt đỉnh/HSBattle_Dailog_Main",
	}
	tinsert(tbSay, "Lôi đài Hoa Sơn/#huashanqunzhan_SignUpMain(1)")
	tinsert(tbSay, "Kết thúc đối thoại/OnCancel")
	CreateTaskSay(tbSay)
end;


function HSBattle_Dailog_Main()
	--设置返回点
	SetTask(300, 2);
	SetTask(301, 2605);
	SetTask(302, 3592);
	idx = SubWorldID2Idx(MapTab[1][1]);
	if (idx == -1) then 
		Say("Hiện giờ vẫn chưa có ai báo danh Lôi đài đơn đấu! Nghĩa sĩ có muốn thử tài không?",0)
		return
	end
	
	OldSubWorld = SubWorld;
	SubWorld = idx;
	ms_state = GetMissionV(MS_STATE);
	if (ms_state == 0) then 
		Say("Hiện giờ vẫn chưa có bang hội nào báo danh thi đấu! Nghĩa sĩ có muốn thử tài không?", 3, "Được thôi!/OnRegister", "Quy tắc bang hội lôi đài như thế nào? /OnHelp", "Để ta suy nghĩ lại!/OnCancel");
	elseif (ms_state == 1) then
		OnReady();
	elseif (ms_state == 2) then 
		OnFighting();
	else
		ErrorMsg(2)
	end;
	
	SubWorld = OldSubWorld;
end


function OnHelp()
	Talk(8, "",	"Lôi đài bang hội là nơi học hỏi võ nghệ giữa các bang hội trên giang hồ! Đây sẽ là nơi thi đấu công bằng",	"Muốn tham gia Lôi đài bang hội, trước hết phải gặp ta để xin phép! Người xin phép phải là bang chủ của bang hội thi đấu!",	"Sau khi tổ đội, đội trưởng 2 bên sẽ đến báo danh. Bang chủ hai bên  mỗi người phải đặt cược thi đấu 1000 vạn lượng. ",	"Sau khi đặt cược xong, xin phép thi đấu đã hoàn thành. Trong lúc có 2 bang hội khác đang thi đấu, không cho phép báo danh",	"Xin phép thành công xong, thành viên của hai bang hội có10 phút gia nhập đấu trường. Sau đó thi đấu sẽ chính thức bắt đầu!" ,"Thắng bại phụ thuộc vào điểm tích lũy thi đấu của hai bên. Mỗi thành viên bang hội làm trọng thương đối phương sẽ được 3 điểm, đối phương bị trừ 1 điểm", 	"Kết thúc thi đấu, bang hội nào tích lũy điểm cao hơn sẽ giành thắng lợi!",	"Ngoài ra, trong lúc thi đấu một bên nào không còn thành viên nào ở lại đấu trường thì thắng lợi sẽ thuộc về bên kia. ","Bang hội chiến thắng có thể thu hồi 500 vạn lượng, ngoài ra còn được 400 vạn lượng tiền thưởng và 12.000 điểm kinh nghiệm bang hội; bên thua cuộc sẽ không lấy lại được tiền đã đóng, mà còn bị trừ 14.000 điểm kinh nghiệm bang hội. ");
end;

function OnRegister()
--报名
	if (GetTeamSize()  ~= 2) then
		ErrorMsg(1)
		return
	else
		if (IsCaptain() ~= 1) then 
			ErrorMsg(5)
			return
		end;
		
		OldPlayer = PlayerIndex;
		for i = 1, 2 do 
			PlayerIndex = GetTeamMember(i);
			if (GetTongFigure() ~= TONG_MASTER or GetCash() < MS_SIGN_MONEY) then 
				PlayerIndex = OldPlayer
				ErrorMsg(2)
				return
			end;
		end;
		PlayerIndex = OldPlayer;
		
		TongIdTab = {};
		TongNameTab = {};
		for i = 1, 2 do 
			PlayerIndex = GetTeamMember(i);
				if (Pay(MS_SIGN_MONEY) == 0) then
					WriteLog(GetTongName().."Bang hội giao"..MS_SIGN_MONEY.."Thao tác phí thi đấu lôi đài bang hội không thành công!!!! ");
					PlayerIndex = OldPlayer
					ErrorMsg(3)
					return
				else
					TongNameTab[i], TongIdTab[i] =  GetTongName();
					WriteLog(TongNameTab[i].."Bang hội giao"..MS_SIGN_MONEY.."Thành công thao tác phí thi đấu lôi đài của bang hội! ");
				end;
		end;
		PlayerIndex = OldPlayer;
		
		OldSubWorld = SubWorld;
		idx = SubWorldID2Idx(MapTab[1][1]);
		if (idx == -1) then
			ErrorMsg(3) 
			return
		end;
		SubWorld = idx;
		
		OpenMission(MISSIONID);
		for i  = 1, 2 do 
			SetMissionV(MS_TONG1ID + i - 1, TongIdTab[i]);
		end;
		
		SetMissionS(1, TongNameTab[1]); --1、2两个MissionString存放帮会的名称
		SetMissionS(2, TongNameTab[2]);
		
		str = "<#> bắt đầu lôi đài Bang hội, hai bên là "..TongNameTab[1].."<#> với"..TongNameTab[2];
		AddGlobalNews(str);
		SubWorld = OldSubWorld;
		Msg2Team("Các bạn đã hoàn tất báo danh! Xin hãy chuẩn bị! Sau 10 phút nữa sẽ chính thức khai chiến");
		Say("Các bạn đã hoàn tất báo danh! Xin hãy chuẩn bị! Sau 10 phút nữa sẽ chính thức khai chiến",0);
	end;
end;

function OnReady()
	str = "<#> Hiện tại lôi đài Bang hội đang trong giai đoạn vào đấu trường, mời"..GetMissionS(1).."<#> với"..GetMissionS(2).." thành viên Bang hội <#> nhanh chóng vào đấu trường, chuẩn bị bắt đầu thi đấu!";
	Say(str, 2, "Ta thích hợp với điều kiện, ta muốn vào đấu trường /OnJoin", "Ta muốn nhân cơ hội này để giúp mọi người trong bang hội trở nên mạnh mẽ. /OnCancel");
end;

function ErrorMsg(ErrorId)
if (ErrorId == 1) then 
	Say("Bang chủ hai bên muốn xin phép thi đấu trước hết phải lập nhóm rồi mới xin phép. ",0)
elseif (ErrorId == 2) then 
	Say("Bang chủ báo danh cần phải là đội trưởng của đội ngũ hiện tại và phải mang theo đủ 500 vạn lượng",0)
elseif (ErrorId == 3) then 
	Say("Báo danh xuất hiện trục trặc. Xin liên hệ người quản lý!",0);
elseif (ErrorId == 4) then 
	Say("Bạn không phải là thành viên của 2 bang hội đang thi đầu, không thể vào trong!", 0);
elseif(ErrorId == 5) then 
	Say("Bang chủ báo danh cần phải là đội trưởng của đội ngũ hiện tại",0);
else
	
end;

return
end;

function OnJoin()
	idx = SubWorldID2Idx(MapTab[1][1]);
	if (idx == -1) then 
		return
	end
	
	OldSubWorld = SubWorld;
	SubWorld = idx;
	
	if (GetTongName() == GetMissionS(1)) then 
		JoinCamp(1)
	elseif (GetTongName() == GetMissionS(2)) then 
		JoinCamp(2)
	else
		ErrorMsg(4)
	end;
	
	ms_state = GetMissionV(MS_STATE);
	if (ms_state == 2) then
		SetFightState(1)
	elseif(ms_state == 1) then  
		SetFightState(0)
	else
		return
	end;
	SubWorld=OldSubWorld
	
end;

function OnFighting()
	str = "<#> Hiện tại lôi đài Bang hội đang tiến hành thi đấu, mời"..GetMissionS(1).."<#> với"..GetMissionS(2).."<#> thành viên Bang hội vào đấu trường thi đấu!";
	Say(str, 2, "Ta thích hợp với điều kiện, ta muốn vào đấu trường /OnJoin", "Ta không phù hợp với điều kiện, ta không muốn vào! /OnCancel");
end;

function OnCancel()
end;
