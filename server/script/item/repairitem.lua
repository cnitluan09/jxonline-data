-- 装备维修

IncludeLib( "ITEM" );
Include( "\\script\\item\\itemvalue\\magicattriblevel.lua" );

-- 临时任务变量ID: 101~110
TTID_ItemIndex 	= 101;
TTID_OrgMaxDur 	= 102;
TTID_CurMaxDur 	= 103;
-- TTID_CurDur 	= 104;
TTID_LostDur 	= 105;
TTID_CheapPrice	= 106;
TTID_CostlyPrice= 107;

-- 可镶嵌装备维修费用表
ENCHASABLE_EQUIP_PRICE =
{
	{ 50, 110, 180, 260, 350, 450, 560, 680, 810, 950 },			-- 明1位置10级魔法属性的费用值
	{ 100, 220, 360, 520, 700, 900, 1120, 1360, 1620, 1900 },		-- 暗1位置10级魔法属性的费用值
	{ 50, 110, 180, 260, 350, 450, 560, 680, 810, 950 },			-- 明2位置10级魔法属性的费用值
	{ 50, 110, 180, 260, 350, 450, 560, 680, 810, 950 },			-- 暗2位置10级魔法属性的费用值
	{ 50, 110, 180, 260, 350, 450, 560, 680, 810, 950 },			-- 明3位置10级魔法属性的费用值
	{ 50, 110, 180, 260, 350, 450, 560, 680, 810, 950 },			-- 暗3位置10级魔法属性的费用值
}

-- RPGE_RESTORMAX = 25;
function repair_goldequip(nItemIndex, nGenre, nQuality, nDetailType, nParticularType, nOrgMaxDur, nCurMaxDur, nCurDur, nEquipPrice)
	-- 不是黄金装备，不在脚本中处理(由程序处理)
	if (nQuality ~= 1 and nQuality ~= 4) then
		return -1;
	end
	
	szAboutMsg = get_repair_qualityname(nQuality).."Hướng dẫn sửa chữa trang bị.../RePairGE_About";

	if (nQuality == 4 and GetPlatinaLevel(nItemIndex) >= 6) then
		Say("Chủ tiệm: Tại tiệm của ta đây không thể sửa trang bị bạch kim +6 trở lên", 0);
		return 1
	end
	-- 不需维修
	nFixDur = nCurMaxDur - nCurDur;
	if (nFixDur <= 0) and (nCurMaxDur == nOrgMaxDur) then
		Say("Chủ tiệm: Trang bị "..get_repair_qualityname(nQuality).." này tạm thời không cần sửa. Muốn sửa chửa "..get_repair_qualityname(nQuality).." thế nào", 2, szAboutMsg, "Đã biết rồi/RepairGE_Cancel")
		return 1;
	end;
	
	SetTaskTemp(TTID_ItemIndex, nItemIndex);
	SetTaskTemp(TTID_OrgMaxDur, nOrgMaxDur);
	SetTaskTemp(TTID_CurMaxDur, nCurMaxDur);
	-- SetTaskTemp(TTID_CurDur, nCurDur);

	-- 简单维修要下调的耐久度上限点数(至少一点)
	nLostDur = floor(nFixDur / 10);
	if (nLostDur < 1) then
		nLostDur = 1;
	end
	
	--nCheapPrice =  nFixDur * 10000; -- 一点一万两 (nFixDur - nLostDur)
	--nCostlyPrice = nFixDur * 30000; -- -- 一点三万两
	
	-- 黄金装备修理价格公式调整为：100*(装备等级^2)/每点耐久度
	-- 越南版本的修理价格降10倍
	nItemLevel = GetItemLevel(nItemIndex);
	nCheapPrice = 10 * nItemLevel * nItemLevel * nFixDur;
	nCostlyPrice = nCheapPrice * 3; -- 简修的三倍

	SetTaskTemp(TTID_LostDur, nLostDur);
	SetTaskTemp(TTID_CheapPrice, nCheapPrice);
	SetTaskTemp(TTID_CostlyPrice, nCostlyPrice);

	-- 以万两作显示单位
	_nCheapW = floor(nCheapPrice / 10000);
	_nCheap = mod(nCheapPrice, 10000);
	_nCostlyW = floor(nCostlyPrice / 10000);
	_nCostly = mod(nCostlyPrice, 10000);
	
	szFixMsg = 
	{
		"Sửa đơn giản [".._nCheapW.." vạn".._nCheap.." lượng, độ bền lớn nhất giảm xuống"..nLostDur.."điểm]/RePairGE_Cheap", -- 1	
		"Sửa kỹ [".._nCostlyW.." vạn".._nCostly.." lượng]/RePairGE_Costly",  -- 2
		"Sử dụng Thủy Tinh sửa chữa có độ bền lớn nhất/RepairGE_ReStoreMax", --3
		"Sử dụng Tu Phục Thần Du sửa chữa độ bền tối đa/RepairGE_ReStoreMax_Oil", --4
	}
	szCancelMsg = "Tạm thời không sửa/RepairGE_Cancel";
	
	szSayMsg = 
	{
		"Chủ tiệm:  "..get_repair_qualityname(nQuality).."trang bị này là báu vật võ lâm, sửa chữa không dễ dàng, đại hiệp muốn sửa đơn giản hãy là sửa kỹ?",	
		"Chủ tiệm: Độ bền "..get_repair_qualityname(nQuality).." trên trang bị đại hiệp đã bị hao mòn, có muốn sửa không?",		
	}
	
	--print("黄金包装备维修(FixDur, CurMaxDur, OrgMaxDur): "..nFixDur..","..nCurMaxDur..","..nOrgMaxDur);
	if (nFixDur > 0) and (nCurMaxDur == nOrgMaxDur) then
		-- 只能修耐久度
		--print("只能修耐久度");
		Say(szSayMsg[1], 4, szFixMsg[1], szFixMsg[2], szAboutMsg, szCancelMsg)
	elseif (nFixDur <= 0) and (nCurMaxDur < nOrgMaxDur) then
		-- 只能修耐久度上限
		--print("只能修耐久度上限");
		Say(szSayMsg[2], 4, szFixMsg[3], szFixMsg[4], szAboutMsg, szCancelMsg)
	else
		-- 修精修、简修、上限
		--print("修精修、简修、上限");
		Say(szSayMsg[1], 6, szFixMsg[1], szFixMsg[2], szFixMsg[3], szFixMsg[4],szAboutMsg, szCancelMsg)
	end
	
	return 1;
