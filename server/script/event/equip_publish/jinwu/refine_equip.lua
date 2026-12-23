-- 重铸金乌装备
Include("\\script\\lib\\composeex.lua")
Include("\\script\\misc\\eventsys\\type\\npc.lua")
Include("\\script\\lib\\log.lua")
Include("\\script\\event\\equip_publish\\jinwu\\equiptable.lua")


tbJinWuRefineEquip = tbActivityCompose:new()

tbJinWuRefineList = 
{
	[1]= {szName="Kim Ô Hạng Liên", nStone = 1, nWidth = 2, nHeight = 1, nFreeItemCellLimit = 1},
	[2]= {szName="Kim Ô Khôi",   nStone = 2, nWidth = 2, nHeight = 2, nFreeItemCellLimit = 1},
	[3]= {szName="Kim Ô Thượng Giới Chỉ", nStone = 2, nWidth = 1, nHeight = 1, nFreeItemCellLimit = 1},
	[4]= {szName="Kim Ô Hộ Uyển", nStone = 1, nWidth = 1, nHeight = 2, nFreeItemCellLimit = 1},
	[5]= {szName="Kim Ô Yêu Đái", nStone = 2, nWidth = 2, nHeight = 1, nFreeItemCellLimit = 1},
	[6]= {szName="Kim Ô Y Phục",   nStone = 3, nWidth = 2, nHeight = 3, nFreeItemCellLimit = 1},
	[7]= {szName="Kim Ô Vũ Khí", nStone = 4, nWidth = 2, nHeight = 4, nFreeItemCellLimit = 1},
	[8]= {szName="Kim Ô Hài",   nStone = 3, nWidth = 2, nHeight = 2, nFreeItemCellLimit = 1},
	[9]= {szName="Kim Ô Bội",   nStone = 3, nWidth = 1, nHeight = 2, nFreeItemCellLimit = 1},
	[10]={szName="Kim Ô Hạ Giới Chỉ", nStone = 2, nWidth = 1, nHeight = 1, nFreeItemCellLimit = 1},
}

function tbJinWuRefineEquip:ComposeGiveUI()
	
	local szTitle = format("  %-15s\t%s", "Trang bị Kim Ô", "Kim Ô Trùng Luyện Ngọc")
	local strDesc = format("   %-21s\t%d", "Kim Ô Khôi", 2)
	strDesc = strDesc..format("\n   %-21s\t%d", "Kim Ô Y Phục", 3)
	strDesc = strDesc..format("\n   %-21s\t%d", "Kim Ô Hài", 3)
	strDesc = strDesc..format("\n   %-21s\t%d", "Kim Ô Yêu Đái", 2)
	strDesc = strDesc..format("\n   %-21s\t%d", "Kim Ô Hộ Uyển", 1)
	strDesc = strDesc..format("\n   %-21s\t%d", "Kim Ô Ngọc Bội", 3)
	strDesc = strDesc..format("\n   %-21s\t%d", "Kim Ô Hạng Liên", 1)
	strDesc = strDesc..format("\n   %-21s\t%d", "Kim Ô Giới Chỉ", 2)
	strDesc = strDesc..format("\n   %-21s\t%d", "Kim Ô Vũ Khí", 4)
	
	g_GiveItemUI(szTitle, strDesc, {self.GiveUIOk, {self}}, nil, self.bAccessBindItem)
end

