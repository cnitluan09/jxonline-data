Include("\\script\\event\\storm\\head.lua")
Include("\\script\\lib\\basic.lua")
Include("\\script\\lib\\say.lua")
Include("\\script\\task\\task_addplayerexp.lua")  --给玩家累加经验的公共函数

IncludeLib("FILESYS")
IncludeLib("TITLE")
IncludeLib("ITEM")

--名次的文字描述
TB_STORM_LADDERNAME = {"Quán quân", "á quân", "Hạng 3", " Hạng 4", " Hạng 5",
	"Hạng 6", " Hạng 7", " Hạng 8", " Hạng 9", " Hạng 10", "không có trong bảng xếp hạng", "Không có xếp hạng"}

--武林盟传人	
STORM_WLMCR = "<#><link=image[0,1]:\\spr\\npcres\\passerby\\passerby092\\passerby092_st.spr>Võ lâm truyền nhân<link>"

--检查指定的awardtype
--awardid == nil	返回：积分+/-排行	可以领取的所有奖励
--awardid > 0		返回：nil不可以领取	否则返回积分+/-排行
function storm_checkaward(awardtype, awardid)
	storm_anotherday()
	
	if (awardtype == nil or TB_STORM_AWARD[awardtype] == nil) then
		return nil
	end
	
	if (GetTask(TB_STORM_AWARD[awardtype][3]) > 0) then
		Say("Xin lỗi! "..TB_STORM_AWARD[awardtype][1].."phần thưởng của ngươi đã nhận qua rồi!", 0)
		return nil
	end
	
	local awardvalue = 0
	if (TB_STORM_AWARD[awardtype][2] == 1) then
		awardvalue = -storm_getrank(awardtype)	--用负数作比较更方便
	else
		awardvalue = GetTask(TB_STORM_AWARD[awardtype][4])
	end
	
	if (awardid == nil) then
		local tb_award = {}
		local awardlevel = awardvalue
		for i = 1, getn(TB_STORM_AWARD[awardtype][5]) do
			if (awardvalue >= TB_STORM_AWARD[awardtype][5][i][1]) then
				if (awardlevel == TB_STORM_AWARD[awardtype][5][i][1] or getn(tb_award) == 0) then	--不能领低级奖励
					awardlevel = TB_STORM_AWARD[awardtype][5][i][1]
					tb_award[getn(tb_award)+1] = i
				end
			end
		end
		return awardvalue, tb_award
	else
		if (awardvalue < TB_STORM_AWARD[awardtype][5][awardid][1]) then
			Say("Võ lâm truyền nhân: Hình như ngươi không thể nhận phần thưởng này!", 0)
			return nil
		else
			return awardvalue
		end
	end
end

--主对话
function storm_main()
	if (GetTask(STORM_TASKID_LETTER) ~= 2) then
		Describe(STORM_WLMCR.."<#> Kiếp giang hồ lấy sông núi là nhà! Ngẩng mặt nhìn trăng, cuối đầu mhìn nước! Chợt nghĩ đến câu thơ: Ví thử đường đời bằng phẳng mãi, anh hùng hào kiệt có hơn ai!", 1, "Bắt đầu hoạt động Phong ba tháng 9/storm_main")
		Msg2Player("Bạn nhận được bản thảo thần bí của Thẩm Thiệu Viễn")
		AddItem(6, 1, 898, 1, 0 ,0)
		SetTask(STORM_TASKID_LETTER, 2)
	else
		local tb_option = {}
		tb_option[getn(tb_option)+1] = "Ta muốn lãnh phần thưởng hôm nay/#storm_award(1)"
		if (GetTask(STORM_TASKID_DAY_LASTAWARD) == 0) then
			tb_option[getn(tb_option)+1] = "Ta muốn lãnh phần thưởng hôm qua/#storm_award(4)"
		end
		tb_option[getn(tb_option)+1] = "Ta muốn lãnh phần thưởng tuần trước/#storm_award(2)"
		tb_option[getn(tb_option)+1] = "Ta muốn lãnh phần thưởng tháng trước/#storm_award(3)"
		tb_option[getn(tb_option)+1] = "Tìm hiểu điểm tích lũy của ta/#storm_query(0)"
		tb_option[getn(tb_option)+1] = "Tìm hiểu hoạt động Phong Ba/storm_help"
		tb_option[getn(tb_option)+1] = "Không cần!/OnCancel"
		Describe(STORM_WLMCR.."<#> Xin xem thông tin chi tiết hoạt động trên trang chủ ", getn(tb_option), tb_option)
	end
	storm_anotherday()
