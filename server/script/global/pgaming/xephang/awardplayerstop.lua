Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\global\\pgaming\\xephang\\xephang_log\\awardplayertop_tb.lua")
Include("\\script\\global\\pgaming\\configserver\\phanthuonghoatdong.lua")

IncludeLib("RELAYLADDER");
IL("TITLE");

_TbFac = {{"shaolin", "Thiếu Lâm"},{"tianwang", "Thiên Vương"},{"tangmen", "Đường Môn"},{"wudu", "Ngũ Độc"},{"emei", "Nga My"},{"cuiyan", "Thúy Yên"},{"gaibang", "Cái Bang"},{"tianren", "Thiên Nhẫn"},{"wudang", "Võ Đang"},{"kunlun", "Côn Lôn"},}

-----------------------------------------------------------
nThuongTop_1	 = 5755
nThuongTop_1_2 	 = 5754
nThuongTop_2	 = 5753
nThuongTop_3	 = 5752
-------------------------------

function UpdateTOPPlayerPrivWeek()
	local OpenFileTopWrite = openfile("script/global/pgaming/xephang/xephang_log/awardplayertop_tb.lua", "w")
	write(OpenFileTopWrite, "_PlayersNameTb = \n{\n\TopCaoThu = \n\t\t{", "\n")
	for i = 1, 4 do
		local szName, nValue = Ladder_GetLadderInfo(10287, i);
		write(OpenFileTopWrite, "\t\t\t["..i.."] = {Name = '"..szName.."', Level = "..nValue..",},", "\n")
	end
	write(OpenFileTopWrite, "\t\t},\n\TopPhuHo = \n\t\t{", "\n")
	for i = 1, 4 do
		local szName, nValue = Ladder_GetLadderInfo(10288, i);
		write(OpenFileTopWrite, "\t\t\t["..i.."] = {Name = '"..szName.."', Money = "..nValue..",},", "\n")
	end
	write(OpenFileTopWrite, "\t\t},\n\TopMonPhai = \n\t\t{", "\n")
	
	local szName, nValue = Ladder_GetLadderInfo(10277, 1);
	write(OpenFileTopWrite, "\t\t\tshaolin = {Name = '"..szName.."', Level = "..nValue..",},", "\n")
	local szName, nValue = Ladder_GetLadderInfo(10278, 1);
	write(OpenFileTopWrite, "\t\t\ttianwang = {Name = '"..szName.."', Level = "..nValue..",},", "\n")
	local szName, nValue = Ladder_GetLadderInfo(10279, 1);
	write(OpenFileTopWrite, "\t\t\ttangmen = {Name = '"..szName.."', Level = "..nValue..",},", "\n")
	local szName, nValue = Ladder_GetLadderInfo(10280, 1);
	write(OpenFileTopWrite, "\t\t\twudu = {Name = '"..szName.."', Level = "..nValue..",},", "\n")
	local szName, nValue = Ladder_GetLadderInfo(10281, 1);
	write(OpenFileTopWrite, "\t\t\temei = {Name = '"..szName.."', Level = "..nValue..",},", "\n")
	local szName, nValue = Ladder_GetLadderInfo(10282, 1);
	write(OpenFileTopWrite, "\t\t\tcuiyan = {Name = '"..szName.."', Level = "..nValue..",},", "\n")
	local szName, nValue = Ladder_GetLadderInfo(10283, 1);
	write(OpenFileTopWrite, "\t\t\tgaibang = {Name = '"..szName.."', Level = "..nValue..",},", "\n")
	local szName, nValue = Ladder_GetLadderInfo(10284, 1);
	write(OpenFileTopWrite, "\t\t\ttianren = {Name = '"..szName.."', Level = "..nValue..",},", "\n")
	local szName, nValue = Ladder_GetLadderInfo(10285, 1);
	write(OpenFileTopWrite, "\t\t\twudang = {Name = '"..szName.."', Level = "..nValue..",},", "\n")
	local szName, nValue = Ladder_GetLadderInfo(10286, 1);
	write(OpenFileTopWrite, "\t\t\tkunlun = {Name = '"..szName.."', Level = "..nValue..",},", "\n")
	
	write(OpenFileTopWrite, "\t\t},\n}", "\n")
	closefile(OpenFileTopWrite)
	LoadScript("\\script\\global\\pgaming\\xephang\\xephang_log\\awardplayertop_tb.lua")
	for i=10277, 10286 do -- môn phái cao thủ
		Ladder_ClearLadder(i)
	end
	for i=10265, 10275 do -- môn phái phú hộ
		Ladder_ClearLadder(i)
	end
	Ladder_ClearLadder(10288) -- phú hộ
