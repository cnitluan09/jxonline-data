Include("\\script\\misc\\timeline\\timelinemanager.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")

IncludeLib("ITEM")
Include("\\script\\lib\\log.lua")
if (tbItemExchangValue == nil) then
	tbItemExchangValue = {}
	tbItemExchangValue.ExchangeDiscount = 0;
end


function CalcItemExchangValue(nItemIndex, nExchangeValue)
--	if (tbItemExchangValue.ExchangeDiscount == nil or tbItemExchangValue.ExchangeDiscount == 0) then
--		local tbExchange1 = tbTimeLineManager:GetTimeLine("ItemExchange1");
--		local tbExchange2 = tbTimeLineManager:GetTimeLine("ItemExchange2");
--		local tbExchange3 = tbTimeLineManager:GetTimeLine("ItemExchange3");
--		local tbExchange4 = tbTimeLineManager:GetTimeLine("ItemExchange4");
--		local tbExchange5 = tbTimeLineManager:GetTimeLine("ItemExchange5");
		
--		if (tbExchange5 ~= nil and tbExchange5:IsBegin() == 1) then
--			tbItemExchangValue.ExchangeDiscount = 0.5;
--		elseif (tbExchange4 ~= nil and tbExchange4:IsBegin() == 1) then
--			tbItemExchangValue.ExchangeDiscount = 0.6;
--		elseif (tbExchange3 ~= nil and tbExchange3:IsBegin() == 1) then
--			tbItemExchangValue.ExchangeDiscount = 0.7;
--		elseif (tbExchange2 ~= nil and tbExchange2:IsBegin() == 1) then
--			tbItemExchangValue.ExchangeDiscount = 0.8;
--		elseif (tbExchange1 ~= nil and tbExchange1:IsBegin() == 1) then
--			tbItemExchangValue.ExchangeDiscount = 0.9;
--		else
			tbItemExchangValue.ExchangeDiscount = 1;
--		end
		
--	end
	
	local nQuality = GetItemQuality(nItemIndex);
	
	if (nExchangeValue <= 0) then
		return 0
	end
	
	--加8以上白金不能兑换
	local nPlatinaLevel = GetPlatinaLevel(nItemIndex);
	if (nQuality == 4 and nPlatinaLevel > 8) then
		return 0
	end
	
	if (nQuality == 4 and (nPlatinaLevel >= 6 and nPlatinaLevel <= 7)) then
		local nPtMagicAttrExValue = GetPtMagicAttrExValue(nItemIndex);
		if (nPtMagicAttrExValue and nPtMagicAttrExValue > 0) then
			nExchangeValue = nExchangeValue + nPtMagicAttrExValue;
		end
	end
	
	-- ẩỗạỷấầìẽẹb
	if (nQuality == 2) then
		nExchangeValue = nExchangeValue/150;
	end
	
	nExchangeValue = nExchangeValue * tbItemExchangValue.ExchangeDiscount;
	
	return nExchangeValue
end

function exchange_olditem()
	GiveItemUI("Đổi hồn thạch", "Một lần chỉ có thể đổi 1 trang bị không hạn sử dụng và không khóa thành hồn thạch", "exchange_olditem_compose")
end

function exchange_olditem_compose(nCount)
	if (nCount <= 0) then
		Talk(1, "", "Xin mời bỏ vào trang bị có thể đổi được.");
		return
	end
	
	if (nCount > 1) then
		Talk(1, "", "Một lần chỉ có thể dùng một trang bị để đổi thành hồn thạch");
		return
	end
	
	local nItemIndex = GetGiveItemUnit(1);
	
	if (nItemIndex == nil or nItemIndex <= 0) then
		Talk(1, "", "Xin mời bỏ vào trang bị có thể đổi được.");
		return
	end
	
	local nBindState = GetItemBindState(nItemIndex);
	
	if (nBindState ~= 0) then
		Talk(1, "", "Chỉ có thể dùng trang bị không khóa và không có thời hạn sử dụng đổi thành hồn thạch");
		return
	end
	
	local nUseTime = ITEM_GetLeftUsageTime(nItemIndex);
	local nExpireTime = ITEM_GetExpiredTime(nItemIndex);
	
	if ((nUseTime > 0 and nUseTime ~= 4294967295)or (nExpireTime > 0)) then
		Talk(1, "", "Chỉ có thể dùng trang bị không khóa và không có thời hạn sử dụng đổi thành hồn thạch");
		return
	end
	
	local nExchangeValue = GetItemExchangeValue(nItemIndex);
	
	if (nExchangeValue <= 0) then
		Talk(1, "", "Xin mời bỏ vào trang bị có thể đổi được.");
		return
	end
	
	exchange_olditem_compse_confirm_dlg(nItemIndex, nExchangeValue);
