--CheckCondition() 需要该函数用于检查是否符合加入条件

Include("\\script\\missions\\challenge\\challengehead.lua");

function main()

	V = GetMissionV(MS_STATE);
	
	--如果报名阶段的话，通知剩余时间
	--如果战斗阶段的话，通知战斗剩余时间
	if (V == 1) then 
		V1 = GetMissionV(MS_NEWSVALUE);
		RestTime = (GO_TIME - V1) * 20;
		RestMin, RestSec = GetMinAndSec(RestTime);
		str = "<#> Trường đấu đang trong giai đoạn báo danh, thời gian báo danh còn lại:"..RestMin.."<#> phút "..RestSec.."<#> giây ";
		Msg2Player(str);
	elseif(V == 2) then
		gametime = (floor(GetMSRestTime(MISSIONID,11) / 18));
		RestMin, RestSec = GetMinAndSec(gametime);
		str = "<#> Trường đấu đang trong giai đoạn chiến đấu, thời gian chiến đấu còn lại:"..RestMin.."<#> phút "..RestSec.."<#> giây ";
		Msg2Player(str);
	end
	
	--扩展点6的值如果为1，表示该角色属于战区管理员。可以向Npc拿入场道具
	if (GetExtPoint(6) == 1 or GetCamp() == 6 ) then 
		Say("Huynh là người quản lý chiến trường ở đây? Ta có thể giúp gì không?", 7 ,  "Cầm lấy vũ khí của phe vàng /GetYellow", "Cầm lấy vũ khí của phe tím /GetPurple" , "Cầm lấy vũ khí của người bên cạnh /GetWhite", "Bỏ hết tất cả vũ khí trong người ra /ClearItems", "Vào đấu trường /GoWarCenter", "Rời khỏi đấu trường /LeaveCenter",  "Để ta nghĩ lại xem /OnCancel");
		return
	end;
	
	--报名阶段	
	if (V == 1) then
		HaveCamp1 = HaveItem(350);--黄方
		HaveCamp2 = HaveItem(347);--紫方
		HaveCamp3 = HaveItem(348);--记者
		
		--如果没有任何的入场道具的话
		if (HaveCamp1 == 0 and HaveCamp2 == 0 and HaveCamp3 == 0) then 
			Say("Bạn không có bất cứ 'Anh hùng lệnh bài' nào, không thể vào trong!", 0)
			return
		end;
		if (GetTeamSize() == 0)  then
			Say("Bạn chưa lập đội ngũ, chưa thể vào trong!",0);
			return
		end;
		
		str1 = "<#> Đội của ngươi có"..GetTeamSize().."<#> người! Ngươi muốn gia nhập phe nào?";
		Say(str1 ,4, "ta muốn gia nhập vào phe vàng /JoinYellow", "ta muốn gia nhập vào phe tím /JoinPurple", "ta muốn vào để tham quan /JoinWhite", "Để ta nghĩ lại xem /OnCancle");
	
	elseif (V == 2) then --开战阶段
		HaveCamp3 = HaveItem(348);
		if (HaveCamp3 == 1) then
			Say("Bạn hiện đang có Diệp Lục Anh Hùng lệnh. Muốn vào tham chiến hay ra khỏi đây?", 3, "Đến trung tâm của đấu trường /GoWarCenter", "Rời khỏi khu vực đấu trường /LeaveWar", "Để ta nghĩ lại xem /OnCancel");
		end;
	elseif (V == 0) then
		Say("Thời gian báo danh trận khiêu chiến làn này vần chưa đến! ",0);
	end;
	
end;

function ClearItems()
	ClearItem(347);
	ClearItem(348);
	ClearItem(350);
end;

function ClearItem(ItemId)

Count = GetItemCount(ItemId);
if (Count >= 1) then
	for i = 1, Count do 
		DelItem(ItemId)
	end;
end;

end;


function JoinYellow()
	if (HaveItem(350) >= 1) then
		CheckAndJoinCamp(1)		
	else
		Say("Bạn không có ám Hoàng Anh Hùng lệnh, không thể vào trong!",0);
	end;
end;

function JoinPurple()
	if (HaveItem(347) >= 1) then
		CheckAndJoinCamp(2)		
	else
		Say("Bạn không có Huyết Hồng Anh Hùng lệnh, không thể vào trong!",0);
	end;
end;

function JoinWhite()
	if (HaveItem(348) >= 1) then 
		CheckAndJoinCamp(6)
	else
		Say("Bạn không có Diệp Lục Anh Hùng lệnh, không thể vào trong!", 0);
	end;
end;


function GetYellow()
	AddEventItem(350);
end;

function GetPurple()
	AddEventItem(347);
end;

function GetWhite()
	AddEventItem(348);
end;


function OnCancel()

end;

function GoWarCenter()
	AddMSPlayer(MISSIONID, 6);
	SetCurCamp(0)
	NewWorld(CS_CampPos2[1], CS_CampPos2[2], CS_CampPos2[3]);
end;

function LeaveCenter()
	LeaveGame(0)	
	SetCurCamp(GetCamp())
end;


function CheckAndJoinCamp(Camp)
	
	if (IsCaptain() == 0) then
		Say("Bạn chưa lập đội ngũ hoặc không phải là đội trưởng, không thể vào trong! ",0);
		return
	else
		bHaveJoin = GetMissionV(MS_S_JOINED + Camp - 1);
		if (bHaveJoin == 1) then 
			Say("Hiện đã có 1 đội khác sử dụng Anh Hùng lệnh cùng màu vào tham chiến rồi ", 0);
		return
		end;
	end;
				
	Size = GetTeamSize();
	if (Size > MAX_MEMBER_COUNT) then
		Say("Nhân số trong tổ của bạn vượt hơn hạn định, xin điều chỉnh lại rồi mới vào thi đấu!" , 0);
		return
	else
		OldPlayer = PlayerIndex;
		W,X,Y = GetWorldPos();
		Size = GetTeamSize();
		
		for i = 1, Size do 
			PIdx = GetTeamMember(i);
			if (PIdx > 0) then 
				PlayerIndex = PIdx;
				W1,X,Y = GetWorldPos();
				if (W1 ~= W) then 
					PlayerIndex = OldPlayer
					Say("Tổ của bạn hiện có 1 người không ở trong khu vực chuẩn bị, xin điều chỉnh lại rồi mới vào thi đấu!",0);
					return
				end;
			end
		end;
		
		PlayerIndex = OldPlayer;
		
		if (Camp == 1) then 
			DelItem(350);
		elseif (Camp == 2) then 
			DelItem(347)
		else
			DelItem(348)
		end

		JoinCampInTeam(Camp);
	end;
	
end;

function JoinCampInTeam(Camp)
	OldPlayer = PlayerIndex;
	local TeamTab = {};
	Size = GetTeamSize();
	Joined = 0;
	for i = 1, Size do 
		TeamTab[i] = GetTeamMember(i);
	end;
	for i = 1, Size do
		PlayerIndex = TeamTab[i];		
		if (Camp ~= 6 and GetLevel() < 30) then 
			Msg2MSAll(MISSIONID, GetName().."<#> chưa hơn cấp 30, không thể tham gia!");
		else
			Joined = Joined + 1;
			JoinCamp(Camp)
		end;
	end;
	if (Joined >= 1) then
		SetMissionV(MS_S_JOINED + Camp - 1, 1);	
	end;

	PlayerIndex = OldPlayer;
	
end;