end

function GetAwardTOPPlayers()
	local TbOp = {}
	tinsert(TbOp, "> Ta đến để nhận thưởng TOP cao thủ tuần trước!/#ReceiveAward(1)")
	tinsert(TbOp, "Ta muốn xem danh sách cao thủ tuần trước!/#ViewTOP(1)")
	--tinsert(TbOp, "> Ta đến để nhận thưởng TOP phú hộ tuần trước!/#ReceiveAward(2)")
	--tinsert(TbOp, "Ta muốn xem danh sách phú hộ tuần trước!/#ViewTOP(2)")
	--tinsert(TbOp, "> Ta đến để nhận thưởng TOP môn phái tuần trước!/#ReceiveAward(3)")
	--tinsert(TbOp, "Ta muốn xem danh sách cao thủ môn phái tuần trước!/#ViewTOP(3)")
	tinsert(TbOp, "Ta đến để hỏi thăm ngài thôi!/OnCancel")
	Say("<color=Orange>Lễ quan: <color>".."Tuần mới đã đến, tất cả các cao thủ của tuầntrước đã được ghi danh, để tôn vinh các vị cao thủ,  bổn trang sẽ đặt biệt trao thưởng cho những nhân tài này!", getn(TbOp), TbOp)
end

_TitleTopMoney =
{
	{TitleID = 216, TitleName = "Giàu Nứt Vách Đổ Tường", Xu = 300,},
	{TitleID = 217, TitleName = "Phú Khả Định Quốc", Xu = 200,},
	{TitleID = 218, TitleName = "Nhất Đại Phú Gia", Xu = 100,},
	{TitleID = 219, TitleName = "Tiền Muôn Bạc Vạn", Xu = 50,},
}
--0 là nam, 1 là nữ
_TitleFaction = 
{
	shaolin = 
		{
			[0] = {TitleID = 220, TitleName = "Thiếu lâm Cao Thủ", Xu = 200,}, 
			[1] = {TitleID = 220, TitleName = "Thiếu lâm Cao Thủ", Xu = 200,},
			
		},
	tianwang = 
		{
			[0] = {TitleID = 221, TitleName = "Thiên vương Cao Thủ", Xu = 200,},
			[1] = {TitleID = 221, TitleName = "Thiên vương Cao Thủ", Xu = 200,},
			
		},
	tangmen = 
		{
			[0] = {TitleID = 222, TitleName = "Đường môn Cao Thủ", Xu = 200,},
			[1] = {TitleID = 222, TitleName = "Đường môn Cao Thủ", Xu = 200,},
			
		},
	wudu = 
		{
			[0] = {TitleID = 223, TitleName = "Ngũ độc Cao Thủ", Xu = 200,},
			[1] = {TitleID = 223, TitleName = "Ngũ độc Cao Thủ", Xu = 200,},
			
		},
	emei = 
		{
			[0] = {TitleID = 224, TitleName = "Nga my Cao Thủ", Xu = 200,},
			[1] = {TitleID = 224, TitleName = "Nga my Cao Thủ", Xu = 200,},
			
		},
	cuiyan = 
		{
			[0] = {TitleID = 225, TitleName = "Thúy yên Cao Thủ", Xu = 200,},
			[1] = {TitleID = 225, TitleName = "Thúy yên Cao Thủ", Xu = 200,},
			
		},
	gaibang = 
		{
			[0] = {TitleID = 226, TitleName = "Cái bang Cao Thủ", Xu = 200,},
			[1] = {TitleID = 226, TitleName = "Cái bang Cao Thủ", Xu = 200,},
		},
	tianren = 
		{
			[0] = {TitleID = 227, TitleName = "Thiên nhẫn Cao Thủ", Xu = 200,},
			[1] = {TitleID = 227, TitleName = "Thiên nhẫn Cao Thủ", Xu = 200,},
		},
	wudang = 
		{
			[0] = {TitleID = 228, TitleName = "Võ đang Cao Thủ", Xu = 200,},
			[1] = {TitleID = 228, TitleName = "Võ đang Cao Thủ", Xu = 200,},
		},
	kunlun = 
		{
			[0] = {TitleID = 229, TitleName = "Côn lôn Cao Thủ", Xu = 200,},
			[1] = {TitleID = 229, TitleName = "Côn lôn Cao Thủ", Xu = 200,},
		},
}