end

function exchange_olditem_compse_confirm_dlg(nItemIndex, nExchangeValue)
	local tbSay = {};
	tbSay[1] = format("<dec><npc>Xác nhận muốn đổi <color=red>%s<color> thành hồn thạch có chứa <color=red>%d<color> tinh lực?", GetItemName(nItemIndex), nExchangeValue);
	
	tinsert(tbSay, format("Xác nhận/#exchange_olditem_compse_confirm(%d, %d)",nItemIndex,nExchangeValue));
	
	tinsert(tbSay, "Để ta suy nghĩ kỹ lại xem/OnExit");
	CreateTaskSay(tbSay);
end

function exchange_olditem_compse_confirm(nItemIndex, nExchangeValue)
	if (IsMyItem(nItemIndex) ~= 1) then
		return 
	end
	local nBind = GetItemBindState(nItemIndex);
	--local nGenre, nDetailType, nParticular, nLevel, nSeries, nLuck = GetItemProp(nItemIndex);
	--local arynMagLvl = GetItemAllParams(nItemIndex);
	--local nQuality = GetItemQuality(nItemIndex);
	local uRandSeed = ITEM_GetItemRandSeed(nItemIndex)
	--local szLogMsg = format("{%d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d,%d}", 4,uRandSeed,nQuality,nGenre,nDetailType,nParticular,nLevel,nSeries,nLuck,unpack(arynMagLvl))
	local szLogMsg = getItemInfo(nItemIndex);
	WriteLog(format("%s\t%s\t%s\t%d\t%s\t%s\t%d\t%s\t%s",GetAccount(), GetName(), "Đổi hồn thạch", GetItemQuality(nItemIndex), szLogMsg, GetItemName(nItemIndex), 0, format("{6,1,2356,1,0,0,%d,0,0,0,0,0}", nExchangeValue), "Hồn Thạch"))
	
	local szLog = format("%d\t%s\t%u", nExchangeValue, GetItemName(nItemIndex), uRandSeed)
	if (RemoveItemByIndex(nItemIndex) ~= 1) then
		return
	end
	
	tbAwardTemplet:GiveAwardByList({szName="Hồn Thạch", tbProp={6,1,2356,1,0,0}, tbParam={nExchangeValue,0,0,0,0,0},nBindState=nBind}, format("Đổi hồn thạch (%d)",nExchangeValue));
	_WritePlayerLog("Equip Exchange ", szLog)
end

