-------------------------------------------------------------------------
-- FileName		:	messenger_turenpc.lua
-- Author		:	xiaoyang
-- CreateTime	:	2005-04-20 10:46:14
-- Desc			:   千宝库关卡的出口处对话npc，萧镇
-------------------------------------------------------------------------
Include("\\script\\task\\newtask\\newtask_head.lua") --调用 nt_getTask 同步变量到客户端的赖
Include("\\script\\task\\tollgate\\killbosshead.lua") --包含了图象调用
Include("\\script\\task\\tollgate\\messenger\\posthouse.lua") --包含玩家任务数据表格的赖
Include("\\script\\task\\tollgate\\messenger\\messenger_losetask.lua")  --取消任务
Include("\\script\\task\\tollgate\\messenger\\messenger_timeer.lua")    --调用计时器
-- [stripped post-SHXT] Include ("\\script\\task\\partner\\master\\partner_master_main.lua");   --增加同伴剧情任务完成的控制判断
Include("\\script\\activitysys\\g_activity.lua")			--活动钡辑器
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\playerfunlib.lua")		--活动钡辑器

Include("\\script\\task\\tollgate\\messenger\\qianbaoku\\messenger_baoxiangtask.lua")--开宝箱工具函数

function main()
	local nNpcIndex = GetLastDiagNpc();
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end

	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = "<#><npc>Vị này anh hùng, tìm ta có chuyện gì không?"
	
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog, nNpcIndex)

	tbDailog:AddOptEntry("Ta muốn đi ra ngoài",messenger_main);
	
	--弹出对话框
	tbDailog:Show()
end

function messenger_main()
--	local Uworld1206 = nt_getTask(1206)
	local name = GetName()

	if ( messenger_middletime() == 10 ) then
		Msg2Player("Thật xin lỗi ! "..name.."! thời gian nhiệm vụ tín sứ đã hết, nhiệm vụ thất bại !.")
		losemessengertask()
	else
		Describe(DescLink_XiaoZhen..":"..name..",có phải hay không ngươi đã thông qua thiên bảo kho đích khảo nghiệm ? cần rời đi quan tạp sao?"
			,3
		,"Ta muốn rời đi /messenger_comeback" 
                ,"Ta còn không hoàn thành khảo nghiệm, ta muốn đi ra ngoài một hồi /messenger_icantdo" 
                ,"Ta còn muốn tiếp tục thử một chút/no")	
		
		if ( Uworld1206 == 0 ) then 
                          Describe(DescLink_XiaoZhen..":"..name.." ,Ngươi có phải hay không đã thông qua thiên bảo kho khảo nghiệm, cần xuất quan ? ",3,"Đúng vậy, ta phải ra khỏi quan/messenger_comeback","Ta không xong thành khảo nghiệm, bất quá ta không muốn tiếp tục làm /messenger_icantdo","Không phải là, ta còn muốn nữa ngơ ngác/no") 
                elseif ( Uworld1206 == 1 ) then 
                          Describe(DescLink_XiaoZhen..": Mộc bài tín sứ "..name..", ngài là không phải là đã thông qua thiên bảo kho đích khảo nghiệm, cần xuất quan ? ",3,"Đúng vậy, ta phải ra khỏi quan /messenger_comeback","Ta không xong thành khảo nghiệm, bất quá ta không muốn tiếp tục làm /messenger_icantdo","Không phải là, ta còn muốn nữa ngơ ngác /no") 
                elseif ( Uworld1206 == 2 ) then 
                          Describe(DescLink_XiaoZhen..": Đồng bài tín sứ "..name.." Đại nhân ! ngài là không phải là đã thông qua thiên bảo kho đích khảo nghiệm, cần xuất quan ? ",3,"Đúng vậy, ta phải ra khỏi quan /messenger_comeback","Ta không xong thành khảo nghiệm, bất quá ta không muốn tiếp tục làm /messenger_icantdo","Không phải là, ta còn muốn nữa ngơ ngác /no") 
                elseif ( Uworld1206 == 3 ) then 
                          Describe(DescLink_XiaoZhen..": Ngân bài tín sứ "..name.." Đại nhân ! khổ cực ngài kéo ! ngươi có phải hay không đã thông qua thiên bảo kho đích khảo nghiệm, cần xuất quan ? ",3,"Đúng vậy , Ta phải ra khỏi quan /messenger_comeback","Ta không xong thành khảo nghiệm, bất quá ta không muốn tiếp tục làm /messenger_icantdo","Không phải là, ta còn muốn nữa ngơ ngác /no") 
                elseif ( Uworld1206 == 4 ) then 
                          Describe(DescLink_XiaoZhen..": Kim bài tín sứ "..name.." Đại nhân ! lớn như vậy thật xa đích chạy tới thật là lao ngài phí tâm, ngài bây giờ là không phải là đã thông qua thiên bảo kho đích khảo nghiệm, cần xuất quan ? ",3,"Đúng vậy, ta phải ra khỏi quan /messenger_comeback","Ta không xong thành khảo nghiệm, bất quá ta không muốn tiếp tục làm /messenger_icantdo","Không phải là, ta còn muốn nữa ngơ ngác /no") 
                elseif ( Uworld1206 == 5 ) then 
                         Describe(DescLink_XiaoZhen..": Ngự tứ kim bài tín sứ "..name.." Đại nhân ! ta còn cho tới bây giờ chưa từng thấy ngự tứ kim bài đây, hôm nay coi là mở rộng tầm mắt liễu ! ngài thật là lợi hại. Ngài là không phải là đã thông qua thiên bảo kho đích khảo nghiệm, cần xuất quan ? ",3,"Đúng vậy, ta phải ra khỏi quan /messenger_comeback","Ta không xong thành khảo nghiệm, bất quá ta không muốn tiếp tục làm /messenger_icantdo","Không phải là, ta còn muốn nữa ngơ ngác /no") 
                end
	end
