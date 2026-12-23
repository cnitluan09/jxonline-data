EnemySay = 
{
	{"<link=image[0,8]:\\spr\\npcres\\passerby\\passerby092\\passerby092_st.spr><link><color>","Sứ giả liên đấu"}, --
}

function FunctionLeagueMatch()
	local szTitle = EnemySay[1][1]..CheckLgMatchName().."<enter>"..CheckLGMatchType().."<enter>"..GetStateGlMatch().."<enter>"..CheckCityNameVsLevelAndGroup()..GetGroupAndPlayer()..""
	local tbOpt = 
	{
		{"Kết thúc đối thoại.",OnCancel},
	}
	CreateNewSayEx(szTitle, tbOpt)
end
--================================================-- Liên đấu --===============================================--
-- Tính năng:
	-- Người thắng sẽ nhận đc 3 triệu Kinh nghiệm ở cả Sơ - Trung cấp và Cao cấp
	-- người thua hoặc hòa sẽ nhận đc 1.5 triệu Kinh nghiệm ở cả Sơ - Trung cấp và Cao cấp
	-- Cao cấp người thắng sẽ nhận đc 15 điểm Vinh Dự, thua sẽ không có điểm vinh dự, hòa nhau  sẽ đc 9 điểm vinh dự.
	-- Sơ - Trung cấp người thắng sẽ nhận đc 10 điểm Vinh Dự, thua sẽ không có điểm vinh dự, hòa nhau sẽ đc 7 điểm vinh dự
	-- Công khai minh bạch trong việc xếp hạng
	-- Vào đấu trường sẽ ko thể di chuyển vật phẩm trong hành trang, và có thể sử dụng vật phẩm trong thanh công cụ.
	-- Xóa bỏ độ năng động khi tham gia Liên đấu
	-- Hiện tại thời gian bắt đầu từ ngày 8 đến 28 hàng tháng
	-- Hình thức đơn đấu tự do, n_ntype = 5
	-- Các ngày đầu tuần từ thứ 2 đến thứ 6 đấu mỗi ngày 4 trận từ 19h~20h00. Các ngày cuối tuần thứ 7 và chủ nhật đấu 8 trận mỗi ngày từ 18h~19h00 và 21h~22h00
	-- đã xóa bỏ độ năng động cộng thêm khi tham gia liên đấu
	-- việt hóa và chỉnh sửa hoàn toàn các câu thoại và thông báo
	-- Tất cả mọi người có thể báo danh tham gia liên đấu ở thất đại thành thị, không cần phân chia MapID, hệ thống sẽ tự nhận diện và đưa vào khu vực thi đấu khu vực <~ 199 và 120 ~ 
	-- 1 đấu trường 10x10 ô = 100 ô x2 người = 200 người tối đa trong 1 đấu trường, có 8 đấu trường <=> 800 ô <=> 1600 người thi đấu tối đa trong 1 lần (có thể mở thêm 2 đấu trường cho mỗi 2 Level)
	-- tất cả người tham gia báo danh đều sẽ đưa và 1 Map võ lâm liên đấu (1), báo danh vào đấu trường hệ thống sẽ tính tổng người đã có trong đấu trường, nếu đấu trường nào ít hơn 200 người
	-- hệ thống sẽ đưa vào, nếu bằng 200 người hệ thống sẽ tiến hành đưa vào đấu trường tiếp theo.	
Include("\\script\\missions\\leaguematch\\head.lua")

CityNameWithMapID = {{1, "Phượng Tường"},{11, "Thành Đô"},{37, "Biện Kinh"},{78, "Tương Dương"},{80, "Dương Châu"},{162, "Đại Lý"},{176, "Lâm An"},}
SubWorldLvl1 = {{506, "(1)"},{507, "(2)"},{508, "(3)"},{509, "(4)"},{510, "(5)"},{511, "(6)"},{512, "(7)"},{513, "(8)"},}
SubWorldLvl2 = {{516, "(1)"},{517, "(2)"},{518, "(3)"},{519, "(4)"},{520, "(5)"},{521, "(6)"},{522, "(7)"},{523, "(8)"},}