tbExchangeLingPai = 
{
	["Thanh Câu Lệnh"] = 
	{
		tbItem = {szName="Thanh Câu Lệnh", tbProp={6,1,4867,1,0,0}},
		szComposFunc = "exchange_lingpai_qingju",
		nRequireJingLianShi = 1000,
	},
	["Vân Lộc Lệnh"] = 
	{
		tbItem = {szName="Vân Lộc Lệnh", tbProp={6,1,4868,1,0,0}},
		szComposFunc = "exchange_lingpai_yunlu",
		nRequireJingLianShi = 5000,
	},
	["Thương Lang Lệnh"] = 
	{
		tbItem = {szName="Thương Lang Lệnh", tbProp={6,1,4869,1,0,0}},
		szComposFunc = "exchange_lingpai_canglang",
		nRequireJingLianShi = 10000,
	},
	["Huyền Viên Lệnh"] = 
	{
		tbItem = {szName="Huyền Viên Lệnh", tbProp={6,1,4870,1,0,0}},
		szComposFunc = "exchange_lingpai_xuanyuan",
		nRequireJingLianShi = 20000,
	},
	["Tử Mãng Lệnh"] = 
	{
		tbItem = {szName="Tử Mãng Lệnh", tbProp={6,1,4871,1,0,0}},
		szComposFunc = "exchange_lingpai_zimang",
		nRequireJingLianShi = 30000,
	},
	["Kim Ô Lệnh"] = 
	{
		tbItem = {szName="Kim Ô Lệnh", tbProp={6,1,4872,1,0,0}},
		szComposFunc = "exchange_lingpai_wujin",
		nRequireJingLianShi = 50000,
	},
	["Bạch Hổ Lệnh"] = 
	{
		tbItem = {szName="Bạch Hổ Lệnh", tbProp={6,1,4873,1,0,0}},
		szComposFunc = "exchange_lingpai_baihu",
		nRequireJingLianShi = 70000,
	},
	["Xích Lân Lệnh"] = 
	{
		tbItem = {szName="Xích Lân Lệnh", tbProp={6,1,4874,1,0,0}},
		szComposFunc = "exchange_lingpai_xichlan",
		nRequireJingLianShi = 90000,
	},
	["Minh Phượng Lệnh"] = 
	{
		tbItem = {szName="Minh Phượng Lệnh", tbProp={6,1,4875,1,0,0}},
		szComposFunc = "exchange_lingpai_minhphuong",
		nRequireJingLianShi = 120000,
	},
	["Đằng Long Lệnh"] = 
	{
		tbItem = {szName="Đằng Long Lệnh", tbProp={6,1,4876,1,0,0}},
		szComposFunc = "exchange_lingpai_danglong",
		nRequireJingLianShi = 150000,
	},
	["Tinh Sương Lệnh"] = 
	{
		tbItem = {szName="Tinh Sương Lệnh", tbProp={6,1,4877,1,0,0}},
		szComposFunc = "exchange_lingpai_danglong",
		nRequireJingLianShi = 180000,
	},
	["Nguyệt Khuyết Lệnh"] = 
	{
		tbItem = {szName="Nguyệt Khuyết Lệnh", tbProp={6,1,4876,1,0,0}},
		szComposFunc = "exchange_lingpai_danglong",
		nRequireJingLianShi = 200000,
	},
	
}

function exchange_lingpai()
	local tbSay = {};
	tbSay[1] = "<dec><npc>Một lần chỉ có thể dùng 1 hồn thạch đổi thành 1 lệnh bài.";
	-- format("<enter>云鹿令:需要一个至少灌注了<color=green>%d<color>精力的魂石<enter>苍狼令:需要一个至少灌注了<color=green>%d<color>精力的魂石<enter>玄猿令:需要一个至少灌注了<color=green>%d<color>精力的魂石<enter>紫蟒令:需要一个至少灌注了<color=green>%d<color>精力的魂石<enter>金乌令:需要一个至少灌注了<color=green>%d<color>精力的魂石", 800,2600,9300,22000,24000)
	
--	for sz_key, tb in tbExchangeLingPai do
--		tbSay[1] = tbSay[1].."<enter>"..format("%s:需要一个至少灌注了<color=green>%d<color>精力的魂石", sz_key, tb.nRequireJingLianShi);
--		tinsert(tbSay, format("换取%s/#exchange_lingpai_main_dlg('%s')",sz_key,sz_key));
--	end
	
	
	tbSay[1] = tbSay[1].."<enter>"..format("%s: cần ít nhất hồn thạch có chứa<color=green>%d<color> tinh lực", "Thanh Câu Lệnh", tbExchangeLingPai["Thanh Câu Lệnh"].nRequireJingLianShi);
	tbSay[1] = tbSay[1].."<enter>"..format("%s: cần ít nhất hồn thạch có chứa<color=green>%d<color> tinh lực", "Vân Lộc Lệnh", tbExchangeLingPai["Vân Lộc Lệnh"].nRequireJingLianShi);
	tbSay[1] = tbSay[1].."<enter>"..format("%s: cần ít nhất hồn thạch có chứa<color=green>%d<color> tinh lực", "Thương Lang Lệnh", tbExchangeLingPai["Thương Lang Lệnh"].nRequireJingLianShi);
	tbSay[1] = tbSay[1].."<enter>"..format("%s: cần ít nhất hồn thạch có chứa<color=green>%d<color> tinh lực", "Huyền Viên Lệnh", tbExchangeLingPai["Huyền Viên Lệnh"].nRequireJingLianShi);
	tbSay[1] = tbSay[1].."<enter>"..format("%s: cần ít nhất hồn thạch có chứa<color=green>%d<color> tinh lực", "Tử Mãng Lệnh", tbExchangeLingPai["Tử Mãng Lệnh"].nRequireJingLianShi);
	tbSay[1] = tbSay[1].."<enter>"..format("%s: cần ít nhất hồn thạch có chứa<color=green>%d<color> tinh lực", "Kim Ô Lệnh", tbExchangeLingPai["Kim Ô Lệnh"].nRequireJingLianShi);
	tbSay[1] = tbSay[1].."<enter>"..format("%s: cần ít nhất hồn thạch có chứa<color=green>%d<color> tinh lực", "Bạch Hổ Lệnh", tbExchangeLingPai["Bạch Hổ Lệnh"].nRequireJingLianShi);
	tbSay[1] = tbSay[1].."<enter>"..format("%s: cần ít nhất hồn thạch có chứa<color=green>%d<color> tinh lực", "Xích Lân Lệnh", tbExchangeLingPai["Xích Lân Lệnh"].nRequireJingLianShi);
	tbSay[1] = tbSay[1].."<enter>"..format("%s: cần ít nhất hồn thạch có chứa<color=green>%d<color> tinh lực", "Minh Phượng Lệnh", tbExchangeLingPai["Minh Phượng Lệnh"].nRequireJingLianShi);
	tbSay[1] = tbSay[1].."<enter>"..format("%s: cần ít nhất hồn thạch có chứa<color=green>%d<color> tinh lực", "Đằng Long Lệnh", tbExchangeLingPai["Đằng Long Lệnh"].nRequireJingLianShi);

	