end

--领取奖励（查看奖励）
function storm_award(awardtype)
	local awardvalue, tb_award = storm_checkaward(awardtype)
	if (awardvalue == nil) then
		return
	end
	
	local str = ""
	if (awardvalue >= 0) then
		str = "Bạn "..TB_STORM_AWARD[awardtype][1].."tích lũy Phong Ba là:"..storm_point2str(awardvalue)
	elseif (awardvalue == -12) then
		str = TB_STORM_AWARD[awardtype][1].."không có trong bảng xếp hạng"
	elseif (awardvalue == -11) then
		str = "Bạn "..TB_STORM_AWARD[awardtype][1].."không có trong bảng xếp hạng"
	elseif (awardvalue >= -3) then
		str = "Bạn "..TB_STORM_AWARD[awardtype][1].."trong hoạt động Phong ba tháng 9"..storm_point2str(TB_STORM_LADDERNAME[-awardvalue])
	else
		str = "Bạn "..TB_STORM_AWARD[awardtype][1].."trong hoạt động Phong ba tháng 9 xếp thứ "..storm_point2str(-awardvalue).."danh "
	end
	
	local awardcount = getn(tb_award)
	if (awardcount > 0) then
		local tb_option = {}
		if (awardcount == 1) then
			str = str..", Ngươi có thể nhận phần thưởng: <enter>"
			str = str.."<color=green>"..TB_STORM_AWARD[awardtype][5][tb_award[1]][2].."<color><enter>"
			str = str.."<enter>, nhận bây giờ chứ?"
			Say("Võ lâm truyền nhân:"..str, 2, "Ta muốn nhận phần thưởng/#storm_getaward("..awardtype..","..tb_award[1]..",0)", "Để ta suy nghĩ lại/OnCancel")
		else
			str = str..", ngươi có thể lựa chọn 1 trong những phần thưởng sau đây: <enter>"
			for i = 1, getn(tb_award) do
				if (i >= 2) then
					str = str.."hoặc   "
				end
				local awardname = TB_STORM_AWARD[awardtype][5][tb_award[tb_award[i]]][2]
				str = str.."<color=green>"..awardname.."<color><enter>"
				tb_option[getn(tb_option)+1] = "lãnh"..awardname.."/#storm_getaward("..awardtype..","..tb_award[i]..",0)"
			end
			str = str.."<enter> Quyết định xong chưa?"
			tb_option[getn(tb_option)+1] = "Không cần!/OnCancel"
			Say("Võ lâm truyền nhân:"..str, getn(tb_option), tb_option)
		end
	else
		Say("Võ lâm truyền nhân:"..str..", ngươi không thể nhận quà thưởng", 0)
		return
	end
end

--领取指定奖品
function storm_getaward(awardtype, awardid, sure)
	local awardvalue = storm_checkaward(awardtype, awardid)
	if (not storm_checkaward(awardtype, awardid)) then
		return
	end

	if (sure == 1) then
		Say("Trước khi lãnh thưởng cần sắp xếp lại  hành trang!", 2, "Ta đã sẵn sàng!/#storm_getaward("..awardtype..","..awardid..",2)", "Ta còn phải sắp xếp lại hành trang/OnCancel")
	elseif (sure == 2) then
		if (CalcFreeItemCellCount() < storm_countallaward(TB_STORM_AWARD[awardtype][5][awardid][3])) then
			Say("Hành trang của ngươi không còn chỗ trống, sắp xếp gọn lại đi!", 0)
		else
			if (awardtype == 1 or awardtype == 4) then
				local mapid = tostring(SubWorldIdx2ID(SubWorld))
				local plcount = GetGlbValue(46) + 1
				SetGlbValue(46, plcount)
				Ladder_NewLadder(10195, mapid, plcount, 1)
			end
			local str = "Nhận được"..TB_STORM_AWARD[awardtype][1].."Phần thưởng tích lũy Phong Ba "..TB_STORM_AWARD[awardtype][5][awardid][2]
			WriteLog("[STORM_AWARD]\t"..date("%y-%m-%d,%H:%M").."\t"..GetAccount().."\t"..GetName().."\t"..awardvalue.."\t"..str)
			Msg2Player(str)
			SetTask(TB_STORM_AWARD[awardtype][3], 1)
			storm_giveallaward(TB_STORM_AWARD[awardtype][5][awardid][3])
			if (awardvalue >= 0) then
				str = awardvalue.."điểm tích lũy Phong Ba"
			else
				str = "Xếp hạng thứ "..(-awardvalue).."danh "
			end
			if (awardtype == 2 or awardtype == 3 or awardid <= 2) then	--大奖发布公告
				AddGlobalNews(GetName().."Tại"..TB_STORM_AWARD[awardtype][1].."trong hoạt động Phong Ba nhận được"..str..", nhận được phần thưởng"..TB_STORM_AWARD[awardtype][5][awardid][2].." ")
			end
		end
	else
		Say("Ngươi xác định nhận <color=red>"..TB_STORM_AWARD[awardtype][5][awardid][2].."<color> phải không? Sau khi nhận xong không được nhận "..TB_STORM_AWARD[awardtype][1].."phần thưởng khác nữa!", 2, "Ta biết rồi! Ta chỉ nhận vật phẩm này thôi/#storm_getaward("..awardtype..","..awardid..",1)", "Không cần!/OnCancel")
	end
