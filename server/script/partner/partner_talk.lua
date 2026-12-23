
-- 新增了同伴随机任务的处理
-- Edited by peres
-- 2005/09/03 PM 15:55	

IncludeLib("FILESYS");
IncludeLib("PARTNER");

-- 任务系统库支持
IncludeLib("TASKSYS");

-- 读入随机任务头文件
Include("\\script\\task\\system\\task_main.lua");

TabFile_Load( "\\settings\\partner\\talk\\man_w.txt" , "friendly_man_w");	 --获得同伴对话的表格
TabFile_Load( "\\settings\\partner\\talk\\woman_w.txt" , "friendly_woman_w");	 --获得同伴对话的表格
TabFile_Load( "\\settings\\partner\\talk\\man_m.txt" , "friendly_man_m");	 --获得同伴对话的表格
TabFile_Load( "\\settings\\partner\\talk\\woman_m.txt" , "friendly_woman_m");	 --获得同伴对话的表格
TabFile_Load( "\\settings\\partner\\talk\\partner_sex.txt" , "partnersex");	 --获得同伴性别的表格
--randomseed(GetCurrentTime())

function toSprLinkStr(nSettingIdx, nActionId)
	return "<#><link=image[0,8]:#npcspr:?NPCSID="..tostring(nSettingIdx).."?ACTION="..tostring(nActionId)..">"
end