--DinhHQ
	--20110413: bán đồ ph??th?rèn thần b?LA
	--tbSay[1] = tbSay[1].."<enter>"..format("%s: cần ít nhất hồn thạch có chứa<color=green>%d<color> tinh lực", "Đồ Phổ Tử Mãng Thượng Giới Chỉ", tbExchangeLingPai["Đồ Phổ Tử Mãng Thượng Giới Chỉ"].nRequireJingLianShi);
	--tbSay[1] = tbSay[1].."<enter>"..format("%s: cần ít nhất hồn thạch có chứa<color=green>%d<color> tinh lực", "Đồ Phổ Tử Mãng Hạ Giới Chỉ", tbExchangeLingPai["Đồ Phổ Tử Mãng Hạ Giới Chỉ"].nRequireJingLianShi);
	--tbSay[1] = tbSay[1].."<enter>"..format("%s: cần ít nhất hồn thạch có chứa<color=green>%d<color> tinh lực", "Đồ Phổ Tử Mãng Khí Giới", tbExchangeLingPai["Đồ Phổ Tử Mãng Khí Giới"].nRequireJingLianShi);
	
	tinsert(tbSay, format("Đổi %s/#exchange_lingpai_main_dlg('%s')","Thanh Câu Lệnh","Thanh Câu Lệnh"));
	tinsert(tbSay, format("Đổi %s/#exchange_lingpai_main_dlg('%s')","Vân Lộc Lệnh","Vân Lộc Lệnh"));
	tinsert(tbSay, format("Đổi %s/#exchange_lingpai_main_dlg('%s')","Thương Lang Lệnh","Thương Lang Lệnh"));
	tinsert(tbSay, format("Đổi %s/#exchange_lingpai_main_dlg('%s')","Huyền Viên Lệnh","Huyền Viên Lệnh"));
	tinsert(tbSay, format("Đổi %s/#exchange_lingpai_main_dlg('%s')","Tử Mãng Lệnh","Tử Mãng Lệnh"));
	tinsert(tbSay, format("Đổi %s/#exchange_lingpai_main_dlg('%s')","Kim Ô Lệnh","Kim Ô Lệnh"));
	tinsert(tbSay, format("Đổi %s/#exchange_lingpai_main_dlg('%s')","Bạch Hổ Lệnh","Bạch Hổ Lệnh"));
	tinsert(tbSay, format("Đổi %s/#exchange_lingpai_main_dlg('%s')","Xích Lân Lệnh","Xích Lân Lệnh"));
	tinsert(tbSay, format("Đổi %s/#exchange_lingpai_main_dlg('%s')","Minh Phượng Lệnh","Minh Phượng Lệnh"));
	tinsert(tbSay, format("Đổi %s/#exchange_lingpai_main_dlg('%s')","Đằng Long Lệnh","Đằng Long Lệnh"));

	--DinhHQ
	--20110413: bán đồ ph??th?rèn thần b?LA
	--tinsert(tbSay, format("Đổi %s/#exchange_lingpai_main_dlg('%s')","Đồ Phổ Tử Mãng Thượng Giới Chỉ","Đồ Phổ Tử Mãng Thượng Giới Chỉ"));
	--tinsert(tbSay, format("Đổi %s/#exchange_lingpai_main_dlg('%s')","Đồ Phổ Tử Mãng Hạ Giới Chỉ","Đồ Phổ Tử Mãng Hạ Giới Chỉ"));
	--tinsert(tbSay, format("Đổi %s/#exchange_lingpai_main_dlg('%s')","Đồ Phổ Tử Mãng Khí Giới","Đồ Phổ Tử Mãng Khí Giới"));
	
	tinsert(tbSay, "Để ta suy nghĩ kỹ lại xem/OnExit");
	CreateTaskSay(tbSay);