end

--查询个人风暴积分情况
function storm_query(querytype)
	storm_anotherday()
	
	local str = ""
	local tb_sheet = {}
	local var_width, var_align
	if (querytype == 1) then
		if (GetTask(STORM_TASKID_DAY) <= STORM_END_DAY) then
			str = "Tích lũy Phong Ba hôm nay của bạn như sau: <enter>%sTổng điểm tích lũy hôm nay:"..storm_point2str(GetTask(STORM_TASKID_DAY_POINT))
			var_width = {12,8,8,10}
			var_align = 2
			tb_sheet[getn(tb_sheet)+1] = {"Tên hoạt động", "Số lần", "Trạng thái ", "Điểm tích lũy cao nhất"}
			for i = 1, STORM_GAMEID_MAX do
				if (TB_STORM_TASKID[i] ~= nil) then
					local trycount = GetTask(TB_STORM_TASKID[i][STORM_TASKIDX_TRYCOUNT])
					local state = ""
					if storm_valid_game(i) then
						state = "<color=red>Đang tiến hành<color>"
					elseif (trycount <= 0) then
						state = "<color=blue>Chưa tiến hành<color>"
					elseif (trycount < TB_STORM_TRYTIMES[i]) then
						state = "<color=green>Đã tiến hành<color>"
					else
						state = "<color=8947848>Đã kết thúc<color>"
					end
					tb_sheet[getn(tb_sheet)+1] = {
						storm_gamename(i),
						storm_point2str(trycount).."/"..TB_STORM_TRYTIMES[i],
						state,
						storm_point2str(GetTask(TB_STORM_TASKID[i][STORM_TASKIDX_POINTMAX]))
					}
				end
			end
		else
			str = "hoạt động <color=red>Phong ba tháng 9<color> đã kết thúc!"
		end
	elseif (querytype == 2) then
		str = "Điểm tích lũy Phong Ba gần đây của bạn là: <enter>%s"
		var_width = {8,10,6,8,10}
		var_align = 2
		tb_sheet[getn(tb_sheet)+1] = {
			"Điểm tích lũy hôm nay", storm_point2str(GetTask(STORM_TASKID_DAY_POINT)), "",
			"Điểm tích lũy hôm qua", storm_point2str(GetTask(STORM_TASKID_DAY_LASTPOINT))
		}
		tb_sheet[getn(tb_sheet)+1] = {
			"Điểm tích lũy tuần này", storm_point2str(GetTask(STORM_TASKID_WEEK_POINT)), "",
			"Điểm tích lũy tuần trước", storm_point2str(GetTask(STORM_TASKID_WEEK_LASTPOINT))
		}
		tb_sheet[getn(tb_sheet)+1] = {
			"Điểm tích lũy tháng này", storm_point2str(GetTask(STORM_TASKID_MONTH_POINT)), "",
			"Điểm tích lũy tháng trước", storm_point2str(GetTask(STORM_TASKID_MONTH_LASTPOINT))
		}
		tb_sheet[getn(tb_sheet)+1] = {
			"Xếp hạng tuần trước", "<color=yellow>"..TB_STORM_LADDERNAME[storm_getrank(2)].."<color>", "",
			"Xếp hạng tháng trước", "<color=yellow>"..TB_STORM_LADDERNAME[storm_getrank(3)].."<color>"
		}
	else
		Say("Ngươi muốn tìm hiểu vấn đề gì?", 3, "Điểm tích lũy Phong Ba của ta hôm nay/#storm_query(1)", "Điểm tích lũy Phong Ba gần đây của ta/#storm_query(2)", "Không có chuyện gì đâu!/OnCancel")
		return
	end
	str = format(str, maketable(tb_sheet, var_width, var_align))
	Say(str, 2, "Tiếp tục tìm hiểu/#storm_query(0)", "Không có gì, cám ơn!/OnCancel")
