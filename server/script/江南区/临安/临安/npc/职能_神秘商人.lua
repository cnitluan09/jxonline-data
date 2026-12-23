-- 临安　职能　神秘商人
-- By Li_Xin (2004-07-20)

Include("\\script\\global\\shenmi_chapman.lua") 
Include("\\script\\lib\\gb_taskfuncs.lua");
Include("\\script\\task\\system\\task_string.lua")
Include("\\script\\event\\act2years_yn\\baibaoxiang.lua") 
-- [stripped post-SHXT] Include("\\script\\event\\leize_upplatina\\platina_upgrade.lua")--白金装备
-- [stripped post-SHXT] Include("\\script\\event\\leize_upplatina\\recoin_platinaequip.lua")--重铸白金装备
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\misc\\eventsys\\eventsys.lua")
--Exchange exp to meridan material - Modified By DinhHQ - 20120712
Include("\\script\\misc\\eventsys\\type\\npc.lua")
Include("\\script\\dailogsys\\dailog.lua")
function main()
	if (CheckGlobalTradeFlag() == 0) then		-- 全局经济系统交易开关
		return
	end
	local nNpcIndex = GetLastDiagNpc();	
	local szNpcName = "Thần Bí Thương Nhân"
	local tbDailog = DailogClass:new(szNpcName);	
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog, nNpcIndex)
	EventSys:GetType("AddNpcOption"):OnEvent(szNpcName, tbDailog, nNpcIndex)
	tbDailog.szTitleMsg = "<npc>Ta có ý từ Tây Vực xa xôi đến Trung Nguyên muốn mua một số đặc sản như thủy tinh, kim nguyên bảo và ngân phiếu. Nếu như ngươi có những vật phẩm trên thì ta cũng có 1 số vật phẩm quý muốn cùng ngươi trao đổi."
	tbDailog:AddOptEntry("Trao đổi Đồ phổ vũ khí", get1);
	tbDailog:AddOptEntry("Mua Kỳ trân dị bảo", get2);
	tbDailog:AddOptEntry("Xử lý <trang bị tổn hại>", deal_brokenequip);
	tbDailog:AddOptEntry("Ta muốn đổi bảo rương>", BaiBaoXiang_Give_UI);
	tbDailog:Show()	
	
--	local tbDecOpp =
--	{
--		"<dec><npc>Ta có ý từ Tây Vực xa xôi đến Trung Nguyên muốn mua một số đặc sản như thủy tinh, kim nguyên bảo và ngân phiếu. Nếu như ngươi có những vật phẩm trên thì ta cũng có 1 số vật phẩm quý muốn cùng ngươi đổi.",
--		
--		--Change request 04/06/2011, đóng chế tạo trang bị bạch kim - Modified by DinhHQ - 20110605
--		--"Ta muốn thăng cấp cho trang bị Bạch Kim này/upgrade_paltinaequip",
--		--"Ta muốn chế tạo trang bị Hoàng Kim thành trang bị Bạch Kim/upgrade_goldformplatina",
--		
--		--"我想请你重铸白金装备/recoin_platina_main",
--		"<#> Trao đổi Đồ phổ vũ khí /get1",
--		"<#> Mua Kỳ trân dị bảo/get2",
--		"<#> Xử lý <trang bị tổn hại>/deal_brokenequip",
--		--"我想了解白金装备拆解/unweave_paltinaequip",
--		"<#>Ta muốn đổi bảo rương/BaiBaoXiang_Give_UI",
--		"<#> Ta xem thử trước đã!/no",
--		
--	};
--	local ndate = tonumber(GetLocalDate("%y%m%d%H"))
--	
--	--Say(str[1],5,str[6],str[2],str[3],str[4], str[5])
--	CreateTaskSay(tbDecOpp);
end;

function no()
end;