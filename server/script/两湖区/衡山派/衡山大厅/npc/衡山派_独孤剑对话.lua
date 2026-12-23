--两湖区 衡山派 独孤剑对话 世界任务：武林向背
-- By: Dan_Deng(2004-02-03)

Include("\\script\\global\\repute_head.lua")
Include("\\script\\global\\chuangong.lua")
Include("\\script\\task\\lv120skill\\head.lua")		-- 120级技能任务

Include("\\script\\activitysys\\npcdailog.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\dailogsys\\g_dialog.lua")

function main()

	local nNpcIndex = GetLastDiagNpc();
	local szNpcName = GetNpcName(nNpcIndex);
	if NpcName2Replace then szNpcName = NpcName2Replace(szNpcName) end
	local tbDailog = DailogClass:new(szNpcName);
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog, nNpcIndex);
	tbDailog.szTitleMsg = "<npc>Lâu ngày không gặp! Tìm ta có việc gì?"
	tbDailog:AddOptEntry("Ta đến bái phỏng Minh chủ.", old_main)
	tbDailog:AddOptEntry("Minh Chủ người có biết Nguyệt Ca Đảo này có tồn tại thật hay không?", yuegedao_help)
	tbDailog:Show()
	
--	if (GetTask(TV_LAST_APPLY_TIME) > 0) then
--		Describe(strimg..GetName().."好久不见了，近日找我有什么事？",3,"我是特来拜访一下盟主你。/old_main", "我想打听关于传功的事情。/chuangong_info", "我想取消上次的传功申请!/cg_undo")
--	else
--		Describe(strimg..GetName().."好久不见了，近日找我有什么事？",2,"我是特来拜访一下盟主你。/old_main", "我想打听关于传功的事情。/chuangong_info" )
--		Describe(strimg..GetName().."好久不见了，近日找我有什么事？",1,"我是特来拜访一下盟主你。/old_main");
--	end
end

function old_main()
	Uworld39 = GetTask(39)
	Uworld40 = GetTask(40)
	Udate = tonumber(date("%Y%m%d"))						-- 需要转换成数值才能直接进行比较
	if (Uworld39 == 10) then									-- 任务进行中
		if (Uworld40 == 1023) then									-- bin(1111111111)，任务完成
			U39_prise()
		else
			Talk(1,"U39_progress", 11332)
		end
	elseif (Uworld39 == 0) or ((Udate > Uworld39) and (Uworld39 > 20040101)) then			-- 任务启动条件：大于20级，声望等级大于2级，任务未做过或已完成超过1日
		if (GetLevel() >= 20) and (GetReputeLevel(GetRepute()) >= 2) then
			Say(11333 ,2,"Không thành vấn đề, ta có thể làm được. /U39_yes","Ta hiện rất bận, để khi khác nói tiếp. /no")
		else
			Talk(3,"", 11334, 11335, 11336)
		end
	elseif (Uworld39 >= Udate) then								-- 任务已完成，未到重复时间
		Talk(2,"", 11337, 11338)
	else																	-- 其它(???)
		Talk(1,"", 11339)
		SetTask(39,0)
		SetTask(40,0)
	end
end;

function U39_yes()
	Talk(1,"", 11340)
	SetTask(39,10)
	SetTask(40,0)
	Earn(10000)
	Msg2Player("Tiếp nhận nhiệm vụ Thái độ Võ Lâm: Thay Độc Cô Kiếm đi thăm dò thái độ các môn phái có đồng lòng liên kết diệt nước Kim hay không. ")
	AddNote("Tiếp nhận nhiệm vụ Thái độ Võ Lâm: Thay Độc Cô Kiếm đi thăm dò thái độ các môn phái có đồng lòng liên kết diệt nước Kim hay không. ")
end