function ReceiveAward(Sel)
	local nRuong = CalcFreeItemCellCount() 
	if nRuong < SoLuongRuongTrongNhanThuong then
		Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
		return 1
	end
	if Sel == 1 then
		for i = 1, 3 do
			if _PlayersNameTb["TopCaoThu"][i].Name == GetName() then
				return ReceiveAwardActive(Sel, i)
			end
		end
		return Talk(1, "", "Đại hiệp không có trong danh sách nhận thưởng của <enter>tuần này, đại hiệp có thể vào phần xem danh sách để <enter>biết ai được nhận thưởng!")
	elseif Sel == 2 then
		for i = 1, 3 do
			if _PlayersNameTb["TopPhuHo"][i].Name == GetName() then
				return ReceiveAwardActive2(Sel, i)
			end
		end
		return Talk(1, "", "Đại hiệp không có trong danh sách nhận thưởng của <enter>tuần này, đại hiệp có thể vào phần xem danh sách để <enter>biết ai được nhận thưởng!")
	elseif Sel == 3 then
		local CheckFac = 0
		for facloop = 1, 10 do
			if _SectTable[facloop][1] == GetFaction() then
				if _PlayersNameTb["TopMonPhai"][GetFaction()].Name == GetName() then
					return ReceiveAwardActive3(Sel, GetFaction())
				else
					CheckFac = 1
				end
			end
		end
		if CheckFac == 1 then
			return Talk(1, "", "Đại hiệp không có trong danh sách nhận thưởng của <enter>tuần này, đại hiệp có thể vào phần xem danh sách để <enter>biết ai được nhận thưởng!")
		end
		return Talk(1, "", "<color=metal>Đại hiệp chưa là đệ tử của giáo phái nào cả nên không thể nhận thưởng ở mục này!<color>")
	end
end

_SectTable = 
{
	[1] = {"shaolin", "Thiếu Lâm phái", 0, 0, 1, 72},
	[2] = {"tianwang", "Thiên Vương Bang", 0, 1, 3, 79},
	[3] = {"tangmen", "Đường Môn", 1, 2, 3, 76},
	[4] = {"wudu", "Ngũ Độc Giáo", 1, 3, 2, 80},
	[5] = {"emei", "Nga My phái", 2, 4, 1, 74},
	[6] = {"cuiyan", "Thúy Yên môn", 2, 5, 3, 67},
	[7] = {"gaibang", "Cái Bang", 3, 6, 1, 78},
	[8] = {"tianren", "Thiên Nhẫn Giáo", 3, 7, 2, 81},
	[9] = {"wudang", "Võ Đang phái", 4, 8, 1, 73},
	[10] = {"kunlun", "Côn Lôn phái", 4, 9, 3, 75},
}