end

function exchange_lingpai_main_dlg(szLingpai)
	local tbLingpai = tbExchangeLingPai[szLingpai];
	
	if (tbLingpai == nil) then
		return
	end
	
	local szComposeFun = tbExchangeLingPai[szLingpai].szComposFunc;
	
	GiveItemUI(format("Đổi %s",szLingpai), format("Một lần chỉ có thể dùng ít nhất hồn thạch có chứa %d tinh lực để đổi %s.", tbLingpai.nRequireJingLianShi, szLingpai), szComposeFun)
end

function exchange_lingpai_compose(nCount, szLingpai)
	if (nCount <= 0) then
		Talk(1, "", format("Xin hãy bỏ hồn thạch có chứa ít nhất <color=green>%d<color> tinh lực.",tbExchangeLingPai[szLingpai].nRequireJingLianShi));
		return
	end
	
	if (nCount > 1) then
		Talk(1, "", "Một lần chỉ có thể bỏ 1 hồn thạch.");
		return
	end
	
	local nItemIndex = GetGiveItemUnit(1);
	
	if (nItemIndex == nil or nItemIndex <= 0) then
		Talk(1, "", format("Xin hãy bỏ hồn thạch có chứa ít nhất <color=green>%d<color> tinh lực.",tbExchangeLingPai[szLingpai].nRequireJingLianShi));
		return
	end
	
	local nGenre, nDetailType, nParticular, nLevel, nSeries, nLuck = GetItemProp(nItemIndex);
	
	if (nGenre ~= 6 or nDetailType ~= 1 or nParticular ~= 2356) then
		Talk(1, "", format("Xin hãy bỏ hồn thạch có chứa ít nhất <color=green>%d<color> tinh lực.",tbExchangeLingPai[szLingpai].nRequireJingLianShi));
		return
	end
	
	local nJinglianshiCount = GetItemMagicLevel(nItemIndex, 1);
	
	if (nJinglianshiCount < tbExchangeLingPai[szLingpai].nRequireJingLianShi) then
		Talk(1, "", format("Xin hãy bỏ hồn thạch có chứa ít nhất <color=green>%d<color> tinh lực.",tbExchangeLingPai[szLingpai].nRequireJingLianShi));
		return
	end
	
	exchange_lingpai_confirm_dlg(nItemIndex, szLingpai);
end

function exchange_lingpai_qingju(nCount)
	exchange_lingpai_compose(nCount, "Thanh Câu Lệnh");
end

function exchange_lingpai_yunlu(nCount)
	exchange_lingpai_compose(nCount, "Vân Lộc Lệnh");
end

function exchange_lingpai_canglang(nCount)
	exchange_lingpai_compose(nCount, "Thương Lang Lệnh");
end

function exchange_lingpai_xuanyuan(nCount)
	exchange_lingpai_compose(nCount, "Huyền Viên Lệnh");
end

function exchange_lingpai_zimang(nCount)
	exchange_lingpai_compose(nCount, "Tử Mãng Lệnh");
end

function exchange_lingpai_wujin(nCount)
	exchange_lingpai_compose(nCount, "Kim Ô Lệnh");
end

function exchange_lingpai_baihu(nCount)
	exchange_lingpai_compose(nCount, "Bạch Hổ Lệnh");
end

function exchange_lingpai_xichlan(nCount)
	exchange_lingpai_compose(nCount, "Xích Lân Lệnh");
end
function exchange_lingpai_minhphuong(nCount)
	exchange_lingpai_compose(nCount, "Minh Phượng Lệnh");