function U39_prise()
	Talk(2,"", 11341, 11342)
	SetTask(39,date("%Y%m%d"))					-- 变量改为当前日期
	SetTask(40,0)									-- 子变量复位
	i = 10+random(1,10)							-- 声望随机奖励11---20点
	AddRepute(i)
	Msg2Player("Hoàn thành nhiệm vụ Thái độ Võ Lâm của Độc Cô Kiếm, danh vọng của bạn tăng "..i.."điểm.")
	AddNote("Quay lại Hoành sơn Đại Đình, hoàn thành nhiệm vụ Thái độ Võ Lâm của Độc Cô Kiếm. ")
end

function U39_progress()
	Uworld40 = GetTask(40)
	faction_list = {"Nga My phái","Đường Môn","Thiên Vương Bang","Thiên Nhẫn Giáo","Võ Đang phái","Thúy Yên môn","Thiếu Lâm phái","Cái Bang","Côn Lôn phái","Ngũ Độc Giáo"}
	str = ""
	for i = 1,10 do									-- 检查已置位的门派，列表顺序如上面数组顺序
		if (GetBit(Uworld40,i) == 1) then
			if (str == "") then
				str = faction_list[i]
			else
--				str = str + "ĂÂ" + faction_list[i]
--				str = format("%sĂÂ%d", str, faction_list[i])
				str = str..", "..faction_list[i]
			end
		end
	end
	if (str == "") then								-- 根据检查结果相应对话
		Talk(1,"", 11343)
	else
		Talk(1,"","Ngươi hiện giờ đã đi điều tra được các môn phái: "..str..", hy vọng có thể nhanh một chút. ")
	end
end

function no()
end

function biguan_talk()
	if (GetLevel() < 120) then
		describe_talk({npc_string(1, "Ngươi vẫn chưa đạt cấp 120, công lực hãy còn non kém, tốt nhất đừng nhúng tay vào việc này.")})
	elseif (GetLastFactionNumber() == -1) then
		describe_talk({npc_string(1, "Ngươi vô môn vô phái, ta và ngươi cũng chẳng liên can gì với nhau.")})
	else
		local szTemp = "Huynh đệ"
		if (GetSex() == 1) then
			szTemp = "Nữ hiệp"
		end
		local tDialog =
		{
			npc_string(1, "Vị"..szTemp.." này, hồi nãy ta đã tuyên bố công việc của liên minh đã có đệ tử đi làm rồi, ngươi còn đến tìm ta có gì để làm?"),
			speak_string(1, "Chẳng dám giấu minh chủ, ta vì chuyện bế quan của ông mà đến đây. Trong mắt các nhân sỹ võ lâm, thời gian này cũng tạm gọi là thái bình, không có chính sự binh biến gì. Nhưng quyết định của ông xem ra hơi khác thường, không chừng sẽ gây ít nhiều lời đồn thồi, giang hồ lại thêm một phen bất an."),
			npc_string(1, "Giang hồ trước nay luôn rất nhạy cảm, chắc ngươi cũng hiểu. Và ta cũng vì dạo này các danh sỹ thoái ẩn của thập đại môn phái đã tái xuất giang hồ, vì an định của võ lâm mà ta quyết định như vậy."),
			speak_string(1, "Nếu là vì chuyện yên định võ lâm, lẽ nào minh chủ lại không ra mặt lên tiếng việc này?"),
			npc_string(1, "Lên tiếng? Hiện giờ cũng chưa phải lúc, huống gì đến ta cũng không muốn tìm hiểu sự tình bên trong, nói gì đến việc lên tiếng, tất cả đều chưa rõ ràng, vì thế ta cần có thời gian để tìm hiểu. Các hạ hãy quay về trước đi, ta có việc cần phải giải quyết."),
			speak_string(1, "Thôi được rồi, nếu đã như thế ta cũng không làm mất thời gian của bang chủ nữa. à, còn lời cuối cùng ta muốn nói là, các nhân sỹ võ lâm vì chuyện này mà băn khoăn, riêng ta cũng vì chuyện này mà bôn ba khắp nơi, nên cũng hi vọng minh chủ sớm công bố chân tướng của vụ việc. Ta xin cáo từ."),
			self_string(1, "Xem ra chỉ có rời khỏi Hoành Sơn Phái, tự tay đi điều tra vụ việc này thôi. Việc liên quan đến độc cô đại hiệp, nhất định phải từ <color=white>Cửa chính đại sảnh<color> xuất hành mà thôi."),
		}
		describe_talk(tDialog)
		SetTask(LV120_SKILL_STATE, 2)
		SyncTaskValue(LV120_SKILL_STATE)
	end
