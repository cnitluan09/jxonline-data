--加入某一方的Npc对应脚本
--BattleId外部的全局变量，表示当前挑战赛地图的编号(1-8)

--HaveBeginWar(CityID) -- CityID(1-7)		//现在某个城市是否已开战,返回值为一个BOOL值
--GetCityAreaName(CityID)					//取1到7的城区名称,返回值为一个字符串
--GetCityWarBothSides(CityID)				//获得攻击方与守方的帮会名,返回两个字符串,按次序分别代表攻击方和守方
--NotifyWarResult(CityID, WarResult)		//比赛结束之后，通知Relay比赛结果(WarResult为BOOL值表示攻城方是否胜利)
--GetCityWarTongCamp(TongName)				//获得参与攻城战相关活动的帮会阵营，返回INT即阵营代表值
--IsArenaBegin(ArenaID) -- ArenaID(0-7)		//获得当前各个擂台场区是否开始，返回BOOL
--GetArenaCityArea(nArenaID)				//获得当前正在进行的擂台赛是针对哪个城区,返回值为CityID
--GetArenaBothSides(ArenaID)				//获得某一场擂台赛双方的名称,返回两个字符串,按次序分别代表甲方乙方
--NotifyArenaResult(ArenaID, ArenaResult)	//通知一场擂台赛结束的比赛结果给Relay, ArenaResult为BOOL值表示的甲方是否获胜
--GetArenaLevel()							//获得当前擂台赛所在轮次，返回值 0:比赛已经结束或者尚未开始，1:第一轮，2/3/4/5以此类推
--GetArenaTotalLevel()						//获得当前擂台赛的总轮次
--GetCurArenaInfo()							//获得当前轮次的赛程
--GetArenaTotalLevelByCity(CityID)			//获得某个城市擂台赛的总轮次
--GetArenaInfoByCity(CityID, ArenaLevel)	//获得某个城市擂台赛果的数据,ArenaLevel: 0-Based

Include("\\script\\missions\\citywar_arena\\head.lua");
Include("\\script\\lib\\common.lua")
function main()
	dofile("script/missions/citywar_arena/camper.lua")
	ms_state = GetMissionV(MS_STATE);
	if (ms_state == 0) then 
		WorldID = SubWorldIdx2ID(SubWorld);
		ArenaID = WorldID - 213;
		if (IsArenaBegin(ArenaID) ~= 0) then
			Tong1, Tong2 = GetArenaBothSides(ArenaID);
			Tong1 = safeshow(Tong1)
			Tong2 = safeshow(Tong2)

			Say("<color=yellow>"..Tong1.."<color> và <color=yellow>"..Tong2.."<color>. Lập tức chuẩn bị chiến đấu, đấu trường đang chuẩn bị, mọi người hãy sẵn sàng ", 0);
		else
			Say("Thời gian chiến đấu vẫn chưa đến!", 1, "Biết rồi, ta đi trước đây /OnCancel");
		end;
	elseif (ms_state == 1) then
		OnReady();
	elseif (ms_state == 2) then 
		OnFighting();
	else
		ErrorMsg(3)
	end;
end;