--==================================================================================

function ReceiveAwardActive(RankType, RankNum)
	local TitleIDAward
	local TitleIDName
	local Xu1
	if RankType == 1 then
		TitleIDAward = _TitleTopLvl[RankNum].TitleID
		TitleIDName = _TitleTopLvl[RankNum].TitleName
		Xu1 = _TitleTopLvl[RankNum].Xu
	elseif RankType == 2 then
		TitleIDAward = _TitleTopMoney[RankNum].TitleID
		TitleIDName = _TitleTopMoney[RankNum].TitleName
		Xu1 = _TitleTopLvl[RankNum].Xu
	elseif RankType == 3 then
		TitleIDAward = _TitleFaction[GetFaction()][GetSex()].TitleID
		TitleIDName = _TitleFaction[GetFaction()][GetSex()].TitleName
		Xu1 = _TitleTopLvl[RankNum].Xu
	end
	local TimeActive = ((7 - tonumber(date("%w"))) * 24) + (24 - tonumber(GetLocalDate("%H")))
	if tonumber(date("%w")) == 0 then
		TimeActive = (24 - tonumber(GetLocalDate("%H")))
	end
-----------------------------------------------------------------------------------
	local nDate = tonumber(GetLocalDate("%Y%m%d%H%M"));
	local n_item_date = tonumber(FormatTime2String("%Y%m%d%H%M",ITEM_GetExpiredTime(nItemIndex)));
	local n_cur_date = tonumber(GetLocalDate("%Y%m%d%H%M"));
	local nWeekDay = tonumber(GetLocalDate("%w"))
	local nServerTime = GetCurServerTime()+ (7*24*60*60); 
	local nDate = FormatTime2Number(nServerTime);
	local nDay = floor(mod(nDate,1000000) / 10000);
	local nMon = mod(floor(nDate / 1000000) , 100)
	local nTime = nMon * 1000000 + nDay * 10000 

	if (GetTask(nThuongTop_1_2) ~= nWeekDay) then
	SetTask(nThuongTop_1_2, nWeekDay)
	SetTask(nThuongTop_1, 0)
	SetTask(nThuongTop_2, 0)
	SetTask(nThuongTop_3, 0)
	end
	
	if (GetTask(nThuongTop_1) >= 1) then
		Talk(1,"","Các hạ đã nhận thưởng rồi")
		return 1
	end
	
	Title_AddTitle(TitleIDAward, 2, nTime)
	Title_ActiveTitle(TitleIDAward)
	SetTask(nThuongTop_1, 1)
	SetTask(1122, TitleIDAward)
	for i = 1, Xu1 do
	AddStackItem(1,4,417,1,1,0,0,0)
	end
	tbAwardTemplet:GiveAwardByList(tbAwardRank[RankNum], "Phần thưởng đua top")
	Say("Chúc mừng đại hiệp đã nhận thưởng Top Cao Thủ thành công")
--------------------------------------------------------------------------------------------
end
-------
function ReceiveAwardActive2(RankType, RankNum)
	local TitleIDAward
	local TitleIDName
	local Xu1
	if RankType == 1 then
		TitleIDAward = _TitleTopLvl[RankNum].TitleID
		TitleIDName = _TitleTopLvl[RankNum].TitleName
		Xu1 = _TitleTopLvl[RankNum].Xu
	elseif RankType == 2 then
		TitleIDAward = _TitleTopMoney[RankNum].TitleID
		TitleIDName = _TitleTopMoney[RankNum].TitleName
		Xu1 = _TitleTopMoney[RankNum].Xu
	elseif RankType == 3 then
		TitleIDAward = _TitleFaction[GetFaction()][GetSex()].TitleID
		TitleIDName = _TitleFaction[GetFaction()][GetSex()].TitleName
		Xu1 = _TitleFaction[GetFaction()][GetSex()][RankNum].Xu
	end
	local TimeActive = ((7 - tonumber(date("%w"))) * 24) + (24 - tonumber(GetLocalDate("%H")))
	if tonumber(date("%w")) == 0 then
		TimeActive = (24 - tonumber(GetLocalDate("%H")))
	end
