IncludeLib("LEAGUE")
IncludeLib("TONG")
Include("\\script\\missions\\citywar_arena\\head.lua");
Include("\\script\\missions\\citywar_global\\head.lua");
Include("\\script\\missions\\citywar_global\\citywar_function.lua");
Include("\\script\\task\\system\\task_string.lua")
Include("\\script\\lib\\common.lua")
Include("\\script\\missions\\citywar_global\\ladder.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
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

LGTSK_QINGTONGDING_COUNT = 1;	
LGTSK_CITYWAR_SIGNCOUNT = 2;
LEAGUETYPE_CITYWAR_SIGN = 508;
LEAGUETYPE_CITYWAR_FIRST = 509;
nCityWar_Item_ID_G = 6		
nCityWar_Item_ID_D = 1	
nCityWar_Item_ID_P = 1499		
TIAOZHANLING_TASK_DATE = 1839 
TIAOZHANLING_TASK_COUNT = 1840 

Ctc3tru_TB_CITYWAR_ARRANGE =
 {
	{3,4, "Phượng Tường"},--
	{1,2, "Thành Đô"},--
	{2,3, "Đại Lý"},--
	{5,6, "Biện Kinh"},--
	{4,5, "Tương Dương"},--
	{0,1, "Dương Châu"},--
	{6,0, "Lâm An"},--
}	
	
function Ctc3tru_GetNameCityWithnnCan1To7(ncan)
	return Ctc3tru_TB_CITYWAR_ARRANGE[ncan][3];
end
	
function Ctc3tru_WhichWarBegin()
	for i = 1,7 do
		if (HaveBeginWar(i) ~= 0) then
			return i;
		end;
	end;
	return 0;
end;	
	
function OnCancel()
end;

function PreEnterGame()
	TongName, result = GetTong()
	if (TongName ~= "") then
		for i = 0, 7 do
			if (IsArenaBegin(i) == 1) then
				Tong1, Tong2 = GetArenaBothSides(i);
				if (Tong1 == TongName or Tong2 == TongName) then
					EnterBattle(i);
					return
				end;
			end;
		end;
	end;
	EnterGame();
end;

function EnterGame()
	ExtraArenaInfo = {"<#> (Khoảng trống) ", "<#> (Khoảng trống) ", "<#> (Khoảng trống) ", "<#> (Khoảng trống) ", "<#> (Khoảng trống) ", "<#> (Khoảng trống) ", "<#> (Khoảng trống) ", "<#> (Khoảng trống) "};
	for i = 0, 7 do
		if (IsArenaBegin(i) == 1) then
			Tong1, Tong2 = GetArenaBothSides(i);
			ExtraArenaInfo[i + 1] = " ("..Tong1.." vs "..Tong2..") "
		end;
	end;

	Say("Bạn muốn vào công thành chiến dự tuyển thi đấu lôi đài không??", 9, "<#> Lôi đài 1"..ExtraArenaInfo[1].."/EnterBattle", "<#> Lôi đài 2"..ExtraArenaInfo[2].."/EnterBattle", "<#> Lôi đài 3"..ExtraArenaInfo[3].."/EnterBattle", "<#> Lôi đài 4"..ExtraArenaInfo[4].."/EnterBattle", "<#> Lôi đài 5"..ExtraArenaInfo[5].."/EnterBattle", "<#> Lôi đài 6"..ExtraArenaInfo[6].."/EnterBattle", "<#> Lôi đài 7"..ExtraArenaInfo[7].."/EnterBattle", "<#> Lôi đài 8"..ExtraArenaInfo[8].."/EnterBattle","Không đi nữa/OnCancel");
end;

function EnterBattle(nBattleId)
	if (IsArenaBegin(nBattleId) ~= 1) then 
		return 
	end;
	SetFightState(0)
	M,X,Y = GetWorldPos();
	SetTask(300, M);
	SetTask(301, X);
	SetTask(302, Y);
	NewWorld(MapTab[nBattleId + 1][1], MapTab[nBattleId + 1][2], MapTab[nBattleId + 1][3]);
end;

function main()
	if NPCCongThanhQuan3Tru ~= 1 then
		return Talk(1, "", "<color=Orange>Công thành Quan: <color>Tính năng này tạm đóng, hãy quay lại sau!")	
	end
	ArenaMain()
end

function SignupACity(sel)
	CityID = sel + 1;
	if (IsSigningUp(CityID) == 1) then
		SetTaskTemp(15, CityID);
		AskClientForNumber("SignUpFinal", 1000000, 99999999, "Xin nhập số tiền đấu thầu vào:");
	else
		Say("<#><"..GetCityAreaName(CityID).."<#> >thành, báo danh trận Lôi đài chưa bắt đầu ", 0);
	end;
end;

function SignUpTheOne()
	CityID = 0;
	for i = 1, 7 do
		if (IsSigningUp(i) == 1) then
			CityID = i;
		end;
	end;
	if (IsSigningUp(CityID) == 1) then
		SetTaskTemp(15, CityID);
		AskClientForNumber("SignUpFinal", 1000000, 99999999, "Xin nhập số tiền đấu thầu vào:");
	else
		Say("<#><"..GetCityAreaName(CityID).."<#> >thành, báo danh trận Lôi đài chưa bắt đầu ", 0);
	end;
end;

function SignUpFinal(Fee)
	CityID = GetTaskTemp(15);
	SignUpCityWarArena(CityID, Fee);
end;

function citywar_CheckVotes()
	local nCityId = getSigningUpCity(1);
	local tbVotes = citywar_tbLadder:GetInfo()
	local szMsg = format("<dec><npc>Bên dưới là bang hội tham gia đấu giá khiêu chiến lệnh thành <color=green>%s<color>: <enter>%s%s%s<enter>", Ctc3tru_GetNameCityWithnnCan1To7(nCityId), strfill_center("<color=yellow>STT<color>",4, " "), strfill_center("<color=yellow>       Bang hội<color>", 20, " "), strfill_center("<color=yellow>           Số lượng<color>", 20, " "))
	local res = {}
	for i = 1, getn(tbVotes) do
		tinsert(res, strfill_center(i, 4, " "))
		tinsert(res, strfill_center(tbVotes[i].szName, 20, " "))
		tinsert(res, strfill_center(tbVotes[i].nValue, 20, " "))
		tinsert(res, "<enter>")
	end
	PushString(szMsg)
	for i = 1, getn(res) do
		AppendString(res[i])
	end
	szMsg = PopString()
	TaskSayList(szMsg, "Cám ơn! Ta đã rõ rồi./OnCancel")
end

function ArenaMain()
	local nCityId = getSigningUpCity(1);
	local Ctc3tru_GoCityWarCityID = Ctc3tru_WhichWarBegin();
	if (Ctc3tru_GoCityWarCityID >= 1 and Ctc3tru_GoCityWarCityID <= 7) then
		Ctc3tru_GoCityWarTong1, Ctc3tru_GoCityWarTong2 = GetCityWarBothSides(Ctc3tru_GoCityWarCityID);
		return Say("Hiện tại <color=green>"..Ctc3tru_GetNameCityWithnnCan1To7(Ctc3tru_GoCityWarCityID).."<color> đang tiến hành công thành chiến,<enter>Bang thủ thành là: <color=yellow>"..Ctc3tru_GoCityWarTong2.."<color><enter>Bang công thành là: <color=yellow>"..Ctc3tru_GoCityWarTong1.."<color>.<enter><enter>Vị nghĩa sĩ có muốn tham gia không?", 8,
			"Đi Chiến trường công thành/Ctc3tru_GoCityWarMap",
			"Ta đến giao lệnh bài/GiveTiaoZhanLing",
			"Xem tình hình đấu giá khiêu chiến lệnh/citywar_CheckVotes" ,
			"Ta muốn xem số lượng khiêu chiến lệnh của bang/ViewTiaoZhanLing",
			"Tìm hiểu tình hình công thành chiến/GameInfo",
			"Sự nghị Thành chiến lệnh bài/TokenCard",
			"Mua dụng cụ hỗ trợ Công thành chiến/AskDeal",
			"Không muốn gì cả /Cancel");
	else
		if (tonumber(GetLocalDate("%H"))>= 18 and tonumber(GetLocalDate("%H")) < 19 and getSignUpState(nCityId) == 1) then
			return Say(format("Hiện tại công thành chiến thành <color=green>%s<color> đang cho báo danh, ngươi muốn đăng ký không?",Ctc3tru_GetNameCityWithnnCan1To7(nCityId)), 7, 
			"Báo danh công thành chiến/SignUpCityWar", 
			"Ta muốn xem tình hình báo danh công thành chiến/ViewCityWarTong",
			"Ta muốn xem số lượng khiêu chiến lệnh của bang/ViewTiaoZhanLing",
			"Tìm hiểu tình hình công thành chiến/GameInfo", 
			"Sự nghị Thành chiến lệnh bài/TokenCard", 
			"Mua dụng cụ hỗ trợ Công thành chiến/AskDeal", 
			"Không muốn gì cả /OnCancel"
			);
		else
			return Say("Đây là nơi nghị sự công thành chiến, ngươi đến có việc gì?",7,
			"Ta đến giao lệnh bài/GiveTiaoZhanLing",
			"Xem tình hình đấu giá khiêu chiến lệnh/citywar_CheckVotes" ,
			"Ta muốn xem số lượng khiêu chiến lệnh của bang/ViewTiaoZhanLing",
			"Tìm hiểu tình hình công thành chiến/GameInfo",
			"Sự nghị Thành chiến lệnh bài/TokenCard",
			"Mua dụng cụ hỗ trợ Công thành chiến/AskDeal",
			"Không muốn gì cả /Cancel");
		end
	end
end;

function Ctc3tru_GoCityWarMap()
	local Ctc3tru_GoCityWarCityID = Ctc3tru_WhichWarBegin();
	if (Ctc3tru_GoCityWarCityID >= 1 and Ctc3tru_GoCityWarCityID <= 7) then
		if (GetSkillState(472) == 1) then
			RemoveSkillState(472);
			Msg2Player("Đã xóa hiệu ứng <enter>           [<color=white>Hồi máu, hồi năng lượng<color>] <enter>           trên nhân vật.")
		end
		Tong1, Tong2 = GetCityWarBothSides(Ctc3tru_GoCityWarCityID);
		str = format("Hiện tại <color=green>"..Ctc3tru_GetNameCityWithnnCan1To7(Ctc3tru_GoCityWarCityID).."<color> đang tiến hành công thành chiến,<enter>Bang thủ thành là: <color=yellow>%s<color><enter>Bang công thành là: <color=yellow>%s<color>.<enter><enter>Vị nghĩa sĩ có muốn tham gia Bên nào?", Tong2, Tong1);
		Say(str , 3, "Bên công/GoCityWarAttack", "Bên thủ /GoCityWarDefend", "Không bên nào hết/CancelGoCityWar");
	end;
end;

function CancelGoCityWar()
	Say("Chiến trường Đao Kiếm vô tình!  Xin nghĩa sĩ hãy quay về để bảo toàn tính mạng", 0);
end;

function GoCityWarDefend()
	CityID = Ctc3tru_WhichWarBegin();
	if (CityID == 0 ) then 
		return
	end;
	TongName, result = GetTong()
	Tong1, Tong2 = GetCityWarBothSides(CityID);
	if (Tong2 ~= TongName and GetItemCountEx(CardTab[CityID * 2]) < 1) then 
		if (GetTask(TV_CITYID) ~= CityID or GetTask(TV_VALUE) ~= 1 or GetTask(TV_TASKID) ~= MISSIONID) then
			Say("Thân phận nghĩa sĩ chưa phù hợp!  Tại hạ không dám mạo muội đưa vào!  Xin nghĩa sĩ quay về! ", 0);
			return
		end;
	end;
	if (random(0,1) == 1) then
		NewWorld(222, 1614, 3172);
	else
		NewWorld(222, 1629, 3193);
	end;
end;

function GoCityWarAttack()
	CityID = Ctc3tru_WhichWarBegin();
	if (CityID == 0) then 
		return
	end;
	TongName, result = GetTong()
	Tong1, Tong2 = GetCityWarBothSides(CityID);
	if (Tong1 ~= TongName and GetItemCountEx(CardTab[CityID * 2 - 1]) < 1) then
		if (GetTask(TV_CITYID) ~= CityID or GetTask(TV_VALUE) ~= 2 or GetTask(TV_TASKID) ~= MISSIONID) then
			Say("Thân phận nghĩa sĩ chưa phù hợp!  Tại hạ không dám mạo muội đưa vào!  Xin nghĩa sĩ quay về! ", 0);
			return
		end
	end
	if (random(0,1) == 1) then
		NewWorld(223, 1614, 3172);
	else
		NewWorld(223, 1629, 3193);
	end;
end;

function ViewCityWarTong()
	local caption = nil
	local nCityId = getSigningUpCity(1);
	local nlgID = LG_GetLeagueObj(LEAGUETYPE_CITYWAR_SIGN, cityid_to_lgname(nCityId)) 
	local nlgcount = LG_GetMemberCount(nlgID)
	if nlgcount == 0 then
		caption = "<dec>Hiện tai chưa có bang hội nào báo danh công thành."	
	else
		caption = "<dec>Bang hội báo danh công thành chiến: \n"
		PushString(caption)
		for nindex=0,nlgcount do
			szTongName = LG_GetMemberInfo(nlgID,nindex)
			AppendString("<color=yellow>")
			AppendString(szTongName)
			AppendString("<color>\t")
		end
		caption = PopString()
	end
	local option = {"Trở về/ArenaMain", "Thoát ra/OnCancel"}
	TaskSay(caption, option)
end

function GiveTiaoZhanLing()
	if checkBangHuiLimit() == 0 then
			Say("Xin lỗi! Đại hiệp chưa gia nhập bang hội nào cả!",0);
			return 0;
	end
	local nDate = tonumber(tonumber(GetLocalDate("%y"))..tonumber(GetLocalDate("%m"))..tonumber(GetLocalDate("%d")));
	local nLibao = GetTask(TIAOZHANLING_TASK_DATE);
	local nOlddate = tonumber(GetByte(nLibao,1)..GetByte(nLibao,2)..GetByte(nLibao,3));
	local nCount = GetTask(TIAOZHANLING_TASK_COUNT);
	if ( nOlddate == nDate and nCount >= 300) then
			Say("Mỗi ngày giao nạp tối đa 300 lệnh bài. Hôm nay ngươi đã giao 300 lệnh bài rồi, ngày mai hãy tiếp tục.",0)
			return 0;
	end
	if ( nOlddate ~= nDate ) then
		SetTask(TIAOZHANLING_TASK_DATE,SetByte(GetTask(TIAOZHANLING_TASK_DATE),1,tonumber(GetLocalDate("%y"))));
		SetTask(TIAOZHANLING_TASK_DATE,SetByte(GetTask(TIAOZHANLING_TASK_DATE),2,tonumber(GetLocalDate("%m"))));
		SetTask(TIAOZHANLING_TASK_DATE,SetByte(GetTask(TIAOZHANLING_TASK_DATE),3,tonumber(GetLocalDate("%d"))));
		SetTask(TIAOZHANLING_TASK_COUNT,0);
	end
	local szlgname = GetTongName();
	checkCreatLG(szlgname);
	checkJoinLG(szlgname);
	local szTongName, nTongID = GetTongName();
	local nsum = LG_GetMemberTask(TIAOZHANLING_LGTYPE,TIAOZHANLING_LGName,szTongName,LGTSK_TIAOZHANLING_COUNT)
	if nsum >= 2000000000 then   
		Say("Tổng số võ lâm lệnh đã đạt giới hạn. Lúc khác thử lại vậy.",0)
		return 0;
	end
	-- GiveItemUI("Giao nộp khiêu chiến lệnh", "Khiêu chiến lệnh có thể đổi 50000 điểm kinh nghiệm, dùng để báo danh công thành chiến cho bang hội.", "sure_GiveTiaoZhanLing", "OnCancel");
	GiveItemUI("Giao nộp khiêu chiến lệnh", "Khiêu chiến lệnh có thể đổi 5000 điểm kinh nghiệm, dùng để báo danh công thành chiến cho bang hội.", "sure_GiveTiaoZhanLing", "OnCancel");
end

Include("\\script\\missions\\citywar_global\\tasklist.lua")

function sure_GiveTiaoZhanLing(nCount)
	if nCount <= 0 then
		Say("Thật đáng tiếc, ngươi chưa giao vật phẩm nhiệm vụ cho ta",2,"Giao lại vật phẩm/GiveTiaoZhanLing","Để ta suy nghĩ lại/OnCancel");
		return 0;
	end
	local Ctc3truCountKCL = 0
	for i = 1, nCount do
		local nItemidx = GetGiveItemUnit(i);
		local g, d, p = GetItemProp(nItemidx);
		if (g ~= nCityWar_Item_ID_G or d ~= nCityWar_Item_ID_D or p ~= nCityWar_Item_ID_P) then
			Say("Ta không nhận những thứ khác, chỉ cần đưa ta <color=yellow>Khiêu chiến lệnh<color> là được rồi.", 2,"Giao lại vật phẩm/GiveTiaoZhanLing","Để ta suy nghĩ lại/OnCancel");
			return 0;
		end;
		Ctc3truCountKCL = Ctc3truCountKCL + GetItemStackCount(nItemidx)
	end;
	local nDate = tonumber(tonumber(GetLocalDate("%y"))..tonumber(GetLocalDate("%m"))..tonumber(GetLocalDate("%d")));
	local nLibao = GetTask(TIAOZHANLING_TASK_DATE);
	local nOlddate = tonumber(GetByte(nLibao,1)..GetByte(nLibao,2)..GetByte(nLibao,3));
	local nCountall = GetTask(TIAOZHANLING_TASK_COUNT);
	if ( nOlddate == nDate and nCountall+Ctc3truCountKCL > 300) then
			Say(format("Thật đáng tiếc, hôm nay ngươi đã nộp vào %d khiêu chiến lệnh, chỉ cần nộp %d lệnh bài nữa là được rồi.",nCountall,300-nCountall),0)
			return 0;
	end
	if ( nOlddate ~= nDate ) then
		SetTask(TIAOZHANLING_TASK_DATE,SetByte(GetTask(TIAOZHANLING_TASK_DATE),1,tonumber(GetLocalDate("%y"))));
		SetTask(TIAOZHANLING_TASK_DATE,SetByte(GetTask(TIAOZHANLING_TASK_DATE),2,tonumber(GetLocalDate("%m"))));
		SetTask(TIAOZHANLING_TASK_DATE,SetByte(GetTask(TIAOZHANLING_TASK_DATE),3,tonumber(GetLocalDate("%d"))));
		SetTask(TIAOZHANLING_TASK_COUNT,0);
	end
	local nCityId = getSigningUpCity(1);
	local szTongName, nTongID = GetTongName();
	local nCurCount = LG_GetMemberTask(TIAOZHANLING_LGTYPE,TIAOZHANLING_LGName,szTongName,LGTSK_TIAOZHANLING_COUNT)
	for i = 1, nCount do
		local nItemidx = GetGiveItemUnit(i);
		RemoveItemByIndex(nItemidx)
	end;
	SetTask(TIAOZHANLING_TASK_COUNT,nCountall+Ctc3truCountKCL);
	LG_ApplyAppendMemberTask(TIAOZHANLING_LGTYPE,TIAOZHANLING_LGName, szTongName, LGTSK_TIAOZHANLING_COUNT, Ctc3truCountKCL, "", "");
	-- nAddExp = Ctc3truCountKCL * 50000
	nAddExp = Ctc3truCountKCL * 5000
	AddOwnExp(nAddExp)
	Msg2Player(format("Bạn đã nộp vào <color=green>%d<color> khiêu chiến lệnh, nhận được <color=yellow>%d<color> điểm kinh nghiệm",Ctc3truCountKCL,nAddExp))
	Ctc3tru_SetTask(19, Ctc3tru_GetTask(19) + Ctc3truCountKCL)
	Msg2Player("Tổng số khiêu chiến lệnh các hạ đã nộp vào cho bang là: <color=yellow>"..Ctc3tru_GetTask(19))
	WriteLog(format("[Công thành chiến_giao khiêu chiến lệnh]Date:%s Account:%s Name:%s Tong:%s Count:%d Exp:%d",GetLocalDate("%y-%m-%d %H:%M:%S"),GetAccount(),GetName(),szTongName,Ctc3truCountKCL,nAddExp))
end;

function ViewTiaoZhanLing()
		local szTongName, nTongID = GetTongName();
		if (nTongID == 0 or ( GetTongFigure() ~= TONG_MASTER and GetTongFigure() ~= TONG_ELDER)) then
			Say("Thật đáng tiếc, chỉ có bang chủ và trưởng lão mới có thể xem thông tin số lượng Khiêu Chiến Lệnh.", 0);
			return 0
		end
		checkCreatLG(szTongName);
		checkJoinLG(szTongName);
		local nCurCount = LG_GetMemberTask(TIAOZHANLING_LGTYPE,TIAOZHANLING_LGName,szTongName,LGTSK_TIAOZHANLING_COUNT)
		Say(format("Quí bang đã nộp vào <color=yellow>%d<color> khiêu chiến lệnh.",nCurCount),0)
end

function TokenCard()
	Say("Thành Chiến lệnh bài dành cho những người muốn vào chi viện cho bang hội công thủ thành! Xin cho hỏi mục đích của nghĩa sĩ?", 4, "Mua Thành chiến lệnh bài/BuyCard", "Thử lệnh bài/CheckCard", "Trả lại lệnh bài/ReturnCard", "Không làm gì cả /OnCancel");
end;

function BuyCard()
	if (GetName() == GetTongMaster()) then
		TongName, result = GetTong()
		for i = 1, 7 do
			Tong1, Tong2 = GetCityWarBothSides(i);
			if (Tong1 == TongName) then
				SetTaskTemp(15, CardTab[i * 2 - 1]);
				str_format = format("Thì ra đại hiệp là người khiêu chiến thành <color=green>%s<color>, lợi hại quá, ở đây có bán lệnh bài công thành có hiệu lực trong 5 ngày dành liên minh của quí bang, mỗi lệnh bài giá <color=yellow>%s lượng.",Ctc3tru_GetNameCityWithnnCan1To7(i),CardPrice);
				Say(str_format, 2, "Mua một ít/DealBuyCard", "Tạm thời không cần/OnCancel");
				return
			elseif (Tong2 == TongName) then
				SetTaskTemp(15, CardTab[i * 2]);
				str_format = format("Thì ra đại hiệp là thái thú thành <color=green>%s<color>, lợi hại quá, tại đây có bán lệnh bài thủ thành có hiệu lực 5 ngày dành cho liên minh của quí bang, mỗi lệnh bài giá <color=yellow>%s lượng.",Ctc3tru_GetNameCityWithnnCan1To7(i),CardPrice);
				Say(str_format, 2, "Mua một ít/DealBuyCard", "Tạm thời không cần/OnCancel");
				return
			end;
		end;
		Say("Bạn không có quan hệ gì với các bang phái công thủ thành! Không thể sử dụng Thành chiến lệnh bài!", 0);
	else
		Say("Chỉ có bang chủ mới được mua Thành Chiến lệnh bài", 0);
	end;
end;

function DealBuyCard(CardID)
	AskClientForNumber("PayForCard", 1, 30, "Bạn cần bao nhiêu?");
end;

function PayForCard(count)
	CardItemID = GetTaskTemp(15);
	if (CardItemID > 0 and count > 0) then
		if (Pay(count * CardPrice) ~= 0) then
			for i = 1,count do
				AddEventItem(CardItemID);
			end;
			Say("Xin hãy giữ kỹ! Lệnh bài này dùng để kiểm chứng đồng minh trên chiến trường! Xin chú ý thời gian trên lệnh bài, chỉ có hiệu lực <color=yellow>5<color> ngày, nếu quá thời gian sẽ không sử dụng được,có thể quay lại đây trả lại và lấy lại phí.", 0);
		end;
	end;
end;

function CheckCard()
	count = 0;
	CardItemID = 0;
	for i=1,14 do
		newcount = count + GetItemCountEx(CardTab[i])
		if (newcount > count) then
			CardItemID = CardTab[i];
			count = newcount;
		end;
	end;
	if (count == 0) then
		Say("Bạn không hề có lệnh bài nào trong người!", 0);
	elseif (count > 1) then
		Say("Bạn mang quá nhiều Thành Chiến lệnh bài, không biết bạn muốn kiểm chứng cái nào! Xin chỉ mang một lệnh bài thôi!", 0);
	elseif (CardItemID ~= 0) then
		life = GetItemLife(CardItemID);
		if (life < 0) then
			Say("Tình trạng tấm lệnh bài này là.......", 0);
		elseif (life < 7200) then
			Say(format("Số lệnh bài công thành này được phát trước <color=yellow>%s<color> ngày, <color=green><enter>hiện vẫn còn hiệu lực.",floor(life/1440)), 0)
		else
			Say(format("Số lệnh bài công thành này đã được phát trước <color=yellow>%s<color> ngày, <color=red><enter>hiện đã quá hạn, không còn hiệu lực sử dụng.",floor(life/1440)), 0);
		end;
	end;
end;

function ReturnCard()
	count = 0;
	for i=1,14 do
		count = count + GetItemCountEx(CardTab[i]);
	end;
	if (count <= 0) then
		Say("Bạn không hề có lệnh bài nào trong người!", 0);
	else
		str_format = format("Lệnh bài công thành được thu lại với giá <color=yellow>%s lượng<color>, ngươi đồng ý trả lại không?",count*ReturnCardPrice);
		Say(str_format, 2, "ta muốn trả lại /DealReturnCard", "Không, ta chỉ hỏi chút thôi/OnCancel");
	end;
end;

function DealReturnCard()
	money = 0;
	for i=1,14 do
		count = GetItemCountEx(CardTab[i]);
		if (count > 0) then
			money = money + count * ReturnCardPrice;
			for j=1,count do DelItemEx(CardTab[i]) end;
		end;
	end;
	Earn(money);
end;

function GameInfo()
Say("Muốn tìm hiểu thông tin thành thị nào?", 9, Ctc3tru_GetNameCityWithnnCan1To7(1).."/CityInfo", Ctc3tru_GetNameCityWithnnCan1To7(2).."/CityInfo", Ctc3tru_GetNameCityWithnnCan1To7(3).."/CityInfo", Ctc3tru_GetNameCityWithnnCan1To7(4).."/CityInfo", Ctc3tru_GetNameCityWithnnCan1To7(5).."/CityInfo", Ctc3tru_GetNameCityWithnnCan1To7(6).."/CityInfo", Ctc3tru_GetNameCityWithnnCan1To7(7).."/CityInfo", "Trở về/ArenaMain", "Không cần đâu/OnCancel");
end;

function CityInfo(nSel)
	local nCityId =  nSel + 1;
	SetTaskTemp(245, nCityId);
	if (nCityId < 1 or nCityId > 7) then 
		return
	end;
	Say(format("Muốn tìm hiểu thông tin gì về công thành chiến <color=green>%s<color>?",Ctc3tru_GetNameCityWithnnCan1To7(nCityId)), 4, 
		"Tình hình báo danh/RegisterInfo", 
		"Công thành chiến sự /CityWarInfo", 
		"Trở về/GameInfo", 
		"Không cần đâu/OnCancel");
end;

function RegisterInfo()
	local nCityId = GetTaskTemp(245);
	if (nCityId < 1 or nCityId > 7) then 
		return
	end;
	local nHour = tonumber(GetLocalDate("%H"));
	if (nHour<18 or nHour>=19) then
		Say("Hiện tại không phải là thời gian báo danh công thành chiến.", 2, "Trở về/GameInfo", "Không cần đâu/OnCancel");
		return 0;
	end;
	if (nCityId ~= getSigningUpCity(1) or getSignUpState(nCityId) ~= 1) then
		Say(format("Hiện tại công thành chiến <color=green>%s<color> không ở giai đoạn báo danh.",Ctc3tru_GetNameCityWithnnCan1To7(nCityId)), 2, "Trở về/GameInfo", "Không cần đâu/OnCancel");
		return 0;
	end;
	local szElector = getCityWarElector(cityid_to_lgname(nCityId))
	if (szElector == "" or szElector == nil) then
		szElector = "<Tạm thời không>";
	end;
Say(format("Công thành chiến <color=green>%s<color> đang được chuẩn bị, bang hội thi đua lệnh bài xếp hạng thứ nhất là : <color=yellow>%s<color><color=red><enter>Nếu có bang nào có số lượng lệnh bài bằng với bang xếp thứ 1, thì hệ thống sẽ ngẫu nhiên chọn ra bang công thành cho ngày mai.<color>",Ctc3tru_GetNameCityWithnnCan1To7(nCityId),szElector), 2, "Trở về/GameInfo", "Không cần đâu/OnCancel");
end;

function getCityWarElector(szLeagueName)
	local leagueObj = LG_GetLeagueObj(LEAGUETYPE_CITYWAR_FIRST, szLeagueName)
	if (leagueObj == 0) then
		return 
	end;
	local nMem = LG_GetMemberCount(leagueObj);
	if (nMem < 1) then
		return
	end;
	local szMem = "";
	local tbMem = {};
	for i = 0, nMem - 1 do
		szMem = LG_GetMemberInfo(leagueObj, i);
		ncount = LG_GetMemberTask(LEAGUETYPE_CITYWAR_SIGN, szLeagueName, szMem, LGTSK_QINGTONGDING_COUNT);
		if (getn(tbMem) == 0) then
			tbMem[1] = {szMem, ncount};
		else
			if (ncount == tbMem[1][2]) then
				tbMem[getn(tbMem) + 1] = {szMem, ncount};
			elseif (ncount > tbMem[1][2]) then
				tbMem = {};
				tbMem[getn(tbMem) + 1] = {szMem, ncount};
			end;
		end;
	end;
	return tbMem[random(getn(tbMem))][1];
end;

function ArenaInfo()
	nCityId = GetTaskTemp(245);
	if (nCityId < 1 or nCityId > 7) then 
		return
	end;
	Say(GetArenaSchedule(nCityId), 0);
end;

function AllArenaInfo()
	nCityId = GetTaskTemp(245);
	if (nCityId < 1 or nCityId > 7) then 
		return
	end;
end;

function CityWarInfo()
	local nCityId = GetTaskTemp(245);
	if (nCityId < 1 or nCityId > 7) then 
		return
	end;
	local str_format = format("Công thành chiến <color=green>%s<color> ngày mai: ",Ctc3tru_GetNameCityWithnnCan1To7(nCityId));
	local str1, str2 = GetCityWarBothSides(nCityId);
	if (str1 ~= "" and str2 ~= "" ) then
		if (nCityId == getSigningUpCity(2)) then
			str_format = format("Công thành chiến <color=green>%s<color> hôm nay: ",Ctc3tru_GetNameCityWithnnCan1To7(nCityId));
			if (HaveBeginWar(nCityId) == 1) then 
				str_format = format("Trước mắt <color=green>%s<color> đang ở giai đoạn công thành chiến: ",Ctc3tru_GetNameCityWithnnCan1To7(nCityId));
			end;
		end;
		str_format = format("%s <enter>Phe thủ là <color=yellow>%s<color> <enter>Phe công là <color=yellow>%s<color>",str_format,str2,str1);
		Say(str_format , 2, "Trở về/GameInfo", "Không cần đâu/OnCancel");
	else
		Say(format("Trước mắt <color=green>%s<color> chưa bước vào giai đoạn công thành chiến!",Ctc3tru_GetNameCityWithnnCan1To7(nCityId)) , 2, "Trở về/GameInfo", "Không cần đâu/OnCancel");
	end;
end;

	function checkIsTakeQingtongDing(szTongName, nTongID, nCityId)
		if (nTongID == 0 or GetTongMaster()~= GetName()) then
			Say("Chỉ có bang chủ bang báo danh công thành và bang thất bại trong cuộc thi thố lệnh bài mới có thể nhận lại tín vật.", 0);
			return 0;
		end;
		if (nCityId < 1 or nCityId > 7) then
			return 0;
		end;
		local nHour = tonumber(GetLocalDate("%H"));
		if (nHour < 19) then
			Say("Thời gian nhận lại tín vật công thành chiến đã hết, trong khoảng thời gian từ 19h00 đến 24h00 mỗi ngày, bang hội tranh đua lệnh bài thất bại có thể đến chỗ ta để nhận lại khiêu chiến lệnh.", 0)
			return 0;
		end;
		if (getSignUpState(nCityId) == 1) then
			Say(format("Báo danh tham gia tranh đua lệnh bài thành %s cho ngày mai vẫn chưa kết thúc, hãy tiếp tục tham gia.",GetCityAreaName(nCityId)), 0);
			return 0;
		end;
		local szChallenger = GetCityWarBothSides(nCityId);
		if (szChallenger == szTongName) then
			Say(format("Quí bang đã trở thành bang công thành %s vào ngày mai, tín vật công thành ta đã giao lại cho thái thú rồi.",GetCityAreaName(nCityId)), 0);
			return 0;
		end;
		local szChallenger = GetCityOwner(nCityId);
		if (szChallenger == szTongName) then
			Say(format("Ngươi đã là thái thú thành %s, không cần phải nhận tín vật công thành nữa.",GetCityAreaName(nCityId)), 0);
			return 0;
		end;
		local nlid = LG_GetLeagueObjByRole(LEAGUETYPE_CITYWAR_SIGN, szTongName);
		if (FALSE(nlid)) then
			Say("Chưa báo danh tham gia công thành chiến ngày mai, ở đây không có tín vật của ngươi.", 0);
			return 0;
		end;
		return 1;
	end;
	
	function getSignUpState(nCityId)
		return LG_GetLeagueTask(LEAGUETYPE_CITYWAR_SIGN, cityid_to_lgname(nCityId), 1);
	end;
	
function TakeQingtongDing()
	local szTongName, nTongID = GetTongName();
	local nCityId = getSigningUpCity(1);
	if (checkIsTakeQingtongDing(szTongName, nTongID, nCityId) ~= 1) then
		return 0
	end;
	local ncount = LG_GetMemberTask(LEAGUETYPE_CITYWAR_SIGN, cityid_to_lgname(nCityId), szTongName, LGTSK_QINGTONGDING_COUNT);
	if (ncount < 1) then
		Say("Tín vật báo danh công thành ta đã trả lại hết cho ngươi rồi.", 0);
	else
		Say(format("Ngươi có %s khiêu chiến lệnh, hãy sắp xếp lại hành trang trước khi nhận lại lệnh bài.",ncount), 3, "Ta muốn nhận lãnh/#sure_takeQingtongDing("..ncount..")", "Trở về/ArenaMain", "Lát nữa quay lại /OnCancel");
	end;
end;

function sure_takeQingtongDing(ncount)
	local szTongName, nTongID = GetTongName();
	local nCityId = getSigningUpCity(1);
	if (checkIsTakeQingtongDing(szTongName, nTongID, nCityId) == 1) then
		local nFree = CalcFreeItemCellCount();
		if (nFree > 6) then
			local szMsg = format("Đây là <color=yellow>%s<color> khiêu chiến lệnh của ngươi.",ncount);
			if (nFree < ncount) then
				szMsg = format("Ngươi có <color=yellow>%s<color> khiêu chiến lệnh, vì hành trang không đủ, ta trả lại trước %s cái. Vẫn còn <color=yellow>%s<color> cái chưa nhận, hãy nhận trước 24h00 ngày hôm nay!",ncount,nFree,(ncount - nFree));
				ncount = nFree;
			end;
			for i =1, ncount do
				AddItem(nCityWar_Item_ID_G,nCityWar_Item_ID_D,nCityWar_Item_ID_P,1,1,1);
			end;
			LG_ApplyAppendMemberTask(LEAGUETYPE_CITYWAR_SIGN, cityid_to_lgname(nCityId), szTongName, LGTSK_QINGTONGDING_COUNT, -nFree);
			WriteLog(format("[Tranh đua công thành chiến]%s Name:%s Account:%s Tong:%s Thành thị: %s Nhận lại khiêu chiến lệnh %s",date(),GetName(),GetAccount(),szTongName,cityid_to_lgname(nCityId),ncount));
			Say(szMsg, 0);
		else
			Say("Hành trang không đủ chỗ trống. Chú ý là trước 24h00 phải đến nhận lại tín vật, nếu không sẽ không thể nhận lại nữa.", 0);
		end;
	end;
end;

function SignUpCityWar()
	local nCityId = getSigningUpCity(1);
	local szTongName, nTongID = GetTongName();
	if (checkSignUpCityWar(szTongName, nTongID, nCityId) ~= 1) then
		return 0;
	end;
	local szMsg = format("<dec>Hiện tại đang tiến hành báo danh thành <color=green>%s<color>.",Ctc3tru_GetNameCityWithnnCan1To7(nCityId));
	local szElector = getCityWarElector(cityid_to_lgname(nCityId))--"<暂无>"
	if (szElector == "" or szElector == nil) then
		szElector = "<Tạm thời chưa có>";
	end
	local nlid = LG_GetLeagueObjByRole(LEAGUETYPE_CITYWAR_SIGN, szTongName);
	if (FALSE(nlid)) then
		szMsg = szMsg.."Chỉ cần có 'Khiêu chiến lệnh' thì có thể tham gia tranh đua. Qui tắc tranh đua: Bang hội <color=yellow>chưa chiếm thành<color> cấp <color=yellow>5<color> trở lên có thể sử dụng '<color=yellow>Khiêu chiến lệnh<color>' để tham gia tranh đua. Thời gian tranh đua là <color=yellow>18h00 đến 19h00 mỗi ngày<color>. Trước 19h00, bang hội nào đặt vào số lượng khiêu chiến lệnh <color=yellow>nhiều nhất<color> sẽ nhận được quyền công thành chiến ngày mai.<color=red><enter>Nếu có bang hội có cùng số lệnh bài với bang xếp thứ 1 thì hệ thống sẽ ngẫu nhiên chọn ra một bang công thành cho ngày mai.<color><enter>Bang hội hiện tại xếp thứ 1 là: "..szElector
	else
		local nCount = LG_GetMemberTask(LEAGUETYPE_CITYWAR_SIGN, cityid_to_lgname(nCityId), szTongName, LGTSK_QINGTONGDING_COUNT);
		szMsg = format("%sQui tắc tranh đua : Bang hội <color=yellow>chưa chiếm thành<color> cấp <color=yellow>5<color> trở lên có thể sử dụng '<color=yellow>Khiêu chiến lệnh<color>' để tham gia tranh đua. Thời gian tranh đua là <color=yellow>18h00 đến 19h00<color> mỗi ngày. Trước 19h00, bang hội nào đặt vào số lượng khiêu chiến lệnh <color=yellow>nhiều nhất<color> sẽ nhận được quyền công thành chiến ngày mai.<color=red><enter>Nếu có bang hội có cùng số lệnh bài với bang xếp thứ 1 thì hệ thống sẽ ngẫu nhiên chọn ra một bang công thành cho ngày mai.<color><enter><color=yellow>Bang hội hiện tại xếp thứ 1 là<color>: <color=green>%s<color><enter><color=yellow>Số lượng khiêu chiến lệnh tranh đua <color=green>%s <color=yellow>của quí bang là:<color> %s",szMsg,szElector,szTongName,nCount)
	end;
	TaskSayList(szMsg, "Ta muốn tranh đua lệnh bài/want_signupcitywar", "Trở về/ArenaMain", "Để ta suy nghĩ lại/OnCancel");
end;

function want_signupcitywar()
	local szTongName, nTongID = GetTongName();
	local nCurCount = LG_GetMemberTask(TIAOZHANLING_LGTYPE,TIAOZHANLING_LGName,szTongName,LGTSK_TIAOZHANLING_COUNT)
	if nCurCount <= 0 then
		Say("Quí bang không có khiêu chiến lệnh, không thể giao nộp, hãy thu thập khiêu chiến lệnh rồi hãy đến tìm ta.",0)
		return 0
	end
	if nCurCount > 1000000 then
		nCurCount = 1000000
	end
	AskClientForNumber("sure_signupcitywar", 0,nCurCount,"Giao nộp khiêu chiến lệnh")
end;

function sure_signupcitywar(nCount)
	local nCityId = getSigningUpCity(1);
	if not (tonumber(GetLocalDate("%H"))>= 18 and tonumber(GetLocalDate("%H")) < 19 and getSignUpState(nCityId) == 1) then
		Talk(1, "", "Hiện tại không phải là thời gian báo danh công thành chiến.")
		return 1
	end
	local szTongName, nTongID = GetTongName();
	local nTongCurCount = LG_GetMemberTask(TIAOZHANLING_LGTYPE,TIAOZHANLING_LGName,szTongName,LGTSK_TIAOZHANLING_COUNT)
	if nCount > nTongCurCount or nCount > 1000000 then
		Say("Khiêu chiến lệnh không đủ, không thể giao nộp, xin hãy thu thập tiếp rồi quay lại.",0)
		return 1
	end
	local nCityId = getSigningUpCity(1);
	local nlg = LG_GetLeagueObj(LEAGUETYPE_CITYWAR_SIGN, cityid_to_lgname(nCityId));
	local nlid = LG_GetLeagueObjByRole(LEAGUETYPE_CITYWAR_SIGN, szTongName);
	if (FALSE(nlid)) then
			local nMemberID = LGM_CreateMemberObj() 
			LGM_SetMemberInfo(nMemberID, szTongName, 0, LEAGUETYPE_CITYWAR_SIGN, cityid_to_lgname(nCityId));
			LG_AddMemberToObj(nlg, nMemberID);
			local ret = LGM_ApplyAddMember(nMemberID, "", "")
			LGM_FreeMemberObj(nMemberID)
	end;
	local nCurCount = LG_GetMemberTask(LEAGUETYPE_CITYWAR_SIGN, cityid_to_lgname(nCityId), szTongName, LGTSK_QINGTONGDING_COUNT);
	citywar_tbLadder:AddOneInGameServer(nTongID, cityid_to_lgname(nCityId), szTongName, nCount)
	LG_ApplyAppendMemberTask(TIAOZHANLING_LGTYPE,TIAOZHANLING_LGName, szTongName, LGTSK_TIAOZHANLING_COUNT, -nCount, "", "");
	WriteLog(format("[Tranh đua công thành chiến]%s Name:%s Account:%s TongName:%s Thành thị: %s Số lượng tranh đua công thành: %s",date(),GetName(),GetAccount(),szTongName,cityid_to_lgname(nCityId),(nCount + nCurCount)));
	local szFirstTong = checkFirstSignUpChallenger(cityid_to_lgname(nCityId), szTongName, nCount + nCurCount);
	if (szFirstTong == szTongName) then
		Say(format("Số lượng khiêu chiến lệnh bang <color=green>%s<color> hiện tại là: <color=yellow>%s<color> cái, tạm thời xếp thứ 1, tuy nhiên, hãy luôn theo dõi tình hình biến động.",szTongName,(nCount + nCurCount)), 0);
	else
		Say(format("Số lượng khiêu chiến lệnh bang <color=green>%s<color> hiện tại là: <color=yellow>%s<color> cái. Bang hội xếp thứ 1 là <color=green>%s<color>, quí bang hãy tiếp tục nỗ lực.",szTongName,(nCount + nCurCount),szFirstTong), 0);
	end;
end;

function checkSignUpCityWar(szTongName, nTongID, nCityId)
	local nHour = tonumber(GetLocalDate("%H"));
	if (nTongID == 0 or GetTongMaster() ~= GetName()) then
		Say("Ngươi không phải là bang chủ. Trong khoảng thời gian từ 18h00 đến 19h00, bang chủ bang hội chưa chiếm thành có thể đến báo danh tham gia công thành chiến cho ngày hôm sau.", 0);
	elseif (nHour < 18 or nHour >= 19) then
		Say("Hiện tại không phải là thời gian báo danh công thành chiến. Mỗi ngày từ <color=yellow>18h00 đến 19h00<color>, bang hội chưa chiếm thành có thể đến đây báo danh tham gia công thành chiến cho ngày hôm sau.", 0);
	-- elseif (TONG_GetExpLevel(nTongID) < 5) then
		-- Say("Đòi hỏi đẳng cấp bang hội đạt cấp <color=yellow>5<color> trở lên mới có thể báo danh công thành chiến cho ngày hôm sau.", 0);
	elseif (checkCityOwner(szTongName) ~= 0) then
		Say("Người đã là chủ thành <color=yellow>"..Ctc3tru_GetNameCityWithnnCan1To7(checkCityOwner(szTongName)).."<color>, hãy lo giữ thành của ngài trước đã.", 0);
	elseif (checkCItyChallenger(szTongName) ~= 0) then
			Say(format("Ngươi đã là phe khiêu chiến thành <color=green>%s<color>, không thể tranh đua lệnh bài trong ngày hôm nay.",Ctc3tru_GetNameCityWithnnCan1To7(nCityId)));
	elseif (getSignUpState(nCityId) ~= 1) then
		Say("Hiện tại báo danh công thành vẫn chưa bắt đầu, hãy chuẩn bị tinh thần sẵn sàng", 0);
	else
		return 1;
	end;
	return 0;
end;

function checkCityOwner(szTongName)
	-- for i=1, 7 do
		-- if (GetCityOwner(i) == szTongName) then
			-- return i;
		-- end;
	-- end;
	-- return 0;
	
	-- nay 1 bang có thể thống lĩnh nhiều thành thị
	local nCityId = getSigningUpCity(1);
	if (GetCityOwner(nCityId) == szTongName) then
		return nCityId
	end
	return 0;
end;

function checkCItyChallenger(szTongName)
	for i=1, 7 do
		if (GetCityWarBothSides(i) == szTongName) then
			return i;
		end;
	end;
	return 0;
end;

function checkFirstSignUpChallenger(szLeagueName, szTongName, nCurCount)
	local szFirstTong = getCityWarElector(szLeagueName)
	local nlid = LG_GetLeagueObj(LEAGUETYPE_CITYWAR_FIRST, szLeagueName)
	if (FALSE(szFirstTong)) then
		local nMemberID = LGM_CreateMemberObj() 
		LGM_SetMemberInfo(nMemberID, szTongName, 0, LEAGUETYPE_CITYWAR_FIRST, szLeagueName);
		LG_AddMemberToObj(nlid, nMemberID);
		local ret = LGM_ApplyAddMember(nMemberID, "", "") ;
		LGM_FreeMemberObj(nMemberID);
		if (ret == 1) then
			LG_ApplyAppendMemberTask(LEAGUETYPE_CITYWAR_FIRST, szLeagueName, szTongName, LGTSK_QINGTONGDING_COUNT, nCurCount);
		end;
		return szTongName;
	end;
	nlid = LG_GetLeagueObj(LEAGUETYPE_CITYWAR_SIGN, szLeagueName);
	local nCount = LG_GetMemberCount(nlid);
	local szTemTong = szFirstTong;
	for i = 0, nCount - 1 do
		local szMem = LG_GetMemberInfo(nlid, i);
		if (szMem == szFirstTong) then
			local nMemCount = LG_GetMemberTask(LEAGUETYPE_CITYWAR_SIGN, szLeagueName, szMem, LGTSK_QINGTONGDING_COUNT);
			if (nMemCount <= nCurCount) then
				szTemTong = szTongName;
				break
			end;
		end;
	end;
	nlid = LG_GetLeagueObj(LEAGUETYPE_CITYWAR_FIRST, szLeagueName);
	if (szTemTong ~= szFirstTong) then
		local nMemberID = LGM_CreateMemberObj() 
		LGM_SetMemberInfo(nMemberID, szTemTong, 0, LEAGUETYPE_CITYWAR_FIRST, szLeagueName);
		LG_AddMemberToObj(nlid, nMemberID);
		local ret = LGM_ApplyAddMember(nMemberID, "", "") ;
		LGM_FreeMemberObj(nMemberID);
	end;
	return getCityWarElector(szLeagueName);
end;