end;

-- 精修 - 不掉耐久度上限
function RePairGE_Costly()
	nCostlyPrice = GetTaskTemp(TTID_CostlyPrice);
	nItemIndex = GetTaskTemp(TTID_ItemIndex);
	nCurMaxDur = GetTaskTemp(TTID_CurMaxDur);
	if (GetCash() >= nCostlyPrice) then
		Pay(nCostlyPrice)
		-- Msg2Player("修复装备！")
		SetCurDurability(nItemIndex, nCurMaxDur);
		WriteLog(date("%H%M%S")..":"..GetAccount().."("..GetName()..") sử dụng ("..nCostlyPrice..") lượng bạc, sửa kỹ  "..get_repair_qualityname(nQuality).."trang bị(ItemGenTime:"..GetItemGenTime(nItemIndex).." CurDur:"..nCurMaxDur..")");
	else
		-- 以万两作显示单位
		_nCostlyW = floor(nCostlyPrice / 10000);
		_nCostly = mod(nCostlyPrice, 10000);
		Talk(1,"","Ông chủ: Sửa chữa cần".._nCostlyW.." vạn".._nCostly.." lượng, ngân lượng trên người bạn không đủ!")
	end

end;

-- 简修 - 掉耐久度上限
function RePairGE_Cheap()
	nCheapPrice = GetTaskTemp(TTID_CheapPrice);
	nItemIndex = GetTaskTemp(TTID_ItemIndex);
	nCurMaxDur = GetTaskTemp(TTID_CurMaxDur);
	nLostDur = GetTaskTemp(TTID_LostDur);
	
	if (GetCash() >= nCheapPrice) then
		Pay(nCheapPrice)
		-- Msg2Player("修复装备！")
		
		-- 修复后的最大上限
		nFixMaxDur = nCurMaxDur - nLostDur;
		SetMaxDurability(nItemIndex, nFixMaxDur);
		SetCurDurability(nItemIndex, nFixMaxDur);
		
		WriteLog(date("%H%M%S")..":"..GetAccount().."("..GetName()..") sử dụng ("..nCheapPrice..") lượng bạc, sửa đơn giản "..get_repair_qualityname(nQuality).."trang bị(ItemGenTime:"..GetItemGenTime(nItemIndex).." CurDur:"..nFixMaxDur..") , độ bền lớn nhất giảm xuống, "..nLostDur.."điểm");
		
	else
		-- 以万两作显示单位
		_nCheapW = floor(nCheapPrice / 10000);
		_nCheap = mod(nCheapPrice, 10000);
		Talk(1,"","Ông chủ: Phí sửa chữa cần [".._nCheapW.." vạn".._nCheap.." lượng]trên người bạn mang không đủ ngân lượng!")
	end