end

function messenger_comeback()
	if check_task_state()==30 then
		nt_setTask(1203,30)  --千宝库任务的任务变量设置为任务完成状态
		nt_setTask(1213,0)  --双倍经验时间
		nt_setTask(1215,0)  --boss刷怪开关
		local nRealjifen = 0;
		if ( Uworld1214 ~= 0 ) then
			--根据救出的人数给予对应奖励
			if ( SubWorldIdx2ID( nMapIndex ) == 393 ) then
				AddOwnExp(50000*Uworld1214)
				local Uworld3000 = nt_getTask(3000)
				nRealjifen = Uworld1214*16;
				nt_setTask(3000,Uworld1214*16+Uworld3000)
			elseif ( SubWorldIdx2ID( nMapIndex ) == 394 ) then
				AddOwnExp(100000*Uworld1214)
				local Uworld3000 = nt_getTask(3000)
				nRealjifen = Uworld1214*18;
				nt_setTask(3000,Uworld1214*18+Uworld3000)
			elseif ( SubWorldIdx2ID( nMapIndex ) == 395 ) then
				AddOwnExp(150000*Uworld1214)
				local Uworld3000 = nt_getTask(3000)
				nRealjifen = Uworld1214*24;
				nt_setTask(3000,Uworld1214*24+Uworld3000)		
			end				 
			nt_setTask(1214,0)
		end
		local nBeishu = greatnight_huang_event(2);--by Сɽ
		if (nBeishu > 0) then--by Сɽ
			nOrgRealjifen = floor(nRealjifen / nBeishu);--by Сɽ
		end;
		tongaward_message(nRealjifen);	--by Сɽ
		
		nt_setTask(1203,30)

		DisabledUseTownP(0)
		SetFightState(0)		-- 打完仗后改为非战斗状态
		nt_setTask(1211,0)
		SetPunish(1)
		SetCreateTeam(1);
		SetPKFlag(0)
		ForbidChangePK(0);
--		taskProcess_002_08:doTaskEntity()
		SetDeathScript("");
		
--		local n_level = GetLevel();
--		G_ACTIVITY:OnMessage("FinishMail", 3, n_level);
		
		SetPos(1414,3197);
	else
		Describe(DescLink_XiaoZhen..": Thật xin lỗi, trước mắt ngươi còn chưa hoàn thành xông quan mục tiêu, ở thiên bảo kho trên bản đồ, ngươi cần dựa theo nhiệm vụ trật tự mở ra 5 cá bảo rương mới có thể coi như là quá quan.",1,"Kết thúc đối thoại/no")
	end
end

function messenger_icantdo()
	if nt_getTask(1203) ==25 then
		Talk(1, "", "Nhiệm vụ của ngươi đã hoàn thành, nếu không ta trực tiếp đưa ngươi xuất quan đi.")
		messenger_comeback()
	else
		Describe(DescLink_XiaoZhen..": Ngươi quyết định đi ra ngoài sao ? nhiệm vụ không hoàn thành như cũ có thể trở về tới, bất cứ lúc nào đều được !",2,"Ta muốn rời đi /q_fallmessengertask","Để cho ta/no")
	end
end

function q_fallmessengertask()
	local Uworld1207 = nt_getTask(1207)  --信使任务当前杀怪记数器
	local Uworld1204 = nt_getTask(1204)  --送信任务所到地点任务变量
	local Uworld1214 = nt_getTask(1214)  --获救少女剧情
	local name = GetName()
	
		nt_setTask(1203,25)  --千宝库任务的任务变量设置为简单任务完成状态
		nt_setTask(1213,0)  --双倍经验时间
		nt_setTask(1215,0)  --boss刷怪开关
		local nRealjifen = 0;
		if ( Uworld1214 ~= 0 ) then
			--根据救出的人数给予对应奖励
			if ( SubWorldIdx2ID( nMapIndex ) == 393 ) then
				AddOwnExp(50000*Uworld1214)
				local Uworld3000 = nt_getTask(3000)
               			nRealjifen = Uworld1214*16;
				nt_setTask(3000,Uworld1214*16+Uworld3000)
			elseif ( SubWorldIdx2ID( nMapIndex ) == 394 ) then
				AddOwnExp(100000*Uworld1214)
				local Uworld3000 = nt_getTask(3000)
				nRealjifen = Uworld1214*18;
				nt_setTask(3000,Uworld1214*18+Uworld3000)
			elseif ( SubWorldIdx2ID( nMapIndex ) == 395 ) then
				AddOwnExp(150000*Uworld1214)
				local Uworld3000 = nt_getTask(3000)				
                                nRealjifen = Uworld1214*24;
				nt_setTask(3000,Uworld1214*24+Uworld3000)		

			end				 
			nt_setTask(1214,0)
		end
		local nBeishu = greatnight_huang_event(2);--by Сɽ
		if (nBeishu > 0) then--by Сɽ
			nOrgRealjifen = floor(nRealjifen / nBeishu);--by Сɽ
		end;
		tongaward_message(nRealjifen);	--by Сɽ

		nt_setTask(1203,25)  --千宝库任务的任务变量设置为简单任务完成状态

		DisabledUseTownP(0)
		SetFightState(0)		-- 打完仗后改为非战斗状态
		nt_setTask(1203,21)--暂时中断任务
		SetPunish(1)
		SetCreateTeam(1);
		SetPKFlag(0)
		ForbidChangePK(0);
		SetDeathScript("");
		SetPos(1414,3197);
end

function no()
end
