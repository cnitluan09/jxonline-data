Include("\\script\\event\\springfestival08\\allbrother\\event.lua");	-- 
Include("\\script\\event\\BeiDouChuanGong\\zhizuochuangongwan.lua");	-- 
Include("\\script\\event\\other\\xunmashu\\dialog.lua")
-- [stripped post-SHXT] Include("\\script\\task\\metempsychosis\\npc_saodiseng.lua");			-- 多重转生对话
Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
-- [stripped post-SHXT] Include("\\script\\task\\metempsychosis\\translife_4_ex.lua")

function main()
	local nNpcIndex = GetLastDiagNpc();
	local szNpcName = GetNpcName(nNpcIndex)
	
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName);
	end
	
	local tbDailog = DailogClass:new(szNpcName);
	tbDailog.szTitleMsg = "<npc>Xin chào, tại hạ là truyền nhân của Bắc Đẩu Môn, chẳng hay các hạ cần gì?";
	
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog, nNpcIndex)
	
	tbDailog:AddOptEntry("Nhiệm vụ tứ hải giai huynh đệ", allbrother_0801_main);
	tbDailog:AddOptEntry("Học Bắc Đẩu Trường Sinh Thuật và Trùng Sinh", beidou_translife_main);
	--tbDailog:AddOptEntry("Luyện tiên đan truyền công", BeiDouChuanGong_main, {1});
	--Tạm đóng kỹ năng TS 4 - Modified By DinhHQ - 20111102
	--tbDailog:AddOptEntry("Ta muốn học kỹ năng Chiến ý Thiên Thu", beidou_learn_specialskill);
	
	if tbXunMaShu0903:IsActDate() then
	--	tbDailog:AddOptEntry("Hoạt động [Bảo rương thần bí]", tbXunMaShu0903.DialogMain_Box, {tbXunMaShu0903});
	--	tbDailog:AddOptEntry("Bắc Đẩu Thuần Mã Thuật", tbXunMaShu0903.DialogMain_Horse, {tbXunMaShu0903});
	end
	
	tbDailog:Show();
end