end;

-- 修复上限
function RepairGE_ReStoreMax()
	nItemIndex = GetTaskTemp(TTID_ItemIndex);
	nOrgMaxDur = GetTaskTemp(TTID_OrgMaxDur);
	nCurMaxDur = GetTaskTemp(TTID_CurMaxDur);
	-- if (nCurMaxDur > nOrgMaxDur) then
	--	WriteLog(GetLoop()..date("%m%d-%H:%M").."黄金装备耐久度上限有错!")
	--	return -1;
	-- end
	
	if (nCurMaxDur == nOrgMaxDur) then
		Talk(1, "", "Bộ trang bị này tạm thời không cần sửa!")
		return 1;
	end
	
	j238 = GetItemCountEx(238)
	j239 = GetItemCountEx(239)
	j240 = GetItemCountEx(240)

	-- 扣技能宝石(水晶)
	if (j238 > 0) then
		DelItemEx(238)
	elseif (j239 > 0) then
		DelItemEx(239)
	elseif (j240 > 0) then
		DelItemEx(240)
	else
		Talk(1,"","Khách quan không có Thủy Tinh")
		return -1;
	end

	-- 加耐久度上限
	nAddMaxDur = 25; -- 一颗水晶，加25点上限
	nDelta = nOrgMaxDur - nCurMaxDur;
	if (nDelta < nAddMaxDur) then
		nAddMaxDur = nDelta;
	end
	
	SetMaxDurability(nItemIndex, nCurMaxDur + nAddMaxDur);
	WriteLog(date("%H%M%S")..":"..GetAccount().."("..GetName()..") sử dụng 1 viên thủy tinh,  "..get_repair_qualityname(nQuality).."trang bị(ItemGenTime:"..GetItemGenTime(nItemIndex).." CurDur:"..GetCurDurability(nItemIndex)..") độ bền lớn nhất tăng lên"..nAddMaxDur.."điểm");
	Msg2Player("Bạn sử dụng một viên Thủy Tinh, độ bền lớn nhất trên trang bị đã tăng lên."..nAddMaxDur.."điểm");
end;

function RepairGE_ReStoreMax_Oil()
	nItemIndex = GetTaskTemp(TTID_ItemIndex);
	nOrgMaxDur = GetTaskTemp(TTID_OrgMaxDur);
	nCurMaxDur = GetTaskTemp(TTID_CurMaxDur);
	-- if (nCurMaxDur > nOrgMaxDur) then
	--	WriteLog(GetLoop()..date("%m%d-%H:%M").."黄金装备耐久度上限有错!")
	--	return -1;
	-- end
	
	if (nCurMaxDur == nOrgMaxDur) then
		Talk(1, "", "Bộ trang bị này tạm thời không cần sửa!")
		return 1;
	end
	
	local nBindState = GetItemBindState(nItemIndex);
	if (nBindState == 0) then
		Talk(1, "", "Chủ tiệm: <color=yellow> Tu Phục Thần Du<color> chỉ có thể sửa chữa<color=red> trang bị ở trạng thái khóa <color>")
		return 1;
	end
	
	local nOilCount = CalcEquiproomItemCount(6, 1, 2565, -1);

	-- 扣技能宝石(水晶)
	if (nOilCount > 0) then
		ConsumeEquiproomItem(1, 6, 1, 2565, -1);
	else
		Talk(1,"","Chủ tiệm: Ngươi không mang theo Tu Phục Thần Du")
		return -1;
	end

	-- 加耐久度上限
	nAddMaxDur = 25; -- 一颗水晶，加25点上限
	nDelta = nOrgMaxDur - nCurMaxDur;
	if (nDelta < nAddMaxDur) then
		nAddMaxDur = nDelta;
	end
	
	SetMaxDurability(nItemIndex, nCurMaxDur + nAddMaxDur);
	WriteLog(date("%H%M%S")..":"..GetAccount().."("..GetName()..")Sử dụng 1 cái Tu Phục Thần Du"..get_repair_qualityname(nQuality).."trang bị(ItemGenTime:"..GetItemGenTime(nItemIndex).." CurDur:"..GetCurDurability(nItemIndex)..") độ bền lớn nhất tăng lên"..nAddMaxDur.."điểm");
	Msg2Player("Ngươi đã sử dụng một cái Tu Phục Thần Du, độ bền tối đa của trang bị đã được tăng lên"..nAddMaxDur.."điểm");
