Include("\\script\\lib\\player.lua")
IncludeLib("RELAYLADDER");
IncludeLib("TONG")

function BangXepHang(PlayerIndex)
	local Player = Player:New(PlayerIndex)
	if Player:GetLevel() >= 10 then
		-- print("PlayerIndex: "..PlayerIndex)
		XepHangTop10CaoThu(PlayerIndex)
		XepHangTop10PhuHo(PlayerIndex)
		XepHangTop10MonPhai(PlayerIndex)
		BangXepHangTop10PhuHoMonPhai(PlayerIndex)
		XepHangTop10CaoThuLienDau(PlayerIndex)
	end
end

function DelPlayersRank()
	for i=10277, 10286 do -- môn phái cao thủ
		Ladder_ClearLadder(i)
	end
	for i=10265, 10275 do -- môn phái phú hộ
		Ladder_ClearLadder(i)
	end
	Ladder_ClearLadder(10287) -- cao thủ
	Ladder_ClearLadder(10288) -- phú hộ
	Ladder_ClearLadder(10195) -- liên đấu
	Ladder_ClearLadder(10119) -- săn boss sát thủ
	for i=10120, 10122 do -- thân thủ phi phàm
		Ladder_ClearLadder(i)
	end
	Ladder_ClearLadder(10230) -- số trận thắng hoa sơn đại chien
	Ladder_ClearLadder(10231) -- số người hạ gục được trong hoa sơn đại chien
	Ladder_ClearLadder(10006) -- nhiệm vụ dã tẩu
	Ladder_ClearLadder(10228) -- thời gian online
	Ladder_ClearLadder(10229) -- nộp khiêu chien lệnh
	Ladder_ClearLadder(10232) -- nhím béo phì
	Ladder_ClearLadder(10233) -- viêm đế bảo tàng
	Msg2Player("Xóa xếp hạng <enter><color=green>môn phái cao thủ<enter>môn phái phú hộ<enter>thập đại cao thủ<enter>thập đại phú hộ<enter>thập đại liên đấu vinh dự<enter>hoang dã thập đại cao thủ<enter>...")
end

function XepHangTop10CaoThu(PlayerIndex)
	local Player = Player:New(PlayerIndex)
	Ladder_NewLadder(10287, Player:GetName(), Player:GetLevel(), 1);
end

function XepHangTop10PhuHo(PlayerIndex)
	local Player = Player:New(PlayerIndex)
	local AllMoney = (Player:GetCash() + Player:GetBoxMoney())
	Ladder_NewLadder(10288, Player:GetName(), AllMoney, 1);
end

function XepHangTop10MonPhai(PlayerIndex)
	local Player = Player:New(PlayerIndex)
	local player_Faction = Player:GetFaction()
	local szTongName, nTongID = Player:GetTong();	
	if Player:GetLevel() >= 10 then
		if (player_Faction == "cuiyan") then	
			Ladder_NewLadder(10282, Player:GetName(), Player:GetLevel(), 1);
		elseif (player_Faction == "emei") then				
			Ladder_NewLadder(10281, Player:GetName(), Player:GetLevel(), 1);
		elseif (player_Faction == "tangmen") then
			Ladder_NewLadder(10279, Player:GetName(), Player:GetLevel(), 1);
		elseif (player_Faction == "wudu") then
			Ladder_NewLadder(10280, Player:GetName(), Player:GetLevel(), 1);
		elseif (player_Faction == "tianwang") then
			Ladder_NewLadder(10278, Player:GetName(), Player:GetLevel(), 1);
		elseif (player_Faction == "shaolin") then
			Ladder_NewLadder(10277, Player:GetName(), Player:GetLevel(), 1);
		elseif (player_Faction == "wudang") then
			Ladder_NewLadder(10285, Player:GetName(), Player:GetLevel(), 1);
		elseif (player_Faction == "kunlun") then
			Ladder_NewLadder(10286, Player:GetName(), Player:GetLevel(), 1);
		elseif (player_Faction == "tianren") then
			Ladder_NewLadder(10284, Player:GetName(), Player:GetLevel(), 1);
		elseif (player_Faction == "gaibang") then
			Ladder_NewLadder(10283, Player:GetName(), Player:GetLevel(), 1);
		else
				if szTongName == nil or szTongName == "" then
						if Player:GetCamp() == 4 then
								Ladder_NewLadder(10119, Player:GetName(), Player:GetLevel(), 1);
						end
				end
		end
	end
end