function GetGroupAndPlayer()
	local String1 = "Error String1"
	local String2 = "Error String2"
	local OldSubWorld = SubWorld
	for i = 1, 8 do
		SubWorld = SubWorldLvl1[i][1];
			if getn(wlls_get_ms_troop()) < WLLS_MAX_COUNT then
				local String1_1 = "<color=pink>-------------------[<color><color=Orange>Sơ - Tr"
				local String1_2 = "ung cấp<color><bclr><color=pink>]-------------------<color>Đấu tr"
				local String1_3 = "ường: <color=green>"..i.."<color> - Số người: <color=gree"
				local String1_4 = "n>"..getn(wlls_get_ms_troop()).."<color> - Tổng người: <col"
				local String1_5 = "or=green>"..(getn(wlls_get_ms_troop()) + ((i-1)*200)).."<color>"
				String1 = String1_1..String1_2..String1_3..String1_4..String1_5
				break;
			end
	end
	for i = 1, 8 do
		SubWorld = SubWorldLvl2[i][1];
			if getn(wlls_get_ms_troop()) < WLLS_MAX_COUNT then
				local String2_1 = "<color=pink>-----------------------[<color><color=Orange>Cao cấp<"
				local String2_2 = "color><bclr><color=pink>]----------------------<color>Đấu trường: <color"
				local String2_3 = "=green>"..i.."<color> - Số người: <color=green"
				local String2_4 = ">"..getn(wlls_get_ms_troop()).."<color> - Tổng người: <color=g"
				local String2_5 = "reen>"..(getn(wlls_get_ms_troop()) + ((i-1)*200)).."<color>"
				String2 = String2_1..String2_2..String2_3..String2_4..String2_5
				break;
			end
	end
	SubWorld = OldSubWorld
	return "<enter>"..String2.."<enter>"..String1.."";
end

function CityNameWithMapID(MapID)
	for i = 1, getn(CityNameWithMapID) do
		if CityNameWithMapID[i][1] == MapID then
			return CityNameWithMapID[i][2];
		end
	end
end

function CheckCityNameVsLevelAndGroup()
	local NowDayw = tonumber(date("%w"))
	local strNowDayw
	if NowDayw == 0 or NowDayw >= 6 then
		strNowDayw = "đấu <color=yellow>8<color> trận, từ <color=yellow>18h00 ~ 19h00<color> và <color=yellow>20h00 ~ 21h00<color>"
	else
		strNowDayw = "đấu <color=yellow>4<color> trận, từ <color=yellow>19h00 ~ 20h00<color><enter>"
	end
	return "Hôm nay: "..strNowDayw..""
end

function CheckLgMatchName()
	return "Tính năng : <color=yellow>Võ Lâm Liên Đấu<color>";
end

function GetStateGlMatch()
	local n_timer = GetGlbValue(GLB_WLLS_TIME) + 1
			n_timer = WLLS_TIMER_PREP_TOTAL - n_timer
	local n_matchphase = GetGlbValue( 820 );
	if n_matchphase < 2 then
		return "Trạng thái: <color=pink>Tạm nghỉ, tiến hành nhận thưởng<color>";
	elseif n_matchphase == 2 then
		return "Trạng thái: <color=green>Chưa tới giờ báo danh<color>";
	elseif n_matchphase == 3 then
		return "Trạng thái: <color=yellow>Chuẩn bị báo danh<color>";
	elseif n_matchphase == 4 then
		return "Trạng thái: <color=Water>Tiến hành báo danh<color>, thời gian còn <color=yellow>"..ceil(n_timer*WLLS_TIMER_PREP_FREQ/60).." phút<color>";
	elseif n_matchphase == 5 then
		local n_resttime = 120 - GetGlbValue(825)
		local n_resttime = ceil(n_resttime*5/60)
		return "Trạng thái: <color=yellow>Đang thi đấu, thời gian còn<color> <color=blue>"..n_resttime.." phút<color>";
	end
end

function CheckLGMatchType()
	local n_ntype = GetGlbValue(824);
	if n_ntype == 0 then
		return "Hình thức : <color=red>Tính năng chưa được mở<color>";
	elseif (WLLS_TAB[n_ntype].max_member <= 1) then
		return "Hình thức : <color=green>Đơn đấu tự do<color> - n_ntype: <color=green>"..n_ntype.."<color>";
	elseif (WLLS_TAB[n_ntype].max_member > 1) then
		return "Hình thức : <color=green>Đấu nhiều người<color> - n_ntype: <color=green>"..n_ntype.."<color>";
	end
end

--==============================================-- END - Liên đấu --============================================--