end

--活动说明——总
function storm_help()
	local tb_option = {}
	for i = 1, STORM_GAMEID_MAX do
		if (TB_STORM_TASKID[i] ~= nil) then
			tb_option[getn(tb_option)+1] = "Liên quan hoạt động Phong Ba-"..TB_STORM_DESCRIBE[i].."giúp đỡ/#storm_help_game("..i..")"
		end
	end
	tb_option[getn(tb_option)+1] = "Liên quan phần thưởng hoạt động Phong Ba/#storm_help_award(0)"
	tb_option[getn(tb_option)+1] = "Ta biết rồi!/OnCancel"
	Say("  Hoạt động Phong Ba được mở vào ngày 8/9/-2/10, bao gồm chiến trường Tống Kim, chuỗi nhiệm vụ Dã Tẩu, nhiệm vụ sát thủ thử luyện. Mỗi ngày sẽ dựa theo thành tích ở từng hệ thống để có điểm <color=yellow>tích lũy Phong Ba<color> (Điều kiện tham gia: Người chơi cấp 50 trở lên) . Điểm tích lũy mỗi ngày sau <color=red>24:00 sẽ bị xóa<color>, xin trước 24:00 đến lãnh thưởng.<enter>. Mỗi ngày <color=red>23:30<color> bắt đầu chiến trường Tống Kim, thành tích đó không được tính vào tích lũy Phong Ba.", getn(tb_option), tb_option)
end

--活动说明——挑战
function storm_help_game(gameid)
	local str = TB_STORM_HELP[gameid]
	if (gameid == 1) then	--宋金需要补充说明分数上限
		str = format(str, "Chiến trường Tống Kim cao cấp, mỗi người mỗi ngày chỉ nhận được điểm tích lũy Phong Ba tối đa là <color=yellow>100<color> điểm. Chiến trường Tống Kim sơ, trung cấp phân biệt tối đa nhận được <color=yellow>80<color>, <color=yellow>90<color> điểm.")
	end
	Say(str, 2, "Muốn tìm hiểu những thứ khác/storm_help", "Ta đã biết rồi!/OnCancel")
end

--活动说明——奖励
function storm_help_award(awardtype,start)
	if (awardtype == 0) then
		Say("  Mỗi ngày người chơi có thể đến chỗ Võ lâm truyền nhân, căn cứ <color=red>tích lũy Phong Ba<color> sẽ nhận được phần thưởng tương ứng. Đồng thời, mỗi tuần, mỗi tháng đều có bảng xếp hạng tích lũy Phong Ba tương ứng, người chơi được <color=red>xếphạng Top 10<color> có thể tuần thứ hai trong tháng đến Võ Lâm truyền nhân nhận phần thưởng", 4,
			"Xem phần thưởng ngày/#storm_help_award(1)",
			"Xem phần thưởng tuần/#storm_help_award(2)",
			"Xem phần thưởng tháng/#storm_help_award(3)",
			"Ta đã biết rồi!/OnCancel")
		return
	end
	
	local tb_awardstr = {"nhật ", "Tuần", "nguyệt "}
	local str = "Tích lũy Phong Ba"..tb_awardstr[awardtype].."Phần thưởng như sau:"
	if (not start) then
		start = 1
	end
	local lastvalue = nil
	local count = 0
	local PERPAGE = 4
	for i = start, getn(TB_STORM_AWARD[awardtype][5]) do
		if (count > PERPAGE) then	--PERPAGE项一页
			break
		end
		count = count + 1
		
		local awardvalue = TB_STORM_AWARD[awardtype][5][i][1]
		if (lastvalue ~= awardvalue) then
			if (awardvalue >= 0) then
				str = str.."<enter>".."Tích lũy"..storm_point2str(awardvalue,3).."phút"
			else
				if (lastvalue) then
					str = str.."<enter>"..tb_awardstr[awardtype].."Xếp hạng thứ "..storm_point2str(1-lastvalue).."đến"..storm_point2str(-awardvalue).."mấy"
				else
					str = str.."<enter>"..tb_awardstr[awardtype].."Xếp hạng thứ "..storm_point2str(-awardvalue).."mấy"
				end
			end
			lastvalue = awardvalue
		else
			str = str.."hoặc   "
		end
		str = str.."<color=yellow>"..TB_STORM_AWARD[awardtype][5][i][2].."<color>"
	end
	local tb_option = {}
	if (start > 1) then
		tb_option[getn(tb_option)+1] = "Trang trước/#storm_help_award("..awardtype..","..(start-PERPAGE)..")"
	end
	if (start + count < getn(TB_STORM_AWARD[awardtype][5])) then
		tb_option[getn(tb_option)+1] = "Trang kế /#storm_help_award("..awardtype..","..(start+PERPAGE)..")"
	end
	tb_option[getn(tb_option)+1] = "Muốn tìm hiểu những thứ khác/storm_help"
	tb_option[getn(tb_option)+1] = "Ta đã biết rồi!/OnCancel"
	Say(str, getn(tb_option), tb_option)