end
function exchange_lingpai_danglong(nCount)
	exchange_lingpai_compose(nCount, "Đằng Long Lệnh");
end

function exchange_Dopho_Tumang_Thuonggioi(nCount)
	exchange_lingpai_compose(nCount, "Đồ Phổ Tử Mãng Thượng Giới Chỉ");
end

function exchange_Dopho_Tumang_Hagioi(nCount)
	exchange_lingpai_compose(nCount, "Đồ Phổ Tử Mãng Hạ Giới Chỉ");
end

function exchange_Dopho_Tumang_Khigioi(nCount)
	exchange_lingpai_compose(nCount, "Đồ Phổ Tử Mãng Khí Giới");
end

function exchange_lingpai_confirm_dlg(nItemIndex, szLingpai)
	local nJinglianshiCount = GetItemMagicLevel(nItemIndex, 1);
	local tbSay = {};
	tbSay[1] = format("<dec><npc>Xác nhận muốn dùng hồn thạch có chứa <color=red>%d<color> tinh lực đổi thành <color=red>%s<color>?", nJinglianshiCount, szLingpai);
	if (nJinglianshiCount > tbExchangeLingPai[szLingpai].nRequireJingLianShi) then
		tbSay[1] = format("%s<enter><color=red>Hồn thạch có số lượng tinh lực vượt quá số lượng để đổi <color=yellow>%s<color>, số cần thiết là<color=green>%d<color>, số lượng thừa sẽ trả lại, đại hiệp có muốn đổi không?<color>", tbSay[1], szLingpai, tbExchangeLingPai[szLingpai].nRequireJingLianShi);
	end
	tinsert(tbSay, format("Xác nhận/#exchange_lingpai_confirm(%d, '%s')",nItemIndex,szLingpai));
	
	tinsert(tbSay, "Để ta suy nghĩ kỹ lại xem/OnExit");
	CreateTaskSay(tbSay);
end

function exchange_lingpai_confirm(nItemIndex, szLingpai)
	if (IsMyItem(nItemIndex) ~= 1) then
		return 
	end
	if (PlayerFunLib:CheckFreeBagCell(1, "default") ~= 1) then
			return 0;
	end
	
	local nBind = GetItemBindState(nItemIndex);
	local nJinglianshiCount = GetItemMagicLevel(nItemIndex, 1);
	--20110419: modified by DinhHQ
	--Fix bug using 1 Soul Stone to buy 2 Lingpai
	if (nJinglianshiCount < tbExchangeLingPai[szLingpai].nRequireJingLianShi) then
		Talk(1, "", format("Xin hãy bỏ hồn thạch có chứa ít nhất <color=green>%d<color> tinh lực.",tbExchangeLingPai[szLingpai].nRequireJingLianShi));
		return
	end
	
	WriteLog(format("[%s]\t%s\tName:%s\tAccount:%s\t%s",format("Đổi %s",szLingpai),GetLocalDate("%Y-%m-%d %H:%M"),GetName(), GetAccount(),format("Dùng hồn thạch (%d) đổi thành %s",nJinglianshiCount,szLingpai)))
	
	if (RemoveItemByIndex(nItemIndex) ~= 1) then
		return
	end
	
	if (nJinglianshiCount > tbExchangeLingPai[szLingpai].nRequireJingLianShi) then
		tbAwardTemplet:GiveAwardByList({szName="Hồn Thạch", tbProp={6,1,2356,1,0,0}, tbParam={nJinglianshiCount-tbExchangeLingPai[szLingpai].nRequireJingLianShi,0,0,0,0,0}, nBindState=nBind}, format("Dùng hồn thạch (%d) đổi %s và trả lại hồn thạch có  %d tinh lực",nJinglianshiCount,szLingpai,nJinglianshiCount-tbExchangeLingPai[szLingpai].nRequireJingLianShi));
	end
		
	local tbLinPaiItem = clone(tbExchangeLingPai[szLingpai].tbItem);
	tbLinPaiItem.nBindState = nBind;
	tbAwardTemplet:GiveAwardByList(tbLinPaiItem, format("Dùng hồn thạch (%d) đổi thành %s",nJinglianshiCount,szLingpai));

	local szLog = format("%s\t%d",tbLinPaiItem.szName, tbExchangeLingPai[szLingpai].nRequireJingLianShi)
	
	_WritePlayerLog("Exchange Token", szLog)
end

function OnExit()
end
