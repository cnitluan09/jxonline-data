Include( "\\script\\missions\\leaguematch\\head.lua" )
Include( "\\script\\missions\\leaguematch\\npc\\head.lua" )

function wlls_want2transback()
	local n_oldidx = SubWorld
	local SubWorld = SubWorldID2Idx(wlls_get_mapid(3))
	local n_camp = wlls_findfriend(WLLS_MSID_COMBAT, GetName())
	SubWorld = n_oldidx
	if (n_camp) then
		Say("Thị vệ hội trường: Chiến đội của bạn không phải đang thi đấu sao? Nếu bây giờ rời đội sẽ không thể lãnh phần thưởng. Bạn nghĩ kỹ chưa?",
			2, "Đúng vậy!/wlls_transback", "Không cần!/OnCancel")
	else
		wlls_transback()
	end
end

--检查是否可以进入准备场，成功返回（n_matchtype,leagueid），否则返回nil
function wlls_ready2join()
	local n_mtype, n_group = wlls_get_mapinfo()
	local n_lid = wlls_check_player(GetName(), nil, n_mtype)
	if (FALSE(n_lid)) then
		wlls_transback()
		return nil
	end
	
	local n_matchphase = GetGlbValue(GLB_WLLS_PHASE)
	if (n_matchphase < 3) then
		-- Say("Bây giờ bạn ngươi chưa thi đấu, có cần ta đưa ngươi về?", 2, "Đúng vậy!/wlls_transback", "Ta chưa muốn về!/OnCancel")
		Say("Hiện tại vẫn chưa tới giờ thi đấu, có cần ta đưa ngươi về?", 3, "Đúng vậy!/wlls_transback", "Ta muốn kiểm tra tình hình thi đấu hiện tại/wlls_query", "Ta chưa muốn về!/OnCancel")
		return nil
	end
	
	local tb_option = wlls_add_option({"Ta muốn kiểm tra tình hình thi đấu hiện tại/wlls_query"}, "Không cần")
	if (n_matchphase == 3) then	--间歇时间
		--如果不是最后一场？
		Say("Xin hãy tạm nghỉ ở đây! Hiện vẫn chưa bắt đầu thi đấu, ngươi còn yêu cầu nào không?", getn(tb_option), tb_option)
		-- Say("Xin hãy tạm nghỉ ở đây! Hiện vẫn chưa bắt đầu thi đấu, ngươi còn yêu cầu nào không?", 3, "Ta muốn kiểm tra tình hình thi đấu hiện tại/wlls_query", "Không cần/OnCancel")
		return nil
	end
	
	--判断是否越级
	local str = wlls_levelcheck(n_lid)
	if (str) then
		Say("Quan viên hội trường:"..str, 2, "Ta muốn rời khỏi hội trường!/wlls_want2transback", "Không cần!/OnCancel")
		return nil
	end

	if (n_matchphase == 5) then	--比赛时间
		local n_combatmap = wlls_get_mapid(3, n_mtype, n_group)
		local n_resttime = WLLS_TIMER_FIGHT_TOTAL - GetGlbValue(GLB_WLLS_TIME)
		n_resttime = ceil(n_resttime*WLLS_TIMER_FIGHT_FREQ/60)
		Say("Vẫn đang tiến hành thi đấu! Thời gian kết thúc còn <color=yellow>"..n_resttime.." phút<color>, bạn cần giúp đỡ gì không?", getn(tb_option), tb_option)
		return nil
	end

	if (n_matchphase == 4) then	--准备时间
		return n_mtype, n_lid
	end
	
	print("n_matchphase error! :"..n_matchphase)
end

function main()
	if (GetSkillState(314) == 1) then
		RemoveSkillState(314);
		Msg2Player("Đã xóa hiệu ứng <enter>           [<color=white>Hồi máu, hồi năng lượng<color>] <enter>           trên nhân vật.")
	end
	local n_mtype, n_lid = wlls_ready2join()
	if (FALSE(n_mtype)) then
		return
	end
	
	local nLevel	= wlls_get_level(n_mtype)
	if (not wlls_CheckIsOpen(nLevel)) then
		return
	end
	
	local tb_option = 
	{	
		"Ta muốn tham chiến!/wlls_en1",
		"Không cần/OnCancel",
	}
	-- wlls_add_option(tb_option, "Không cần")
	Say("Hiện liên đấu đang trong giai đoạn báo danh, muốn tham gia thi đấu phải không?", getn(tb_option), tb_option)
	
	local _, _, n_count = LG_GetLeagueInfo(n_lid)
	local n_type = GetGlbValue(GLB_WLLS_TYPE)
	local n_maxmem = WLLS_TAB[n_type].max_member
	if (n_count < n_maxmem) then
		Msg2Player("Nhóm của bạn hiện chỉ còn<color=yellow>"..n_count.."<color>thành viên, chiến đội của bạn có thể gia nhập nhiều nhất<color=yellow>"..n_maxmem.."<color>thành viên.")
	end
end

function wlls_en1()
	Say("Võ lâm liên đấu không được sử dụng <color=red> bất cứ loại dược phẩm PK nào<color>, <color=yellow>các hiệu quả hỗ trợ cho kỹ năng cũng bị vô hiệu<color>. Sau khi bắt đầu thi đấu có thể <color=yellow>điều phối lại các kỹ năng<color>. Trước khi vào đấu trường cần xem lại độ hao mòn của các trang bị, đấu trường không cho phép vứt trang bị ra ngoài",2, "Ta đã sẵn sàng!/wlls_en2", "Ta sẽ quay lại sau!/OnCancel")
end

function wlls_en2()
	Say("Quan viên hội trường:<color=red>Vào khu vực chuẩn bị và khu vực thi đấu, người chơi không thể di chuyển vật phẩm trong hành trang nhưng vẫn có thể sử dụng vật phẩm trong thanh công cụ và hành trang. Ngươi hãy kiểm tra lại vật phẩm trong thanh công cụ đã đầy hay chưa?",2,"Xác nhận/wlls_en3", "Ta chưa sẵn sàng!/OnCancel")
end

function wlls_en3()
	local n_mtype, n_lid = wlls_ready2join()
	if (FALSE(n_mtype)) then return end
	if not wlls_en_check() then return end
	
	local szResult = n_mtype.." "..GetName()
	LG_ApplyDoScript(0, "", "", "\\script\\leaguematch\\joinmatch.lua", "wlls_want2join", szResult , "", "")
end