end

--得到该玩家在指定排行中的名次
function storm_getrank(laddertype)
	local ladderid = nil
	if (laddertype == 1) then	--日排行，暂无
		return 12
	elseif (laddertype == 2) then	--周排行
		local weekid = GetTask(STORM_TASKID_WEEK) - STORM_LADDER_WEEK
		if(weekid >= 1 and weekid <= 4) then 	--只有2、3、4、5周有上周
			ladderid = STORM_LADDERID_WEEK1 + weekid - 1
		end
	elseif (laddertype == 3) then	--月排行
		if (GetTask(STORM_TASKID_MONTH) == 10) then	--只有10月有上周
			ladderid = STORM_LADDERID_MONTH
		end
	else
		return 12
	end
	
	if (ladderid == nil) then
		return 12
	end
	
	local playername = GetName()
	for i = 1, 10 do
		if (playername == Ladder_GetLadderInfo(ladderid, i)) then
			return i
		end
	end
	return 11
end

--可升级的加经验
function storm_addownexp( awardexp )
	tl_addPlayerExp(awardexp)
end

--给与全部奖励
function storm_giveallaward(tb_awards)
	for i = 1, getn(tb_awards) do
		storm_giveoneaward(tb_awards[i])
	end
end

--给与一个奖励
function storm_giveoneaward(tb_award)
	local awardtype = tb_award[1]
	local awardcount = tb_award[3]
	if (awardtype == 1) then	--普通物品
		while (awardcount > 0) do
			WriteLog("[STORM_GIVE]\t"..date("%y-%m-%d,%H:%M").."\t"..GetAccount().."\t"..GetName().."\tAddItem("..join(tb_award[2])..")")
			AddItem(storm_splittb(tb_award[2]))
			awardcount = awardcount - 1
		end
	elseif (awardtype == 2) then	--黄金物品
		while (awardcount > 0) do
			WriteLog("[STORM_GIVE]\t"..date("%y-%m-%d,%H:%M").."\t"..GetAccount().."\t"..GetName().."\tAddGoldItem("..join(tb_award[2])..")")
			AddGoldItem(storm_splittb(tb_award[2]))
			awardcount = awardcount - 1
		end
	elseif (awardtype == 3) then	--非物品
		if (tb_award[2] == 1) then	--经验
			WriteLog("[STORM_GIVE]\t"..date("%y-%m-%d,%H:%M").."\t"..GetAccount().."\t"..GetName().."\tAddOwnExp("..awardcount..")")
			storm_addownexp(awardcount)
		else	--留作扩展
			WriteLog("storm_giveoneaward : error tb_award[2]")
		end
	elseif (awardtype == 4) then	--随机物品
		while (awardcount > 0) do
			local giveindex = random(getn(tb_award[2]))
			storm_giveoneaward(tb_award[2][giveindex])
			awardcount = awardcount - 1
		end
	else
		WriteLog("[STORM_GIVE]\t"..date("%y-%m-%d,%H:%M").."\t"..GetAccount().."\t"..GetName().."\tstorm_giveoneaward : error awardtype")
	end
end

--估算全部奖励物品数量
function storm_countallaward(tb_awards)
	local count = 0
	for i = 1, getn(tb_awards) do
		if (tb_awards[i][1] == 1) then	--普通物品
			count = count + tb_awards[i][3]
		elseif (tb_awards[i][1] == 2) then	--黄金物品
			count = count + tb_awards[i][3]*2
		elseif (tb_awards[i][1] == 4) then	--随机物品
			count = count + tb_awards[i][3]*2
		end
	end
	return count
end

--将数组拆开
function storm_splittb(tb, n)
	if (n == nil) then
		n = 1
	end
	if (n == getn(tb)) then
		return tb[n]
	end
	return tb[n], storm_splittb(tb,n+1)
end