-----------------------------------------------------------------------------------
	local nDate = tonumber(GetLocalDate("%Y%m%d%H%M"));
	local n_item_date = tonumber(FormatTime2String("%Y%m%d%H%M",ITEM_GetExpiredTime(nItemIndex)));
	local n_cur_date = tonumber(GetLocalDate("%Y%m%d%H%M"));
	local nWeekDay = tonumber(GetLocalDate("%w"))
	local nServerTime = GetCurServerTime()+ (7*24*60*60); 
	local nDate = FormatTime2Number(nServerTime);
	local nDay = floor(mod(nDate,1000000) / 10000);
	local nMon = mod(floor(nDate / 1000000) , 100)
	local nTime = nMon * 1000000 + nDay * 10000 

	if (GetTask(nThuongTop_1_2) ~= nWeekDay) then
	SetTask(nThuongTop_1_2, nWeekDay)
	SetTask(nThuongTop_1, 0)
	SetTask(nThuongTop_2, 0)
	SetTask(nThuongTop_3, 0)
	end

	
	if (GetTask(nThuongTop_2) >= 1) then
		Talk(1,"","Các hạ đã nhận thưởng rồi")
		return 1
	end
	
	Title_AddTitle(TitleIDAward, 2, nTime)
	Title_ActiveTitle(TitleIDAward)
	SetTask(nThuongTop_2, 1)
	SetTask(1122, TitleIDAward)
	for i = 1, Xu1 do
	AddStackItem(1,4,417,1,1,0,0,0)
	end
	Say("Chúc mừng đại hiệp đã nhận thưởng Top Phú hộ thành công")
--------------------------------------------------------------------------------------------
end
-------
function ReceiveAwardActive3(RankType, RankNum)
	local TitleIDAward
	local TitleIDName
	local Xu1
	if RankType == 1 then
		TitleIDAward = _TitleTopLvl[RankNum].TitleID
		TitleIDName = _TitleTopLvl[RankNum].TitleName
		Xu1 = _TitleTopLvl[RankNum].Xu
	elseif RankType == 2 then
		TitleIDAward = _TitleTopMoney[RankNum].TitleID
		TitleIDName = _TitleTopMoney[RankNum].TitleName
		Xu1 = _TitleTopLvl[RankNum].Xu
	elseif RankType == 3 then
		TitleIDAward = _TitleFaction[GetFaction()][GetSex()].TitleID
		TitleIDName = _TitleFaction[GetFaction()][GetSex()].TitleName
		Xu1 = _TitleFaction[GetFaction()][GetSex()].Xu
	end
	local TimeActive = ((7 - tonumber(date("%w"))) * 24) + (24 - tonumber(GetLocalDate("%H")))
	if tonumber(date("%w")) == 0 then
		TimeActive = (24 - tonumber(GetLocalDate("%H")))
	end