function BangXepHangTop10PhuHoMonPhai(PlayerIndex)
	local Player = Player:New(PlayerIndex)
	local player_Faction = Player:GetFaction()
	if Player:GetLevel() >= 10 then
		if (player_Faction == "cuiyan") then	
			Ladder_NewLadder(10265, Player:GetName(),(Player:GetCash() + Player:GetBoxMoney()),1);
		elseif (player_Faction == "emei") then				
			Ladder_NewLadder(10266, Player:GetName(),(Player:GetCash() + Player:GetBoxMoney()),1);
		elseif (player_Faction == "tangmen") then
			Ladder_NewLadder(10267, Player:GetName(),(Player:GetCash() + Player:GetBoxMoney()),1);
		elseif (player_Faction == "wudu") then
			Ladder_NewLadder(10268, Player:GetName(),(Player:GetCash() + Player:GetBoxMoney()),1);
		elseif (player_Faction == "tianwang") then
			Ladder_NewLadder(10269, Player:GetName(),(Player:GetCash() + Player:GetBoxMoney()),1);
		elseif (player_Faction == "shaolin") then
			Ladder_NewLadder(10270, Player:GetName(),(Player:GetCash() + Player:GetBoxMoney()),1);
		elseif (player_Faction == "wudang") then
			Ladder_NewLadder(10271, Player:GetName(),(Player:GetCash() + Player:GetBoxMoney()),1);
		elseif (player_Faction == "kunlun") then
			Ladder_NewLadder(10272, Player:GetName(),(Player:GetCash() + Player:GetBoxMoney()),1);
		elseif (player_Faction == "tianren") then
			Ladder_NewLadder(10273, Player:GetName(),(Player:GetCash() + Player:GetBoxMoney()),1);
		elseif (player_Faction == "gaibang") then
			Ladder_NewLadder(10274, Player:GetName(),(Player:GetCash() + Player:GetBoxMoney()),1);
		elseif (GetLastFactionNumber() == 10) then
			Ladder_NewLadder(10275, Player:GetName(),(Player:GetCash() + Player:GetBoxMoney()),1);
		end
	end
end

function XepHangTop10CaoThuLienDau(PlayerIndex)
	local Player = Player:New(PlayerIndex)
	Ladder_NewLadder(10195, Player:GetName(), Player:GetTask(2501),1);
end

-- 10250 battle
-- 10262 denggao
-- 10189, tbMOONCAKE_LADDERID 
-- 10190, tbMOONCAKE_LADDERID 
-- 10191, tbMOONCAKE_LADDERID 
-- 10192, tbMOONCAKE_LADDERID 
-- 10193, tbMOONCAKE_LADDERID 
-- 10194, tbMOONCAKE_LADDERID 
-- 10195 phong ba -------------------------------------------------------
-- STORM_LADDERID_WEEK1	= 10182
-- STORM_LADDERID_WEEK2	= 10183
-- STORM_LADDERID_WEEK3	= 10184
-- STORM_LADDERID_WEEK4	= 10185
-- STORM_LADDERID_MONTH	= 10186
-- ['Thành Đô'] = 10228 ------------------------------------------------
-- ['Phượng Tường'] = 10229 ------------------------------------------
-- ['Biện Kinh'] = 10230 -----------------------------------------------
-- ['Lâm An'] = 10231 ------------------------------------------------
-- ['Đại Lý'] = 10232 --------------------------------------------------
-- ['Tương Dương'] = 10233 ------------------------------------------
-- ['Dương Châu'] = 10234 
-- PHB_WULIN = 10227
-- 10263,10264,10265 event zhongqui_jieri
-- 10118 dã tẩu
-- 10188  nhiệm vụ giáo  dục đồng hành
-- 10179 vượt ải
-- 10180 vượt ải
-- 10235 vượt ải
-- ladder = 10120 võ lâm đại hội ------------------------------------
-- ladder = 10121 võ lâm đại hội ------------------------------------
-- ladder = 10122 võ lâm đại hội ------------------------------------
-- ladder = 10123 võ lâm đại hội
-- ladder = 10124 võ lâm đại hội
-- ladder = 10125 võ lâm đại hội
-- ladder = 10126 võ lâm đại hội
-- ladder = 10127 võ lâm đại hội
-- ladder = 10128 võ lâm đại hội
-- ladder = 10129 võ lâm đại hội
-- 10261 công thành
-- 10269 loạn chi?n cửu châu cốc
-- LadderId = 10141 thuy?n rồng
-- LadderId = 10142 thuy?n rồng
-- ladder = 10131 freshman_match
-- ladder = 10132 freshman_match
-- ladder = 10133 freshman_match
-- ladder = 10134 freshman_match
-- ladder = 10135 freshman_match
-- ladder = 10136 freshman_match
-- ladder = 10137 freshman_match
-- ladder = 10138 freshman_match
-- ladder = 10139 freshman_match
-- ladder = 10140 freshman_match
-- 10252 viêm đ? bảo tàng
-- 10237 tàng bảo đồ
-- 10187 t?n sứ bảo rương 

-- 10006 x?p hạng nhiệm vụ dã tẩu