function OnHelp()
	Talk(8, "",	"Lôi đài bang hội là nơi học hỏi võ nghệ giữa các bang hội trên giang hồ! Đây sẽ là nơi thi đấu công bằng",	"Muốn tham gia Lôi đài bang hội, trước hết phải gặp ta để xin phép! Người xin phép phải là bang chủ của bang hội thi đấu!",	"Sau khi tổ đội, đội trưởng 2 bên sẽ đến báo danh. Bang chủ hai bên  mỗi người phải đặt cược thi đấu 1000 vạn lượng. ",	"Sau khi đặt cược xong, xin phép thi đấu đã hoàn thành. Trong lúc có 2 bang hội khác đang thi đấu, không cho phép báo danh",	"Xin phép thành công xong, thành viên của hai bang hội có10 phút gia nhập đấu trường. Sau đó thi đấu sẽ chính thức bắt đầu!" ,"Thắng bại phụ thuộc vào điểm tích lũy thi đấu của hai bên. Mỗi thành viên bang hội làm trọng thương đối phương sẽ được 3 điểm, đối phương bị trừ 1 điểm", 	"Kết thúc thi đấu, bang hội nào tích lũy điểm cao hơn sẽ giành thắng lợi!",	"Ngoài ra, trong lúc thi đấu một bên nào không còn thành viên nào ở lại đấu trường thì thắng lợi sẽ thuộc về bên kia. ","Bang hội chiến thắng có thể thu hồi 1000 vạn lượng đã đóng, ngoài ra còn được 800 vạn lượng tiền thưởng và 12.000 điểm kinh nghiệm bang hội. Bang hội thua cuộc sẽ không lấy lại được tiền đã đóng, mà còn bị trừ 14.000 điểm kinh nghiệm bang hội");
end;

function OnReady()
	V = GetMissionV(MS_NEWSVALUE);
	RestTime = (GO_TIME - V) * 20;
	
	if (RestTime < 0) then 
		RestTime=0
	end;
	
	RestMin, RestSec = GetMinAndSec(RestTime);

	str = " Nơi này đang diễn ra tranh đấu <color=yellow>"..GetMissionS(3).."<color> công thành khiêu chiến, hiện tại bang hội thi đấu là: <color=yellow>"..GetMissionS(1).."<color> với <color=yellow>"..GetMissionS(2).."<color>, thời gian nhập trường còn lại <color=yellow>"..RestMin.." phút "..RestSec.." giây.";
	Say(str, 2, "Ta thích hợp với điều kiện, ta muốn vào đấu trường /OnJoin", "ta không muốn vào đấu trường /OnCancel");
end;

function ErrorMsg(ErrorId)
if (ErrorId == 1) then 
	Say("Bang chủ hai bên muốn xin phép thi đấu trước hết phải lập nhóm rồi mới xin phép. ",0)
elseif (ErrorId == 2) then 
	Say("Đến báo danh phải là đội trưởng của bang hội muốn thi đấu, mỗi bang chủ phải mang đủ 1000 vạn lượng",0)
elseif (ErrorId == 3) then 
	Say("Báo danh xuất hiện trục trặc. Xin liên hệ người quản lý!",0);
elseif (ErrorId == 4) then 
	Say("Bạn không phải là thành viên của hai bang hội thi đấu hoặc số người trong đấu trường đã đầy, không thể vào được!", 0);
elseif(ErrorId == 5) then 
	Say("Bang chủ báo danh cần phải là đội trưởng của đội ngũ hiện tại",0);
else
	
end;

return
end;

function OnJoin()
	if (GetTongName() == GetMissionS(1)) then 
		--if (GetJoinTongTime() >= 7200) then
			JoinCamp(1);
		--else
			Say("Thời gian bạn gia nhập bang hội quá ngắn, không thể tham gia chiến đấu!", 0);
		--end;
	elseif (GetTongName() == GetMissionS(2)) then 
		--if (GetJoinTongTime() >= 7200) then
			JoinCamp(2);
		--else
		--	Say("Thời gian bạn gia nhập bang hội quá ngắn, không thể tham gia chiến đấu!", 0);
		--end;
	else
		ErrorMsg(4)
	end;
end;

function OnFighting()
	gametime = (floor(GetMSRestTime(MISSIONID,17)/18));
	RestMin, RestSec = GetMinAndSec(gametime);
	str1 = "nhân số 2 bên hiện tại là: <color=yellow>"..GetMSPlayerCount(MISSIONID, 1).." : "..GetMSPlayerCount(MISSIONID, 2).."<color>. Thời gian còn dư <color=yellow>"..RestMin.." phút "..RestSec.." giây.<color>";
	str = "Hiện tại bang hội <color=yellow>"..GetMissionS(1).." với "..GetMissionS(2).."<color> đang tiến hành, ";
	Say(str..str1, 0);
end;

function OnCancel()

end;