-----------------------------------------------------------------------------------
	local nDate = tonumber(GetLocalDate("%Y%m%d%H%M"));
	local n_item_date = tonumber(FormatTime2String("%Y%m%d%H%M",ITEM_GetExpiredTime(nItemIndex)));
	local n_cur_date = tonumber(GetLocalDate("%Y%m%d%H%M"));
	local nWeekDay = tonumber(GetLocalDate("%w"))
	local nServerTime = GetCurServerTime()+ (7*24*60*60); 
	local nDate = FormatTime2Number(nServerTime);
	local nDay = floor(mod(nDate,1000000) / 10000);
	local nMon = mod(floor(nDate / 1000000) , 100)
	local nTime = nMon * 1000000 + nDay * 10000 

	if (GetTask(nThuongTop_1_2) ~= nWeekDay) then
	SetTask(nThuongTop_1_2, nWeekDay)
	SetTask(nThuongTop_1, 0)
	SetTask(nThuongTop_2, 0)
	SetTask(nThuongTop_3, 0)
	end

	
	if (GetTask(nThuongTop_3) >= 1) then
		Talk(1,"","Các hạ đã nhận thưởng rồi")
		return 1
	end
	
	Title_AddTitle(TitleIDAward, 2, nTime)
	Title_ActiveTitle(TitleIDAward)
	SetTask(nThuongTop_3, 1)
	SetTask(1122, TitleIDAward)
	for i = 1, Xu1 do
	AddStackItem(1,4,417,1,1,0,0,0)
	end
	Say("Chúc mừng đại hiệp đã nhận thưởng Top môn phái thành công")
--------------------------------------------------------------------------------------------
end

--==================================================================================