end

function yuegedao_help()
	Talk(2, "yuegedao_fix", "Độc Cô Kiếm: thuở thiếu niên khi ta hành tẩu giang hồ có nghe nói đến. Ngươi hỏi có việc gì không?",
													"Người chơi: như ngày hôm nay Nguyệt Ca Lệnh lại tái xuất giang hồ, sau khi đệ tử nhận được mà không biết phải xử trí thế nào cho phải lẽ?")
end

function yuegedao_fix()
	local TSK_LV150_SKILL = 2885
	local FINAL_150SKILL_TASKSTATE = 14
	local tbname_150skill_list = {
		[0] = {1055, 1056, 1057},
		[1] = {1058, 1059, 1060},
		[2] = {1069, 1070, 1071, 1110},
		[3] = {1066, 1067},
		[4] = {1061, 1062, 1114},
		[5] = {1063, 1065},
		[6] = {1073, 1074},
		[7] = {1075, 1076},
		[8] = {1078, 1079},
		[9] = {1080, 1081},
	}
	local tbFactStepList = {
		[5] = 6,
		[2] = 7,
		[4] = 7,
		[3] = 5,
		[6] = 9,
		[7] = 9,
		[0] = 6,
		[8] = 5,
		[1] = 4,
		[9] = 5,
	}
	local nLevel = GetLevel()
	if nLevel < 150 then
		Talk(1, "", "Ngươi vẫn chưa đủ cấp 150, không có tư cách nhận Nguyệt Ca Lệnh!")
		return
	end
	local nFact = GetLastFactionNumber()
	if nFact == -1 then	
		Talk(1, "", "Ngươi vẫn chưa gia nhập môn phái nào cả, không có tư cách nhận Nguyệt Ca Lệnh!")
		return 1
	end
	local tbSkill = tbname_150skill_list[nFact]
	local nGetAllSkill = 1
	for i = 1, getn(tbSkill) do
		local nSkillId = tbSkill[i]
		if HaveMagic(nSkillId) == -1 then
			nGetAllSkill = 0
			break
		end
	end
	local nYueGedaoStep = mod(floor(GetTask(TSK_LV150_SKILL)/100), 100)
	if nGetAllSkill == 1 or nYueGedaoStep >= FINAL_150SKILL_TASKSTATE then
		Talk(1, "", "Xem ra ngươi đã lãnh hội được rất nhiều điều tốt trên Nguyệt Ca Đảo, ngươi không cần phải có cái lệnh bài này nữa đâu, viễn lộ giang hồ, ngươi cứ đi đi.")
		return
	end
	local nTaskStep = mod(GetTask(TSK_LV150_SKILL), 100)
	if nTaskStep < tbFactStepList[nFact] then
		Talk(1, "", "Trước tiên ngươi cứ làm cho tốt việc mà sư môn của ngươi giao cho rồi hãy nói.")
		return
	end
	if CalcItemCount(-1, 6, 1, 2908, -1) > 0 then
		Talk(1, "", "Rõ ràng là ngươi có một Nguyệt Ca Lệnh rồi.")
		return
	end
	if CalcFreeItemCellCount() < 1 then
		Talk(1, "", "Hành trang ít cần phải có 1 ô trống")
		return
	end
	Talk(1, "", "Ta vẫn còn một Nguyệt Ca Lệnh, người cứ cầm lấy đi, sẽ có ích lắm đấy.")
	local tbAward = {
		{szName = "Nguyệt Ca Lệnh", tbProp = {6,1,2908,1,0,0,}, nBindState = -2,},
	}
	tbAwardTemplet:GiveAwardByList(tbAward, "Đến Độc Cô Kiếm - Hoành Sơn Phái nhận Nguyệt Ca Lệnh")	
end
