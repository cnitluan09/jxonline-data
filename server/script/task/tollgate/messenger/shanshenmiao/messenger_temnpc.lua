-------------------------------------------------------------------------
-- FileName		:	messenger_temnpc.lua
-- Author		:	xiaoyang
-- CreateTime	:	2005-04-18 14:29:14
-- Desc			:   山神庙关卡的出口处对话npc，纳兰青城
-------------------------------------------------------------------------
Include("\\script\\task\\newtask\\newtask_head.lua") --调用 nt_getTask 同步变量到客户端的类
Include("\\script\\task\\tollgate\\killbosshead.lua") --包含了图象调用
Include("\\script\\task\\tollgate\\messenger\\posthouse.lua") --包含玩家任务数据表格的类
Include("\\script\\task\\tollgate\\messenger\\messenger_losetask.lua")  --取消任务
Include("\\script\\task\\tollgate\\messenger\\messenger_timeer.lua")    --调用计时器
-- [stripped post-SHXT] Include ("\\script\\task\\partner\\master\\partner_master_main.lua");   --增加同伴剧情任务完成的控制判断
Include("\\script\\activitysys\\g_activity.lua")			--活动编辑器
Include("\\script\\activitysys\\playerfunlib.lua")		--活动编辑器

function main()
	local Uworld1206 = nt_getTask(1206)
	local name = GetName()

	if ( messenger_middletime() == 10 ) then
		Msg2Player("Xin lỗi! "..name.."! Bạn đã hết thời gian thực hiện nhiệm vụ Tín sứ! Nhiệm vụ thất bại!.")
		losemessengertask()
	else
		if ( Uworld1206 == 0 ) then
			Describe(DescLink_NaLanQingCheng..":"..name..", có phải đã qua khảo nghiệm Miếu Sơn Thần không, muốn rời khỏi àh?",3,"Đúng! Ta muốn rời khỏi/messenger_comeback","Ta chưa hoàn thành khảo nghiệm, nhưng không muốn tiếp tục làm nữa/messenger_icantdo","Không phải! Ta còn muốn thử tiếp/no")	
		elseif ( Uworld1206 == 1 ) then
			Describe(DescLink_NaLanQingCheng..": Tín Sứ Lệnh - Mộc"..name..", có phải đã qua khảo nghiệm Miếu Sơn Thần không, muốn rời khỏi àh?",3,"Đúng! Ta muốn rời khỏi/messenger_comeback","Ta chưa hoàn thành khảo nghiệm, nhưng không muốn tiếp tục làm nữa/messenger_icantdo","Không phải! Ta còn muốn thử tiếp/no")
		elseif ( Uworld1206 == 2 ) then
			Describe(DescLink_NaLanQingCheng..": Tín sứ lệnh - Đồng"..name.."Có phải ngươi đã trải qua khảo nghiệm Miếu Sơn Thần không, muốn rời khỏi àh?",3,"Đúng! Ta muốn rời khỏi/messenger_comeback","Ta chưa hoàn thành khảo nghiệm, nhưng không muốn tiếp tục làm nữa/messenger_icantdo","Không phải! Ta còn muốn thử tiếp/no")
		elseif ( Uworld1206 == 3 ) then
			Describe(DescLink_NaLanQingCheng..": Tín sứ lệnh - Bạc"..name.."vất vả cho ngươi quá! Có phải đã trải qua khảo nghiệm Miếu Sơn Thần không, muốn rời khỏi àh?",3,"Đúng! Ta muốn rời khỏi/messenger_comeback","Ta chưa hoàn thành khảo nghiệm, nhưng không muốn tiếp tục làm nữa/messenger_icantdo","Không phải! Ta còn muốn thử tiếp/no")
		elseif ( Uworld1206 == 4 ) then
			Describe(DescLink_NaLanQingCheng..": Tín sứ lệnh - Vàng"..name.."Ngươi từ xa tới vất vả nhỉ, có phải đã trải qua khảo nghiệm Miếu Sơn Thần không, muốn rời khỏi àh?",3,"Đúng! Ta muốn rời khỏi/messenger_comeback","Ta chưa hoàn thành khảo nghiệm, nhưng không muốn tiếp tục làm nữa/messenger_icantdo","Không phải! Ta còn muốn thử tiếp/no")
		elseif ( Uworld1206 == 5 ) then
			Describe(DescLink_NaLanQingCheng..": Ngự Tứ lệnh bài - Vàng"..name.."Trước giờ ta chưa thấy qua Ngự Tứ Kim Bài bao giờ, hôm nay xem như được mở tầm nhìn! Ngươi đúng là lợi hại. Có phải ngươi đã trải qua khảo nghiệm Miếu Sơn Thần không, muốn rời khỏi àh?",3,"Đúng! Ta muốn rời khỏi/messenger_comeback","Ta chưa hoàn thành khảo nghiệm, nhưng không muốn tiếp tục làm nữa/messenger_icantdo","Không phải! Ta còn muốn thử tiếp/no")
		end
	end
end

function messenger_comeback()
	if ( nt_getTask(1207) >= 2 ) then
		nt_setTask(1202,30)  --山神庙任务的任务变量设置为任务完成状态
		nt_setTask(1213,0)  --双倍经验时间
		nt_setTask(1214,0)  --定点打怪开关
		nt_setTask(1215,0)  --boss刷怪开关
		DisabledUseTownP(0)
		SetFightState(0)		-- 打完仗后改为非战斗状态
		nt_setTask(1211,0)
		SetPunish(1)
		SetCreateTeam(1);
		SetPKFlag(0)
		ForbidChangePK(0);
		taskProcess_002_07:doTaskEntity()
		SetDeathScript("");
		
		local n_level = GetLevel();
		G_ACTIVITY:OnMessage("FinishMail", 2, n_level);
		
		SetPos(1337,3154);
	else
		Describe(DescLink_NaLanQingCheng..": Xin lỗi!   bạn chưa hoàn thành cửa ải phía trước, tại bản đồ Miếu Sơn Thần bạn phải hạ ít nhất <color=red>hai tên Đao Yêu<color> mới tính qua ải.",1,"Kết thúc đối thoại/no")
	end
end

function messenger_icantdo()
	Describe(DescLink_NaLanQingCheng..": Có phải bạn muốn rời khỏi, nếu chưa hoàn thành nhiệm vụ mà rời khỏi, bạn cũng có thể đến Dịch Quan giao trả nhiệm vụ và nhận phần thưởng nhưng phần thưởng sẽ giảm xuống rất nhiều.",2,"Đúng! Ta muốn rời khỏi/s_fallmessengertask","Để ta nghĩ lại xem sao/no")

end

function s_fallmessengertask()
		nt_setTask(1202,25)  --山神庙任务的任务变量设置为简单完成状态
		nt_setTask(1213,0)  --双倍经验时间
		nt_setTask(1214,0)  --定点打怪开关
		nt_setTask(1215,0)  --boss刷怪开关
		DisabledUseTownP(0)
		SetFightState(0)		-- 打完仗后改为非战斗状态
		nt_setTask(1211,0)
		SetPunish(1)
		SetCreateTeam(1);
		SetPKFlag(0)
		ForbidChangePK(0);
		SetDeathScript("");
		SetPos(1337,3154);
end

function no()
end