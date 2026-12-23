-- 重铸白虎装备

Include("\\script\\misc\\eventsys\\type\\npc.lua")
Include("\\script\\lib\\log.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
IncludeLib("ITEM")
tbBaiHuRefineEquip = {}

tbBaiHuRefineList = 
{
	[1]= {szName="Bạch Hổ Hạng Liên", nStone = 1, nWidth = 2, nHeight = 1, },
	[2]= {szName="Bạch Hổ Khôi",   nStone = 1, nWidth = 2, nHeight = 2, },
	[3]= {szName="Bạch Hổ Thượng Giới", nStone = 1, nWidth = 1, nHeight = 1, },
	[4]= {szName="Bạch Hổ Hộ Uyển", nStone = 1, nWidth = 1, nHeight = 2, },
	[5]= {szName="Bạch Hổ Yêu Đái", nStone = 1, nWidth = 2, nHeight = 1, },
	[6]= {szName="Bạch Hổ Y",   nStone = 1, nWidth = 2, nHeight = 3, },
	[7]= {szName="Bạch Hổ Vũ Khí", nStone = 1, nWidth = 2, nHeight = 4, },
	[8]= {szName="Bạch Hổ Hài",   nStone = 1, nWidth = 2, nHeight = 2, },
	[9]= {szName="Bạch Hổ Bội",   nStone = 1, nWidth = 1, nHeight = 2, },
	[10]={szName="Bạch Hổ Hạ Giới", nStone = 1, nWidth = 1, nHeight = 1, },
}

BAIHU_IDX_START = 2285
BAIHU_IDX_END = 2514


tbRefineMaterial = {szName = "Bạch Hổ Trùng Luyện Ngọc", tbProp = {6,1,3187, -1},}

function tbBaiHuRefineEquip:ComposeGiveUI()
	
	local szTitle = format("  %-15s\t%s", "Trang Bị Bạch Hổ", " Bạch Hổ Trùng Luyện Ngọc")
	
	local strDesc = ""
	for i=1, getn(%tbBaiHuRefineList) do
		local pTmp = %tbBaiHuRefineList[i]
		strDesc = format("%s%-21s\t%d\n", strDesc, pTmp.szName, pTmp.nStone)	
	end
	
	g_GiveItemUI(szTitle, strDesc, {self.GiveUIOk, {self}}, nil, self.bAccessBindItem)
end

function tbBaiHuRefineEquip:GiveUIOk(nPutCount)	
	
	if nPutCount ~= 1 then
		Talk(1, "", "Chỉ cần đặt vào 1 món trang bị Bạch Hổ")
		return
	end
	
	local nItemIndex = GetGiveItemUnit(1)
	local nItemQuality = GetItemQuality(nItemIndex)
	if nItemQuality ~= 1 then
		Talk(1, "", "Trang bị ngươi đặt vào không phải là trang bị hoàng kim")
		return
	end
	local nGoldEquipIdx = GetGlodEqIndex(nItemIndex)
	if %BAIHU_IDX_START > nGoldEquipIdx or nGoldEquipIdx > %BAIHU_IDX_END  then
		Talk(1, "", "Trang bị ngươi đặt vào không phải là trang bị Bạch Hổ")
		return
	end
	--检查绑定状态
	local nBindState = GetItemBindState(nItemIndex)
	if nBindState ~= 0 then
		Talk(1, "", "Trang bị của ngươi đang trong trạng thái khóa, không thể trùng luyện.")
		return
	end
	
	--检查是否是破损装备
	local nG, _, _ = GetItemProp(nItemIndex)
	if nG == 7 then
		Talk(1, "", "Trang bị của ngươi đã bị hư hại không thể trùng luyện.")
		return
	end
	if ITEM_GetExpiredTime(nItemIndex) ~= 0 then
		Talk(1, "", "Không phải trang bị vĩnh viễn không thể tùng luyện")
		return
	end
	
	
	local nEquType = mod(nGoldEquipIdx - %BAIHU_IDX_START, 10) + 1
	
	local nWidth = %tbBaiHuRefineList[nEquType].nWidth
	local nHeight = %tbBaiHuRefineList[nEquType].nHeight
	
	if nWidth ~= 0 and nHeight ~= 0 and CountFreeRoomByWH(nWidth, nHeight, 1) < 1 then
		Say(format("Để bảo đảm tài sản của đại hiệp, xin hãy để trống %d %dx%d hành trang", 1, nWidth, nHeight))
		return
	end	

	local tbItem = 
	{
		szName = %tbRefineMaterial.szName, 
		tbProp = %tbRefineMaterial.tbProp, 
		nCount = %tbBaiHuRefineList[nEquType].nStone
	}
	local tbProp = tbItem.tbProp
	if CalcEquiproomItemCount(tbProp[1], tbProp[2], tbProp[3], tbProp[4]) < tbItem.nCount then
		Talk(1, "", format("<color=red>Tỉ lệ % ngươi đặt vào không đủ. <color>", tbItem.szName))
		return
	end
	
	if IsMyItem(nItemIndex) ~= 1 then
		return
	end
	RemoveItemByIndex(nItemIndex)
	if ConsumeEquiproomItem(tbItem.nCount, tbProp[1], tbProp[2], tbProp[3], tbProp[4]) ~= 1 then
		return
	end	

	tbAwardTemplet:Give({tbProp = {0, nGoldEquipIdx}, nQuality = 1}, 1, {self.szLogTitle})
end

function tbBaiHuRefineEquip:Dialog()
		
	local strDesc = "<npc>Lấy <color=yellow> cần trùng luyện trang bị Bạch Hổ<color> và số lượng<color=yellow> Bạch Hổ Trùng Luyện Ngọc tương ứng<color> đặt vào"
	
	strDesc = format("%s\n\t\t\t\t\t%-29s%s", strDesc, "Trang Bị Bạch Hổ", " Bạch Hổ Trùng Luyện Ngọc")
	for i=1, getn(%tbBaiHuRefineList) do
		local pTmp = %tbBaiHuRefineList[i]
		strDesc = format("%s\n\t\t\t<color=yellow>%-34s<color=red>%d<color>", strDesc, pTmp.szName, pTmp.nStone)
	end
	local tbOpt = {}
	tinsert(tbOpt, {"Trùng luyện trang bị Bạch Hổ", self.ComposeGiveUI, {self}})
	tinsert(tbOpt, {"Hủy bỏ "})
	CreateNewSayEx(strDesc, tbOpt);
end

--Tạm đóng tính năng chế tạo Bạch Hổ - Modified By DinhHQ - 20120511
--pEventType:Reg("Thợ rèn thần bí", "Ta muốn nhờ ông trùng luyện trang bị Bạch Hổ", tbBaiHuRefineEquip.Dialog, {tbBaiHuRefineEquip})