function tbJinWuRefineEquip:Compose(nComposeCount)
	
	nComposeCount = nComposeCount or 1
	
	if type(self.tbFormula.pLimitFun) == "function" then
		if self.tbFormula:pLimitFun(nComposeCount) ~= 1 then
			return 0
		end
	end
	
	-- 取得金乌重练石的数量
  local tbRoomItems =  self:GetRoomItems(self.nRoomType) --  每次都重新获取，以防止有变化	
	local tbGoldEquip = nil
	local nEquType = 0		-- 武器类别
	local nEqIndex = 0
	for i = 1, getn(tbRoomItems) do 
		nItemQuality = GetItemQuality(tbRoomItems[i])
		--检查物品品质
		if nItemQuality == 1 then
			nEqIndex = GetGlodEqIndex(tbRoomItems[i])
			if nEqIndex >= 2055 and nEqIndex <= 2284 then -- 金乌装备
				--检查绑定状态
				local nBindState = GetItemBindState(tbRoomItems[i])
				if nBindState ~= 0 then
					Say("Trang bị của ngươi đang trong trạng thái khóa, không thể trùng luyện.")
					return 0
				end
				
				--检查是否是破损装备
				local nG, _, _ = GetItemProp(tbRoomItems[i])
				if nG == 7 then
					Say("Trang bị của ngươi đã bị hư hại không thể trùng luyện.")
					return 0
				end
				
				nEquType = mod(nEqIndex - 2055, 10) + 1
				tbGoldEquip = {0, nEqIndex}
				break
			end
		end	
	end
	
	if tbGoldEquip == nil then
		Say("Ngươi chưa đặt trang bị Kim Ô nào vào đây cả.")
		return 0	
	end
		
	local nFreeItemCellLimit = tbJinWuRefineList[nEquType].nFreeItemCellLimit or 1
	
	nFreeItemCellLimit = ceil(nFreeItemCellLimit * nComposeCount)
	
	if tbJinWuRefineList[nEquType].nWidth ~= 0 and tbJinWuRefineList[nEquType].nHeight ~= 0 and CountFreeRoomByWH(tbJinWuRefineList[nEquType].nWidth, tbJinWuRefineList[nEquType].nHeight, nFreeItemCellLimit) < nFreeItemCellLimit then
		Say(format("Để bảo đảm tài sản của đại hiệp, xin hãy để trống %d %dx%d hành trang", nFreeItemCellLimit, tbJinWuRefineList[nEquType].nWidth, tbJinWuRefineList[nEquType].nHeight))
		return 0
	end	

  local tbItem = {szName = "Ngọc Trùng Luyện Kim Ô", tbProp = {6,1,3005,1,0,0}, nCount = tbJinWuRefineList[nEquType].nStone} 
  local nCount = self:CalcItemCount(tbRoomItems, tbItem)
  if nCount < tbJinWuRefineList[nEquType].nStone then
		local szMsg = self.tbFormula.szFailMsg or "<color=red>Kim Ô Trùng Luyện Ngọc mà ngươi đặt vào không đủ. <color>"
		Talk(1, "", szMsg)
		return 0;
  end
	
	local nIdx = floor((nEqIndex - 2055)/10) + 1
	local tbProduct = tbEquip_jinwu[nEquType][nIdx]
	local tbMaterial = {{szName = tbProduct.szName, tbProp = tbGoldEquip, nCount = 1}, tbItem}

	if self:ConsumeMaterial(tbMaterial, nComposeCount, self.szLogTitle) ~= 1 then
		--Say("制作失败，部分物品丢失。",0)
		Msg2Player("Chế tạo thất bại, mất đi một số nguyên liệu.")
		return 0;
	end
	

	tbAwardTemplet:GiveAwardByList(tbProduct, self.szLogTitle, nComposeCount)
	
	if type(self.tbFormula.pProductFun) == "function" then
		self.tbFormula:pProductFun(nComposeCount)
	end
	return 1;
end

function refine_jinwu()
		
	local strDesc = "<npc>Lấy <color=yellow>trang bị Kim Ô <color> muốn trùng luyện  và số lượng <color=yellow> Kim Ô Trùng Luyện Ngọc<color> tương ứng đặt vào phía dưới"
	strDesc = strDesc..format("\n\t\t\t\t\t%-29s%s", "Trang bị Kim Ô", "Kim Ô Trùng Luyện Ngọc")
	strDesc = strDesc..format("\n\t\t\t<color=yellow>%-34s<color=red>%d<color>", "Kim Ô Khôi", 2)
	strDesc = strDesc..format("\n\t\t\t<color=yellow>%-34s<color=red>%d<color>", "Kim Ô Y Phục", 3)
	strDesc = strDesc..format("\n\t\t\t<color=yellow>%-34s<color=red>%d<color>", "Kim Ô Hài", 3)
	strDesc = strDesc..format("\n\t\t\t<color=yellow>%-34s<color=red>%d<color>", "Kim Ô Yêu Đái", 2)
	strDesc = strDesc..format("\n\t\t\t<color=yellow>%-34s<color=red>%d<color>", "Kim Ô Hộ Uyển", 1)
	strDesc = strDesc..format("\n\t\t\t<color=yellow>%-34s<color=red>%d<color>", "Kim Ô Ngọc Bội", 3)
	strDesc = strDesc..format("\n\t\t\t<color=yellow>%-34s<color=red>%d<color>", "Kim Ô Hạng Liên", 1)
	strDesc = strDesc..format("\n\t\t\t<color=yellow>%-34s<color=red>%d<color>", "Kim Ô Giới Chỉ", 2)
	strDesc = strDesc..format("\n\t\t\t<color=yellow>%-34s<color=red>%d<color>", "Kim Ô Vũ Khí", 4)
	local tbOpt = {}
	local tbMate =	{
			tbMaterial = 
			{
				{szName = "Trang bị Kim Ô", tbProp = {0, {2055,2084}}, nQuality = 1 },
				{szName = "Ngọc Trùng Luyện Kim Ô", tbProp = {6,1,3005,1,0,0},},
			},
			tbProduct = {szName="Trang bị Kim Ô", tbProp={0, {2055,2084}}},
		}
	local p = tbJinWuRefineEquip:new(tbMate, "JinWuRefineEquip", INVENTORY_ROOM.room_giveitem)
	tinsert(tbOpt, {"Trùng luyện trang bị Kim Ô", p.ComposeGiveUI, {p}})
	tinsert(tbOpt, {"Hủy bỏ "})
	CreateNewSayEx(strDesc, tbOpt);
end