function ViewTOP(sel)
	local Str = ""
	if sel == 1 then
		if FALSE(_PlayersNameTb["TopCaoThu"][1].Name) then
			Str = "<color=Orange>Lễ quan: <color>Hiện tại chưa có xếp hạng, xin đại hiệp đợi thông báo!\n"
		else
			for i = 1, 4 do
				Str = Str.."Cao thủ Top [<color=yellow>"..i.."<color>]: <color=fire>".._PlayersNameTb["TopCaoThu"][i].Name.."<color> - Đẳng cấp: <color=green>".._PlayersNameTb["TopCaoThu"][i].Level.."<color>\n"
			end
		end
	elseif sel == 2 then
		if FALSE(_PlayersNameTb["TopPhuHo"][1].Name) then
			Str = "<color=Orange>Lễ quan: <color>Hiện tại chưa có xếp hạng, xin đại hiệp đợi thông báo!\n"
		else
			for i = 1, 4 do
				Str = Str.."Phú hộ TOP [<color=yellow>"..i.."<color>]: <color=fire>".._PlayersNameTb["TopPhuHo"][i].Name.."<color> - Tiền: <color=green>".._PlayersNameTb["TopPhuHo"][i].Money.."<color> lượng\n"
			end
		end
	elseif sel == 3 then
		if FALSE(_PlayersNameTb["TopMonPhai"]["shaolin"].Name) then
			Str = Str.."<color=white>Hiện chưa có danh sách của Thiếu lâm<color>\n"
		else
			Str = Str.."Cao thủ <color=yellow>Thiếu lâm<color>: <color=fire>".._PlayersNameTb["TopMonPhai"]["shaolin"].Name.."<color> - Đẳng cấp: <color=green>".._PlayersNameTb["TopMonPhai"]["shaolin"].Level.."<color>\n"
		end
		if FALSE(_PlayersNameTb["TopMonPhai"]["tianwang"].Name) then
			Str = Str.."<color=white>Hiện chưa có danh sách của Thiên vương<color>\n"
		else
			Str = Str.."Cao thủ <color=yellow>Thiên vương<color>: <color=fire>".._PlayersNameTb["TopMonPhai"]["tianwang"].Name.."<color> - Đẳng cấp: <color=green>".._PlayersNameTb["TopMonPhai"]["tianwang"].Level.."<color>\n"
		end
		if FALSE(_PlayersNameTb["TopMonPhai"]["tangmen"].Name) then
			Str = Str.."<color=white>Hiện chưa có danh sách của Đường môn<color>\n"
		else
			Str = Str.."Cao thủ <color=yellow>Đường môn<color>: <color=fire>".._PlayersNameTb["TopMonPhai"]["tangmen"].Name.."<color> - Đẳng cấp: <color=green>".._PlayersNameTb["TopMonPhai"]["tangmen"].Level.."<color>\n"
		end
		if FALSE(_PlayersNameTb["TopMonPhai"]["wudu"].Name) then
			Str = Str.."<color=white>Hiện chưa có danh sách của Ngũ độc<color>\n"
		else
			Str = Str.."Cao thủ <color=yellow>Ngũ độc<color>: <color=fire>".._PlayersNameTb["TopMonPhai"]["wudu"].Name.."<color> - Đẳng cấp: <color=green>".._PlayersNameTb["TopMonPhai"]["wudu"].Level.."<color>\n"
		end
		if FALSE(_PlayersNameTb["TopMonPhai"]["emei"].Name) then
			Str = Str.."<color=white>Hiện chưa có danh sách của Nga my<color>\n"
		else
			Str = Str.."Cao thủ <color=yellow>Nga my<color>: <color=fire>".._PlayersNameTb["TopMonPhai"]["emei"].Name.."<color> - Đẳng cấp: <color=green>".._PlayersNameTb["TopMonPhai"]["emei"].Level.."<color>\n"
		end
		if FALSE(_PlayersNameTb["TopMonPhai"]["cuiyan"].Name) then
			Str = Str.."<color=white>Hiện chưa có danh sách của Thúy yên<color>\n"
		else
			Str = Str.."Cao thủ <color=yellow>Thúy yên<color>: <color=fire>".._PlayersNameTb["TopMonPhai"]["cuiyan"].Name.."<color> - Đẳng cấp: <color=green>".._PlayersNameTb["TopMonPhai"]["cuiyan"].Level.."<color>\n"
		end
		if FALSE(_PlayersNameTb["TopMonPhai"]["gaibang"].Name) then
			Str = Str.."<color=white>Hiện chưa có danh sách của Cái bang<color>\n"
		else
			Str = Str.."Cao thủ <color=yellow>Cái bang<color>: <color=fire>".._PlayersNameTb["TopMonPhai"]["gaibang"].Name.."<color> - Đẳng cấp: <color=green>".._PlayersNameTb["TopMonPhai"]["gaibang"].Level.."<color>\n"
		end
		if FALSE(_PlayersNameTb["TopMonPhai"]["tianren"].Name) then
			Str = Str.."<color=white>Hiện chưa có danh sách của Thiên nhẫn<color>\n"
		else
			Str = Str.."Cao thủ <color=yellow>Thiên nhẫn<color>: <color=fire>".._PlayersNameTb["TopMonPhai"]["tianren"].Name.."<color> - Đẳng cấp: <color=green>".._PlayersNameTb["TopMonPhai"]["tianren"].Level.."<color>\n"
		end
		if FALSE(_PlayersNameTb["TopMonPhai"]["wudang"].Name) then
			Str = Str.."<color=white>Hiện chưa có danh sách của Võ đang<color>\n"
		else
			Str = Str.."Cao thủ <color=yellow>Võ đang<color>: <color=fire>".._PlayersNameTb["TopMonPhai"]["wudang"].Name.."<color> - Đẳng cấp: <color=green>".._PlayersNameTb["TopMonPhai"]["wudang"].Level.."<color>\n"
		end
		if FALSE(_PlayersNameTb["TopMonPhai"]["kunlun"].Name) then
			Str = Str.."<color=white>Hiện chưa có danh sách của Côn lôn<color>\n"
		else
			Str = Str.."Cao thủ <color=yellow>Côn lôn<color>: <color=fire>".._PlayersNameTb["TopMonPhai"]["kunlun"].Name.."<color> - Đẳng cấp: <color=green>".._PlayersNameTb["TopMonPhai"]["kunlun"].Level.."<color>\n"
		end
	end
	CreateNewSayEx("<link=image:\\spr\\skill\\others\\title_dg.spr><link><color>"..Str, {{"Quay lại", GetAwardTOPPlayers}, {"Kết thúc đối thoại", OnCancel}})
end

function FALSE(nValue)
	if (nValue == nil or nValue == 0 or nValue == "") then
		return 1
	else
		return nil
	end
end

function OnCancel()
end
