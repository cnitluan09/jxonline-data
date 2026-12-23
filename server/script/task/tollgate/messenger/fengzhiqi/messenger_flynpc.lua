-------------------------------------------------------------------------
-- FileName		:	enemy_flynpc.lua
-- Author		:	xiaoyang
-- CreateTime	:	2005-04-07 10:23:14
-- Desc			:   风之骑关卡的出口处对话npc，风之骑将白翼
-------------------------------------------------------------------------
Include("\\script\\task\\newtask\\newtask_head.lua") --调用 nt_getTask 同步变量到客户端的赖
Include("\\script\\task\\tollgate\\killbosshead.lua") --包含了图象调用
Include("\\script\\task\\tollgate\\messenger\\posthouse.lua") --包含玩家任务数据表格的赖
Include("\\script\\task\\tollgate\\messenger\\messenger_losetask.lua")  --取消任务
Include("\\script\\task\\tollgate\\messenger\\messenger_timeer.lua")    --调用计时器
-- [stripped post-SHXT] Include ("\\script\\task\\partner\\master\\partner_master_main.lua");   --增加同伴剧情任务完成的控制判断
Include("\\script\\activitysys\\g_activity.lua")			--活动钡辑器
Include("\\script\\activitysys\\playerfunlib.lua")		--活动钡辑器

function main()
	local Uworld1206 = nt_getTask(1206)
	local name = GetName()
	
	if ( messenger_middletime() == 10 ) then 
               Msg2Player("Thật xin lỗi ! "..name.."! ngươi đã không còn thời gian nhiệm vụ tín sứ, nhiệm vụ thất bại !.") 
               losemessengertask() 
       else 
            if ( Uworld1206 == 0 ) then 
                Describe(DescLink_BaiYi..":"..name..", Ngươi không phải là đã xuyên qua phong kỵ khiêu chiến sao ? Nghĩ ra quan a ?",3,"Ta muốn rời đi/messenger_comeback","Ta vẫn chưa hoàn thành khảo nghiệm, nhưng không thể tiếp tục làm/messenger_icantdo","Không phải, ta còn muốn tiếp tục làm/no") 
            elseif ( Uworld1206 == 1 ) then 
                Describe(DescLink_BaiYi..": Tín sứ lệnh - mộc "..name..", ngươi không phải là đã xuyên qua phong kỵ khiêu chiến sao ? Nghĩ ra quan a ?",3,"Ta muốn rời đi /messenger_comeback","Ta không hoàn thành khảo nghiệm, nhưng là không muốn tiếp tục làm /messenger_icantdo","Không phải là, ta còn muốn tiếp tục/no") 
            elseif ( Uworld1206 == 2 ) then 
                Describe(DescLink_BaiYi..": Tín sứ lệnh - đồng "..name.." đại nhân, có phải hay không ngươi đã qua liễu phong kỵ đích khiêu chiến ? Nghĩ ra quan phải không ?",3,"Ta muốn rời đi /messenger_comeback","Ta không hoàn thành khảo nghiệm, nhưng là không muốn tiếp tục làm /messenger_icantdo","Không phải là , ta còn muốn tiếp tục /no") 
            elseif ( Uworld1206 == 3 ) then 
                Describe(DescLink_BaiYi..": Tín sứ lệnh - ngân "..name.." đại nhân, có phải hay không ngươi đã qua liễu phong kỵ đích khiêu chiến ? Nghĩ ra quan phải không ?",3,"Ta muốn rời đi /messenger_comeback","Ta không hoàn thành khảo nghiệm, nhưng là không muốn tiếp tục làm /messenger_icantdo","Không phải là , ta còn muốn tiếp tục /no") 
            elseif ( Uworld1206 == 4 ) then 
                Describe(DescLink_BaiYi..": Tín sứ lệnh - kim "..name.." đại nhân, có phải hay không ngươi đã qua liễu phong kỵ đích khiêu chiến ? Nghĩ ra quan phải không ?",3,"Ta muốn rời đi /messenger_comeback","Ta không hoàn thành khảo nghiệm, nhưng là không muốn tiếp tục làm /messenger_icantdo","Không phải là , ta còn muốn tiếp tục /no") 
            elseif ( Uworld1206 == 5 ) then 
                Describe(DescLink_BaiYi..": Ngự tứ kim bài - kim "..name.." đại nhân, ta chưa thấy qua ngự tứ kim bài, hôm nay coi như là mở rộng ra nhãn giới. Ngươi thật là lợi hại. Ngươi đã qua liễu phong kỵ đích khiêu chiến, nghĩ ra quan phải không ?",3,"Ta muốn rời đi /messenger_comeback","Ta không hoàn thành khảo nghiệm, nhưng là không muốn tiếp tục làm /messenger_icantdo","Ta còn muốn tiếp tục /no") 
            end 
       end
end

function messenger_comeback()
	if ( nt_getTask(1207) >= 5 ) then
		nt_setTask(1201,30)  --风之骑任务的任务变量设置为任务完成状态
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
		taskProcess_002_06:doTaskEntity()  --同伴剧情任务
		SetDeathScript("");
		
		local n_level = GetLevel();
		G_ACTIVITY:OnMessage("FinishMail", 1, n_level);
		
		SetPos(1563,3118);
	else
		Describe(DescLink_BaiYi..": Thật xin lỗi, ngươi không vượt qua kiểm tra, ở phong kỵ trên bản đồ ít nhất ngươi muốn xác định <color=red>5 cái tọa độ<color> mới có thể vượt qua kiểm tra.",1,"Kết thúc đối thoại /no")
	end
end

function messenger_icantdo()
	    Describe(DescLink_BaiYi..": Ngươi nghĩ rời đi phải không ? Nếu như không hoàn thành nhiệm vụ liền rời đi, ngươi cũng có thể đến dịch quan nơi đó đóng nhiệm vụ cùng nhận thưởng, nhưng là, phần thưởng sẽ ít đi rất nhiều. ",2,"Ta muốn rời đi /f_fallmessengertask","Để cho ta muốn /no")
end

function f_fallmessengertask()	
		nt_setTask(1201,25)  --风之骑任务的任务变量设置为简单任务完成状态
		nt_setTask(1213,0)  --双倍经验时间
		nt_setTask(1214,0)  --定点打怪开关
		nt_setTask(1215,0)  --boss刷怪开关
		nt_setTask(1211,0)
		DisabledUseTownP(0)
		SetFightState(0)		-- 打完仗后改为非战斗状态
		SetPunish(1)
		SetCreateTeam(1);
		SetPKFlag(0)
		ForbidChangePK(0);
		SetDeathScript("");
		SetPos(1563,3118);
end


function no()
end