end;

-- 取消
function RepairGE_Cancel()
end;

-- 关于黄金装备的修理
function RePairGE_About()
	_szInfo = 
	{
		"<color=green>Sửa đơn giản:<color> giá rẽ hơn, sau khi sửa chữa độ bền trang bị lớn nhất sẽ giảm xuống<enter>",	
		"<color=green>Sửa kỹ:<color> giá cao hơn, sau khi sửa chữa độ bền lớn nhất trang không bị giảm xuống<enter>",		
		"<color=green>Khôi phục giới hạn độ bền: <color>Sử dụng thủy tinh để khôi phục lại giới hạn "..get_repair_qualityname(nQuality).."độ bền trên trang bị.",
		" <enter>Tu Phục Thần Du chỉ có thể sửa chữa trang bị khóa",
	}
	szInfo = _szInfo[1].._szInfo[2].._szInfo[3].._szInfo[4];

	Talk(1, "", szInfo)
end;

-- 关于黄金装备磨损上限的修复
--function RePairGE_AboutRestorMax()
--	Talk(1, "", "使用<color=red>水晶<color>可以修复黄金装备的部分耐久度上限")
--end;

-----------------------------------------------------------------------------
-- 计算装备维修价格 --
-- 返回值：-1 表示出错; >=0 表示修理所需的银两数
function get_repair_price(nItemIndex, nGenre, nQuality, nDetailType, nParticularType, nOrgMaxDur, nCurMaxDur, nCurDur, nEquipPrice, nPriceScale, nMagicScale, nSumMagic)
	if( nCurMaxDur <= 0 or nCurMaxDur <= nCurDur ) then
		return 0;
	end
	local nRepairPrice = 0;
	if( nQuality == 0 ) then		-- 普通装备（蓝/白色装备）
		nRepairPrice = nEquipPrice * nPriceScale / 100 * ( nCurMaxDur - nCurDur ) / nCurMaxDur * ( nMagicScale + nSumMagic ) / nMagicScale;
	elseif( nQuality == 2 ) then	-- 可镶嵌装备（紫色装备）
		local arynMagLvl = GetItemAllParams( nItemIndex );
		local nItemVer = ITEM_GetItemVersion( nItemIndex );
		for i = 1, 6 do
			if( arynMagLvl[i] == 0 ) then
				break;
			elseif( arynMagLvl[i] < 0 or arynMagLvl[i] == 65535 ) then					-- MagicLevel传到客户端是用WORD传输的，(WORD)(-1) == 65535
				nRepairPrice = nRepairPrice + ENCHASABLE_EQUIP_PRICE[i][4];				-- 空孔按4级魔法等级属性计算
			else
				local nCurMagLvl = getMagAttrLvlLevel( nItemVer, arynMagLvl[i] );
				nRepairPrice = nRepairPrice + ENCHASABLE_EQUIP_PRICE[i][nCurMagLvl];	-- 按魔法等级属性计算
			end			
		end
		nRepairPrice = nRepairPrice * ( nCurMaxDur - nCurDur )
	end
	return nRepairPrice;
end;

-- 维修装备 --
-- 返回值：-1  表示出错，= 0 表示数据未被修改(不同步客户端); >0 表示成功(通知客户端)
function repair_equip(nItemIndex, nGenre, nQuality, nDetailType, nParticularType, nOrgMaxDur, nCurMaxDur, nCurDur, nEquipPrice)
	-- SetMaxDurability(nItemIndex, 10);
	-- SetCurDurability(nItemIndex, 10);
	return -1;
end;

function get_repair_qualityname(nQ)
	if (nQ == 1) then
		return "Hoàng Kim";
	elseif (nQ == 4) then
		return "Bạch Kim";
	else
		return "";
	end;
end;