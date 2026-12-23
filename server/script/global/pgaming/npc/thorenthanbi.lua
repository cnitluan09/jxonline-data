-- 功能：重铸装备
-- 小浪多多 2008.1.14

Include( "\\script\\task\\system\\task_string.lua" );

-- 重铸
Include("\\script\\global\\recoin_goldenequip.lua")
-- 完美安邦首饰
Include("\\script\\task\\equipex\\head.lua");
-- 白金装备
Include("\\script\\global\\platina_upgrade.lua")
--重铸白金装备
Include("\\script\\global\\recoin_goldenequip.lua")
--Include("\\script\\event\\reclaim_equip\\reclaim_equip.lua") --回收绑定物品
--重铸金乌装备
Include("\\script\\misc\\itemexchangevalue\\itemexchangevalue.lua") -- 兑换精炼宝箱
Include("\\script\\misc\\itemexchangevalue\\ex_goldequip_lingpai.lua")	-- 兑换新装备令牌（紫蟒等）
Include("\\script\\activitysys\\npcdailog.lua")

--Trùng luyện Tử Mãng
-- [stripped post-SHXT] Include("\\script\\vng_feature\\trungluyen\\refine_equip.lua")

function main()
	if (CheckGlobalTradeFlag() == 0) then		-- 全局经济系统交易开关
		return
	end
	
	local nNpcIndex = GetLastDiagNpc();
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end

	local tbDailog = DailogClass:new(szNpcName)
	EventSys:GetType("AddNpcOption"):OnEvent(szNpcName, tbDailog, nNpcIndex)
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog, nNpcIndex)
	tbDailog.szTitleMsg = "<dec><npc>Thật không ngờ ta đây đã mai danh ẩn tích đã lâu như vậy, thế mà vẫn bị nhà ngươi tìm thấy được, chắc là ngươi vì muốn chế tạo <color=yellow> trang bị Hoàng Kim <color> mà đến đây chứ gì."
	tbDailog.szTitleMsg = gsub(tbDailog.szTitleMsg , "<dec>", "")
	local aryDescribe =
	{
		--"Ta muốn tìm hiểu về bộ An bang Hoàn mỹ./main_talk",		
		--"Ta muốn mời ngươi trùng luyện trang bị bạch kim/platina_main",
		--"Ta muốn nhờ lão trùng luyện trang bị /trungluyentb",				
		--"Ta muốn đúng trang bị Bạch Kim/recoin_platina_main",
		--Change request 04/06/2011, đóng chế tạo trang bị bạch kim
		"Nhờ ngươi giúp ta phân mảnh một số trang bị hoàng kim./split_entry",
		"Ta muốn sử dụng mảnh trang bị để hợp thành trang bị Hoàng Kim./compose_entry",
		--"Ta muốn đổi thiết huyết đơn/exchange_tiexuedan",
		--"Tạo trang bị Hồng ảnh/perfect_hongying_main",
		--"Ta muốn tìm hiểu/equipex_recycle_main",
		--"Ta muốn đổi mạnh vụn/exchange_entry",
		--"Ta muốn lấy trang bị đổi thành hồn thạch/exchange_olditem",
		--"Ta muốn dùng hồn thạch đổi lệnh bài/exchange_lingpai",
		--"Ta muốn dùng lệnh bài đổi trang bị/exchange_lingpai2goldequip",
	}	
	
	--Trùng luyện Tử Mãng **blackcupid**
	--tbDailog:AddOptEntry("Ta muốn mời ngươi trùng luyện trang bị Tử Mãng", tbVNG_RefineEquip.ShowDialog, {tbVNG_RefineEquip})	
	
	for i = 1, getn(aryDescribe) do
		local _,_, szOpt, szFun = strfind(aryDescribe[i], "([^/]+)/([^/]+)")
		local fn = getglobal(szFun)
		if fn then
			tbDailog:AddOptEntry(szOpt, fn);	
		end
	end
	
	--弹出对话框
	tbDailog:Show()
	
-- 如果接了完美安邦任务，插入选项
	--local nNextStatus = check_nexttask_status();
	--if (check_nexttask_condition() == 1) then
		tinsert(aryDescribe, 2, "Ta muốn chế tạo trang bị Hoàng Mỹ, An Bang, Trang sức/nexttask_talk");
	--end
	tinsert(aryDescribe, 2, "Tái chế trang bị ràng buộc vĩnh viễn/reclaimBindEquip_main");
	
end

function exchange_tiexuedan()
	if (CalcFreeItemCellCount() < 2) then
		Say("Để đảm bảo an toàn cho vật phẩm, hãy để chừa ra 2 ô trống trở lên", 0);
		return
	end
	GiveItemUI("Đổi thiết huyết đơn", "Xin hãy bỏ 1 trang bị hoàng kim môn phái bất kỳ vào ô bên dưới", "do_exchange_tiexuedan", "onCancel")
end

function do_exchange_tiexuedan(nCount)
	if nCount ~= 1 then
		CreateTaskSay({"Số lượng vật phẩm bỏ vào không đúng yêu cầu", "Thành thật xin lỗi, ta sẽ sắp xếp lại/exchange_tiexuedan", "Thật ngại quá, ta sẽ quay lại sau./onCancel"});
		return
	end

	local nItemIndex	= GetGiveItemUnit(1)
	local nQuality		= GetItemQuality(nItemIndex);	--品质
	
	if (nQuality ~= 1 or GetGlodEqIndex(nItemIndex) > 140) then
		CreateTaskSay({"Hãy đưa cho ta 1 trang bị hoàng kim môn phái", "Thành thật xin lỗi, ta sẽ sắp xếp lại/exchange_tiexuedan", "Thật ngại quá, ta sẽ quay lại sau./onCancel"});
		return
	end
	
	if (RemoveItemByIndex(nItemIndex) ~= 1) then
		WriteLog(format("[%s]\t Date:%s\t Account:%s\t Name:%s\t %s",
			"Đổi thiết huyết đơn Error",
			GetLocalDate("%y-%m-%d %H:%M:%S"),
			GetAccount(),
			GetName(),
			"Xóa trang bị hoàng kim môn phái thất bại:\t"..GetItemName(nCurItemIdx)));
	end
	
	
	for i = 1, 20 do
		AddItem(6, 1, 2163, 1, 1, 0);
	end
	Msg2Player("Chúc mừng đại hiệp đã nhận được 20 Thiết Huyết Đơn!");
	WriteLog(format("[%s]\t Date:%s\t Account:%s\t Name:%s\t %s",
			"Đổi thiết huyết đơn Success",
			GetLocalDate("%y-%m-%d %H:%M:%S"),
			GetAccount(),
			GetName(),
			format("Đổi %s thu được thiết huyết đơn", GetItemName(nItemIndex))));
end