function main()
	local peoplesex = GetSex()
	local partnerindex,partnerstate = PARTNER_GetCurPartner()       --获得召唤出同伴的index,同伴状态为召出或为不召出
	local PartnerFriendly = PARTNER_GetEmotionDegree(partnerindex) 
	local NpcCount = PARTNER_Count()
	local nSettingIdx = PARTNER_GetSettingIdx(partnerindex)
	if (partnerindex < 1 or partnerstate == 0) then
		Msg2Player("Hiện bạn không thể gọi Đồng hành, không thể đối thoại với Đồng hành!")
	else
		local nRowCount0 = TabFile_GetRowCount("partnersex")
		local RealNpcSex, RealNpcAir
		local partner_NpcId,partner_NpcSex;
		
		-- 同伴随机任务的处理
		-- Edited by peres
		-- 2005/09/03 PM 15:55	
		local nRandomTaskState = GetTaskStatus(TaskName(GetTask(ID_RANDOMTASK)));
		
		if nRandomTaskState==nil then nRandomTaskState=0; end;
			
		if getRandomTaskState()==1 then
		
			if GetTask(ID_RANDOMTASK)~=0 and nRandomTaskState<3 then
			
					Say("Đồng hành của bạn có 1 cái <color=green>"..GetTaskText(TaskName(GetTask(ID_RANDOMTASK_WAIT))).."<color> muốn đưa bạn, bạn muốn bỏ nhiệm vụ hiện tại để tiếp nhận nhiệm vụ mới?", 2, 
						"Đúng vậy! Ta có hứng thú với nhiệm vụ mới!/_confirmRandomTask",
						"Không phải! Nhiệm vụ của ta chưa hoàn thành!/#setRandomTaskState(2)");
						
					return
				
			else
				
				-- 清空等待接的随机任务
				SetTaskStatus(TaskName(GetTask(ID_RANDOMTASK_WAIT)), 0);
				CloseTask( TaskName(GetTask(ID_RANDOMTASK_WAIT)) );	
				
				ApplyTask( TaskName(GetTask(ID_RANDOMTASK_WAIT)) );   -- 申请开始一个任务
				
				return
				
			end;
			
		end;
		
		for i=2,nRowCount0 do 
			partner_NpcId = tonumber( TabFile_GetCell( "partnersex", i ,"NpcId"))
			partner_NpcSex = tonumber( TabFile_GetCell( "partnersex", i ,"NpcSex"))
			if ( nSettingIdx == partner_NpcId  ) then
				RealNpcSex = partner_NpcSex
				break
			end
		end
		if ( peoplesex == 0  and  RealNpcSex == 1 ) then
			local nRowCount1 = TabFile_GetRowCount("friendly_man_w")
			if ( PartnerFriendly >= 0 and PartnerFriendly <= 10) then
				local j = random(2,nRowCount1)
				local Partner_content = TabFile_GetCell( "friendly_man_w", j ,"friend010")
				Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")				
			elseif ( PartnerFriendly >10 and PartnerFriendly <= 19) then
				local k = random(2,nRowCount1)
				local Partner_content = TabFile_GetCell( "ffriendly_man_w", k ,"friend1019")
				Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			elseif ( PartnerFriendly >19 and PartnerFriendly <= 49) then
			  	local l = random(2,nRowCount1)
			    local Partner_content = TabFile_GetCell( "friendly_man_w", l ,"friend1949")
			   	Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			elseif ( PartnerFriendly >49 and PartnerFriendly <= 84) then
			   	local m = random(2,nRowCount1)
			    local Partner_content = TabFile_GetCell( "friendly_man_w", m ,"friend4984")
			   	Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			elseif ( PartnerFriendly >84 and PartnerFriendly <= 95) then
			   	local n = random(2,nRowCount1)
			    local Partner_content = TabFile_GetCell( "friendly_man_w", n ,"friend4984")
				Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			elseif ( PartnerFriendly >95 and PartnerFriendly <= 100) then
			  	local o = random(2,nRowCount1)
			    local Partner_content = TabFile_GetCell( "friendly_man_w", o ,"friend95100")
				Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			end
		elseif ( peoplesex == 1 ) and ( RealNpcSex == 1 ) then
			local nRowCount2 = TabFile_GetRowCount("friendly_woman_w")
			if ( PartnerFriendly >= 0 and PartnerFriendly <= 10) then
				local p = random(2,nRowCount2)
				local Partner_content = TabFile_GetCell( "friendly_woman_w", p ,"friend010")
				Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			elseif ( PartnerFriendly >10 and PartnerFriendly <= 19) then
				local q = random(2,nRowCount2)
				local Partner_content = TabFile_GetCell( "friendly_woman_w", q ,"friend1019")
			   	Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			elseif ( PartnerFriendly >19 and PartnerFriendly <= 49) then
			  	local r = random(2,nRowCount2)
				local Partner_content = TabFile_GetCell( "friendly_woman_w", r ,"friend1949")
			   	Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			elseif ( PartnerFriendly >49 and PartnerFriendly <= 84) then
			   	local s = random(2,nRowCount2)
			    local Partner_content = TabFile_GetCell( "friendly_woman_w", s ,"friend4984")
			   	Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			elseif ( PartnerFriendly >84 and PartnerFriendly <= 95) then
			   	local t = random(2,nRowCount2)
			    local Partner_content = TabFile_GetCell( "friendly_woman_w", t ,"friend4984")
				Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			elseif ( PartnerFriendly >95 and PartnerFriendly <= 100) then
			    local u = random(2,nRowCount2)
				local Partner_content = TabFile_GetCell( "friendly_woman_w", u ,"friend95100")
				Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			end				
		elseif ( peoplesex == 0 ) and ( RealNpcSex == 0 ) then
			local nRowCount3 = TabFile_GetRowCount("friendly_man_m")
			if ( PartnerFriendly >= 0 and PartnerFriendly <= 10) then
				local v = random(2,nRowCount3)
				local Partner_content = TabFile_GetCell( "friendly_man_m", v ,"friend010")
				Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			elseif ( PartnerFriendly >10 and PartnerFriendly <= 19) then
				local w = random(2,nRowCount3)
				local Partner_content = TabFile_GetCell( "friendly_man_m", w ,"friend1019")
				Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			elseif ( PartnerFriendly >19 and PartnerFriendly <= 49) then
				local x = random(2,nRowCount3)
				local Partner_content = TabFile_GetCell( "friendly_man_m", x ,"friend1949")
				Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			elseif ( PartnerFriendly >49 and PartnerFriendly <= 84) then
				local y = random(2,nRowCount3)
				local Partner_content = TabFile_GetCell( "friendly_man_m", y ,"friend4984")
				Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			elseif ( PartnerFriendly >84 and PartnerFriendly <= 95) then
				local z = random(2,nRowCount3)
				local Partner_content = TabFile_GetCell( "friendly_man_m", z ,"friend4984")
				Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			elseif ( PartnerFriendly >95 and PartnerFriendly <= 100) then
				local a = random(2,nRowCount3)
				local Partner_content = TabFile_GetCell( "friendly_man_m", a ,"friend95100")
				Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			end
		elseif ( peoplesex == 1 ) and ( RealNpcSex == 0 ) then
			local nRowCount4 = TabFile_GetRowCount("friendly_woman_m")
			if ( PartnerFriendly >= 0 and PartnerFriendly <= 10) then
				local b = random(2,nRowCount4)
				local Partner_content = TabFile_GetCell( "friendly_woman_m", b ,"friend010")
				Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			elseif ( PartnerFriendly >10 and PartnerFriendly <= 19) then
				local c = random(2,nRowCount4)
				local Partner_content = TabFile_GetCell( "friendly_woman_m", c ,"friend1019")
				Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			elseif ( PartnerFriendly >19 and PartnerFriendly <= 49) then
				local d = random(2,nRowCount4)
				local Partner_content = TabFile_GetCell( "friendly_woman_m", d ,"friend1949")
				Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			elseif ( PartnerFriendly >49 and PartnerFriendly <= 84) then
				local f = random(2,nRowCount4)
				local Partner_content = TabFile_GetCell( "friendly_woman_m", f ,"friend4984")
				Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			elseif ( PartnerFriendly >84 and PartnerFriendly <= 95) then
				local g = random(2,nRowCount4)
				local Partner_content = TabFile_GetCell( "friendly_woman_m", g ,"friend4984")
				Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			elseif ( PartnerFriendly >95 and PartnerFriendly <= 100) then
				local h = random(2,nRowCount4)
				local Partner_content = TabFile_GetCell( "friendly_woman_m", h ,"friend95100")
				Describe(toSprLinkStr(nSettingIdx, 0)..PARTNER_GetName(partnerindex).."<link>:"..Partner_content,1,"Kết thúc đối thoại/no")
			end
		end
	end
end

function no()

end