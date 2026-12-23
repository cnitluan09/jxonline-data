Include("\\script\\lib\\composeex.lua")
Include("\\script\\misc\\eventsys\\type\\npc.lua")
Include("\\script\\event\\equip_publish\\jinwu\\equiptable.lua")
Include("\\script\\event\\equip_publish\\jinwu\\zimang_name.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\VngTransLog.lua")
tbItem2Jinwu = tbActivityCompose:new()

function tbItem2Jinwu:GetSuccessRate()
	local tbAdditive = self.tbFormula.tbAdditive
	local tbRoomItems = self:GetRoomItems(self.nRoomType)
	
	-- 获取成功率
	local nSuccessRate = 0	
	for k, v in tbAdditive do
		local nCount = self:CalcItemCount(tbRoomItems, v)	
		local nSR = nCount * v.nSuccessRate
		if nSR > v.nMaxSuccessRate then
			nSR = v.nMaxSuccessRate
		end
		nSuccessRate = nSuccessRate + nSR;				
	end
	return nSuccessRate
end

function tbItem2Jinwu:Compose(nComposeCount, nProductId)
	local tbMaterial	= self.tbFormula.tbMaterial
	local tbProduct		= self.tbFormula.tbProduct[nProductId]
	local tbAdditive = self.tbFormula.tbAdditive
	if not tbProduct then
		return 
	end
	
	nComposeCount = nComposeCount or 1
	
	if type(self.tbFormula.pLimitFun) == "function" then
		if self.tbFormula:pLimitFun(nComposeCount) ~= 1 then
			return 0
		end
	end
	
	-- 检查背包空间
	local nFreeItemCellLimit = self.tbFormula.nFreeItemCellLimit or 1
	nFreeItemCellLimit = ceil(nFreeItemCellLimit * nComposeCount)
	if self.tbFormula.nWidth ~= 0 and self.tbFormula.nHeight ~= 0 and CountFreeRoomByWH(self.tbFormula.nWidth, self.tbFormula.nHeight, nFreeItemCellLimit) < nFreeItemCellLimit then
		Say(format("Để bảo đảm tài sản của đại hiệp, xin hãy để trống %d %dx%d hành trang", nFreeItemCellLimit, self.tbFormula.nWidth, self.tbFormula.nHeight))
		return 0
	end
	
	-- 计算成功率
	local nSuccessRate = self:GetSuccessRate()	
	
	-- 检查材料是否充足
	local tbMaterialEx = {{szName = tbAdditive[1].szName, tbProp = tbAdditive[1].tbProp, nCount = 1},}
	if self:CheckMaterial(tbMaterial, nComposeCount) ~=1 or 
			self:CheckMaterial(tbMaterialEx, nComposeCount) ~= 1	then
		local szMsg = self.tbFormula.szFailMsg or "<color=red>Đại hiệp mang nguyên liệu không đủ rồi!<color>"
		Talk(1, "", szMsg)
		print("CheckMaterial value ~= 1")
		return 0;
	end	
	
	--thay Tử Mãng Thạch = trang bị Tử Mãng
	local nMatId = tbProduct.tbProp[2] - 230
	local strZimangName = %tbZimang_Name[nMatId]
	if not strZimangName then
		return 0
	end
	local tbVnMaterial = {{szName = strZimangName, tbProp={0, nMatId}, nCount = 1},}
	
	if self:CheckMaterial(tbVnMaterial, nComposeCount) ~=1 then
		local szMsg = format("<color=red>Chế tạo <color=yellow>%s<color=red> cần có <color=yellow>%s<color=red> để làm nguyên liệu!<color>", tbProduct.szName, strZimangName)
		Talk(1, "", szMsg)
		return 0;
	end
	
	-- 组合合成必须消耗的物品
	local tbBMaterial = self.tbFormula.tbBMaterial
	local tbRoomItems =  self:GetRoomItems(self.nRoomType) --  每次都重新获取，以防止有变化
	local nMapCount = 0;
	tbMaterialEx = {}
	for i = 1, getn(tbAdditive) do
		local nn = self:CalcItemCount(tbRoomItems, tbAdditive[i])
		if nn * tbAdditive[i].nSuccessRate > tbAdditive[i].nMaxSuccessRate then
			nn = tbAdditive[i].nMaxSuccessRate / tbAdditive[i].nSuccessRate
		end 
		if i == 1 then
			nMapCount = nn
			if nn == 0 then
				local szMsg = self.tbFormula.szFailMsg or "<color=red>Đại hiệp mang nguyên liệu không đủ rồi!<color>"
				Talk(1, "", szMsg)
				print("CalcItemCount")
				return 0;			
			end
			nn = floor((nn+1)/2)
			nMapCount = nMapCount - nn 
		end
		
		if nn > 0 then
			local tbM = {szName = tbAdditive[i].szName, tbProp = tbAdditive[i].tbProp, nCount = nn}
			tinsert(tbMaterialEx, tbM)	
		end		
	end	
	
	-- 扣除合成必须消耗的物品
	if self:ConsumeMaterial(tbBMaterial, nComposeCount, self.szLogTitle) ~= 1 or 
			self:ConsumeMaterial(tbMaterialEx, nComposeCount, self.szLogTitle) ~= 1 then
		Msg2Player("Chế tạo thất bại, mất đi một số nguyên liệu.")
		return 0;
	end	
	
		-- 扣除合成成功后扣除的物品
	local tbMEx = self.tbFormula.tbAdditiveEx
	if tbMEx[1] then 
		tbMEx[1].nCount = nMapCount
	end
	
	self:ConsumeMaterial(tbMEx, nComposeCount, self.szLogTitle)

	if random(1, 100) > nSuccessRate then
		Msg2Player("Thật đáng tiếc chế tạo đã thất bại")
		%tbVngTransLog:Write("201110_CheTaoKimO/", 15, "CheTaoKimO", "N/A", 0)
		return 0
	end

	if self:ConsumeMaterial(tbVnMaterial, nComposeCount, self.szLogTitle) ~= 1 then
		Msg2Player("Chế tạo thất bại, mất đi một số nguyên liệu.")
		return 0;
	end

	if type(tbProduct) == "table" then
	--	tbAwardTemplet:GiveAwardByList(tbProduct, self.szLogTitle, nComposeCount)
		local tbTranslog = {strFolder = "201110_CheTaoKimO/", nPromID = 15, nResult = 1}
		tbAwardTemplet:Give(tbProduct, 1, {self.szLogTitle, "CheTaoKimO", tbTranslog})
	--	AddStatData("zimang_jx1hechengzongshu", 1)	--数据埋点第一期
	end

	return 1;
end

function tbItem2Jinwu:GiveUIOk(nComposeCount, nProductId, nCount)
	local tbMaterial	= self.tbFormula.tbMaterial
	local tbAdditive = self.tbFormula.tbAdditive
	
	--thay Tử Mãng Thạch = trang bị Tử Mãng
	local tbProduct		= self.tbFormula.tbProduct[nProductId]
	local nMatId = tbProduct.tbProp[2] - 230	
	local strZimangName = %tbZimang_Name[nMatId]
	if not strZimangName then
		return 0
	end
	local tbVnMaterial = {{tbProp={0, nMatId}, nCount = 1},}
	
	if self:CheckMaterial(tbVnMaterial, nComposeCount) ~=1 then
		local szMsg = format("<color=red>Chế tạo <color=yellow>%s<color=red> cần có <color=yellow>%s<color=red> để làm nguyên liệu!<color>", tbProduct.szName, strZimangName)
		Talk(1, "", szMsg)
		return 0;
	end
	
	-- 检查材料是否充足
	local tbMaterialEx = {{szName = tbAdditive[1].szName, tbProp = tbAdditive[1].tbProp, nCount = 1},}
	if self:CheckMaterial(tbMaterial, nComposeCount) ~=1 or 
			self:CheckMaterial(tbMaterialEx, nComposeCount) ~= 1	then
		local szMsg = self.tbFormula.szFailMsg or "<color=red>Đại hiệp mang nguyên liệu không đủ rồi!<color>"
		Talk(1, "", szMsg)
		print("GiveUIOk check material fail")
		return 0;
	end	
	
	local nSuccessRate = self:GetSuccessRate()
	local msg = "Hợp thành trang bị Kim Ô cần phải có 1 Kim Ô Kim Bài, 5 viên Thanh Câu Thạch, 4 viên Vân Lộc Thạch, 3 viên Thương Lang Thạch, 2 viên Huyền Viên Thạch, 1 Kim Ô Lệnh và 1 trang bị Tử Mãng tương ứng với môn phái và hệ tấn công chủ đạo của trang bị chế tạo, yêu cầu ít nhất cần phải có 1 Kim Ô Đồ Phổ tương ứng, 5000 vạn ngân lượng, và nguyên liệu làm tăng thêm tỉ lệ thành công nếu cần."
	local szMsg = format("%s, căn cứ theo nguyên liệu mà ngươi bỏ vào thì nhận được tỉ lệ thành công là %d%%, ngươi có muốn tiếp tục chế tạo không?", msg, nSuccessRate)
	local tbOpt = 
	{
		{"Tiếp tục chế tạo", self.Compose, {self, nComposeCount, nProductId}},
		{"Đặt vào lần nữa", self.ComposeGiveUI, {self, nComposeCount, nProductId}},
		{"Hủy bỏ "},
	}
	CreateNewSayEx(szMsg, tbOpt)
end

function tbItem2Jinwu:ComposeGiveUI(nComposeCount, nProductId)
	local tbMaterial = self.tbFormula.tbMaterial
	local tbProduct = self.tbFormula.tbProduct 
	
	local szTitle = self.tbFormula.szComposeTitle or format("Đổi %s", tbProduct.szName)
	local szContent = self:GetMaterialList(tbMaterial)
	
	szContent = gsub(szContent, "<color=?%w*>", "")
	
	szContent = gsub(szContent, "%((%d+)/(%d+)%)", "%2")
	
	g_GiveItemUI(szTitle, szContent, {self.GiveUIOk, {self, nComposeCount, nProductId}}, nil, self.bAccessBindItem)
end

function tbItem2Jinwu:SelectEquip(nId, nCount)
	
	local tbProduct = self.tbFormula.tbProduct
	local msg = "Hợp thành trang bị Kim Ô cần phải có 1 Kim Ô Kim Bài, 5 viên Thanh Câu Thạch, 4 viên Vân Lộc Thạch, 3 viên Thương Lang Thạch, 2 viên Huyền Viên Thạch, 1 Kim Ô Lệnh, và 1 trang bị Tử Mãng tương ứng với môn phái và hệ tấn công chủ đạo của trang bị chế tạo, yêu cầu ít nhất cần phải có 1 Kim Ô Đồ Phổ tương ứng, 5000 vạn ngân lượng, và nguyên liệu làm tăng thêm tỉ lệ thành công nếu cần."
	local szMsg = format("%s,lựa chọn một %s", msg, tbProduct.szName)
	local nProductCount = getn(tbProduct)
	local nEndId = nCount + nId - 1
	if nEndId > nProductCount then
		nEndId = nProductCount
	end
	local tbOpt = {}
	for i=nId, nEndId  do 
		tinsert(tbOpt, {%tbRepresentName[i], self.ComposeGiveUI, {self, 1, i}})
	end
	if nId >= nCount + 1  then
		tinsert(tbOpt, {"Trang trước", self.SelectEquip, {self, nId-nCount, nCount}})
	end
	if nEndId < nProductCount then
		tinsert(tbOpt, {"Trang kế ", self.SelectEquip, {self, nId+nCount, nCount}})
	end
	tinsert(tbOpt, {"Hủy bỏ "})
	CreateNewSayEx(szMsg, tbOpt)
end


tbCommonMaterial = 
{
	{szName="Kim Ô Kim Bài", tbProp={6, 1, 3001}, nCount = 1},
	{szName="Thanh Câu Thạch", tbProp={6, 1, 2710}, nCount = 5},
	{szName="Vân Lộc Thạch", tbProp={6, 1, 2711}, nCount = 4},
	{szName="Thương Lang Thạch", tbProp={6, 1, 2712}, nCount = 3},
	{szName="Huyền Viên Thạch", tbProp={6, 1, 2713}, nCount = 2},
	--{szName="Tử Mãng Thạch", tbProp={6, 1, 3000}, nCount = 1},
	{szName="Kim Ô Lệnh", tbProp={6, 1, 2349}, nCount = 1},	
	{szName=" lượng", nJxb=1, nCount = 50000000},	
}

tbBaseMaterial = 
{
	{szName="Kim Ô Kim Bài", tbProp={6, 1, 3001}, nCount = 1},
	{szName="Thanh Câu Thạch", tbProp={6, 1, 2710}, nCount = 5},
	{szName="Vân Lộc Thạch", tbProp={6, 1, 2711}, nCount = 4},
	{szName="Thương Lang Thạch", tbProp={6, 1, 2712}, nCount = 3},
	{szName="Huyền Viên Thạch", tbProp={6, 1, 2713}, nCount = 2},
	--{szName="Tử Mãng Thạch", tbProp={6, 1, 3000}, nCount = 1},
	{szName=" lượng", nJxb=1, nCount = 50000000},
}

tbFormulaList = 
{
	[1] = 
	{
		szName = "Kim Ô Hạng Liên",
		tbMaterial = tbCommonMaterial,
		tbAdditive = {{szName = "Đồ Phổ Kim Ô Hạng Liên", tbProp = {6,1,2987}, nSuccessRate = 10, nMaxSuccessRate = 80},
					{szName = "Kim Hoa Chi Bảo", tbProp = {6,1,3002}, nSuccessRate = 1, nMaxSuccessRate = 9},
					{szName = "Phỉ Thúy Chi Bảo", tbProp = {6,1,3003}, nSuccessRate = 2, nMaxSuccessRate = 18},
					{szName = "Phong Vân Chi Bảo", tbProp = {6,1,3004}, nSuccessRate = 5, nMaxSuccessRate = 45},
			},
		tbBMaterial = tbBaseMaterial,
		tbAdditiveEx = {{szName = "Đồ Phổ Kim Ô Hạng Liên", tbProp = {6,1,2987}, nCount = 1},
				  {szName="Kim Ô Lệnh", tbProp={6, 1, 2349}, nCount = 1},			
		},				
		nWidth = 2,
		nHeight = 1,
		nFreeItemCellLimit = 1,
	},
	[2] = 
	{				
		szName = "Kim Ô Khôi",
		tbMaterial = tbCommonMaterial,
		tbAdditive = {{szName = "Đồ Phổ Kim Ô Khôi", tbProp = {6,1,2982}, nSuccessRate = 10, nMaxSuccessRate = 80},			
					{szName = "Kim Hoa Chi Bảo", tbProp = {6,1,3002}, nSuccessRate = 1, nMaxSuccessRate = 9},
					{szName = "Phỉ Thúy Chi Bảo", tbProp = {6,1,3003}, nSuccessRate = 2, nMaxSuccessRate = 18},
					{szName = "Phong Vân Chi Bảo", tbProp = {6,1,3004}, nSuccessRate = 5, nMaxSuccessRate = 45},
				},
		tbBMaterial = tbBaseMaterial,
		tbAdditiveEx = {{szName = "Đồ Phổ Kim Ô Khôi", tbProp = {6,1,2982}, nCount = 1},
				  {szName="Kim Ô Lệnh", tbProp={6, 1, 2349}, nCount = 1},			
		},				
		
		nWidth = 2,
		nHeight = 2,
		nFreeItemCellLimit = 1,		
	},
	[3] = 
	{
		szName = "Kim Ô Thượng Giới Chỉ",
		tbMaterial = tbCommonMaterial,
		tbAdditive = {{szName = "Đồ Phổ Kim Ô Thượng Giới", tbProp = {6,1,2989}, nSuccessRate = 10, nMaxSuccessRate = 80},			
					{szName = "Kim Hoa Chi Bảo", tbProp = {6,1,3002}, nSuccessRate = 1, nMaxSuccessRate = 9},
					{szName = "Phỉ Thúy Chi Bảo", tbProp = {6,1,3003}, nSuccessRate = 2, nMaxSuccessRate = 18},
					{szName = "Phong Vân Chi Bảo", tbProp = {6,1,3004}, nSuccessRate = 5, nMaxSuccessRate = 45},
				},
		tbBMaterial = tbBaseMaterial,
		tbAdditiveEx = {{szName = "Đồ Phổ Kim Ô Thượng Giới", tbProp = {6,1,2989}, nCount = 1},
				  {szName="Kim Ô Lệnh", tbProp={6, 1, 2349}, nCount = 1},			
		},				
		
		nWidth = 1,
		nHeight = 1,
		nFreeItemCellLimit = 1,
	},
	[4] = 
	{
		szName = "Kim Ô Hộ Uyển",
		tbMaterial = tbCommonMaterial,
		tbAdditive = {{szName = "Đồ Phổ Kim Ô Hộ Uyển", tbProp = {6,1,2986}, nSuccessRate = 10, nMaxSuccessRate = 80},			
					{szName = "Kim Hoa Chi Bảo", tbProp = {6,1,3002}, nSuccessRate = 1, nMaxSuccessRate = 9},
					{szName = "Phỉ Thúy Chi Bảo", tbProp = {6,1,3003}, nSuccessRate = 2, nMaxSuccessRate = 18},
					{szName = "Phong Vân Chi Bảo", tbProp = {6,1,3004}, nSuccessRate = 5, nMaxSuccessRate = 45},
				},
		tbBMaterial = tbBaseMaterial,
		tbAdditiveEx = {{szName = "Đồ Phổ Kim Ô Hộ Uyển", tbProp = {6,1,2986}, nCount = 1},
				  {szName="Kim Ô Lệnh", tbProp={6, 1, 2349}, nCount = 1},			
		},				
		
		nWidth = 1,
		nHeight = 2,
		nFreeItemCellLimit = 1,
	},
	[5] = 
	{
		szName = "Kim Ô Yêu Đái",
		tbMaterial = tbCommonMaterial,
		tbAdditive = {{szName = "Đồ Phổ Kim Ô Yêu Đái", tbProp = {6,1,2985}, nSuccessRate = 10, nMaxSuccessRate = 80},			
					{szName = "Kim Hoa Chi Bảo", tbProp = {6,1,3002}, nSuccessRate = 1, nMaxSuccessRate = 9},
					{szName = "Phỉ Thúy Chi Bảo", tbProp = {6,1,3003}, nSuccessRate = 2, nMaxSuccessRate = 18},
					{szName = "Phong Vân Chi Bảo", tbProp = {6,1,3004}, nSuccessRate = 5, nMaxSuccessRate = 45},
				},
		tbBMaterial = tbBaseMaterial,
		tbAdditiveEx = {{szName = "Đồ Phổ Kim Ô Yêu Đái", tbProp = {6,1,2985}, nCount = 1},
				  {szName="Kim Ô Lệnh", tbProp={6, 1, 2349}, nCount = 1},			
		},				
		
		nWidth = 2,
		nHeight = 1,
		nFreeItemCellLimit = 1,
	},
	[6] = 
	{
		szName = "Kim Ô Y Phục",
		tbMaterial = tbCommonMaterial,
		tbAdditive = {{szName = "Đồ Phổ Kim Ô Y", tbProp = {6,1,2983}, nSuccessRate = 10, nMaxSuccessRate = 80},			
					{szName = "Kim Hoa Chi Bảo", tbProp = {6,1,3002}, nSuccessRate = 1, nMaxSuccessRate = 9},
					{szName = "Phỉ Thúy Chi Bảo", tbProp = {6,1,3003}, nSuccessRate = 2, nMaxSuccessRate = 18},
					{szName = "Phong Vân Chi Bảo", tbProp = {6,1,3004}, nSuccessRate = 5, nMaxSuccessRate = 45},
				},
		tbBMaterial = tbBaseMaterial,
		tbAdditiveEx = {{szName = "Đồ Phổ Kim Ô Y", tbProp = {6,1,2983}, nCount = 1},
				  {szName="Kim Ô Lệnh", tbProp={6, 1, 2349}, nCount = 1},			
		},				
		
		nWidth = 2,
		nHeight = 3,
		nFreeItemCellLimit = 1,
	},
	[7] = 
	{
		szName = "Kim Ô Vũ Khí",
		tbMaterial = tbCommonMaterial,
		tbAdditive = {{szName = "Đồ Phổ Kim Ô Khí Giới", tbProp = {6,1,2991}, nSuccessRate = 10, nMaxSuccessRate = 80},			
					{szName = "Kim Hoa Chi Bảo", tbProp = {6,1,3002}, nSuccessRate = 1, nMaxSuccessRate = 9},
					{szName = "Phỉ Thúy Chi Bảo", tbProp = {6,1,3003}, nSuccessRate = 2, nMaxSuccessRate = 18},
					{szName = "Phong Vân Chi Bảo", tbProp = {6,1,3004}, nSuccessRate = 5, nMaxSuccessRate = 45},
				},
		tbBMaterial = tbBaseMaterial,
		tbAdditiveEx = {{szName = "Đồ Phổ Kim Ô Khí Giới", tbProp = {6,1,2991}, nCount = 1},
				  {szName="Kim Ô Lệnh", tbProp={6, 1, 2349}, nCount = 1},			
		},				
		
		nWidth = 2,
		nHeight = 4,
		nFreeItemCellLimit = 1,		
	},
	[8] = 
	{
		szName = "Kim Ô Hài",
		tbMaterial = tbCommonMaterial,
		tbAdditive = {{szName = "Đồ Phổ Kim Ô Hài", tbProp = {6,1,2984}, nSuccessRate = 10, nMaxSuccessRate = 80},			
					{szName = "Kim Hoa Chi Bảo", tbProp = {6,1,3002}, nSuccessRate = 1, nMaxSuccessRate = 9},
					{szName = "Phỉ Thúy Chi Bảo", tbProp = {6,1,3003}, nSuccessRate = 2, nMaxSuccessRate = 18},
					{szName = "Phong Vân Chi Bảo", tbProp = {6,1,3004}, nSuccessRate = 5, nMaxSuccessRate = 45},
				},
		tbBMaterial = tbBaseMaterial,
		tbAdditiveEx = {{szName = "Đồ Phổ Kim Ô Hài", tbProp = {6,1,2984}, nCount = 1},
				  {szName="Kim Ô Lệnh", tbProp={6, 1, 2349}, nCount = 1},			
		},				
		
		nWidth = 2,
		nHeight = 2,
		nFreeItemCellLimit = 1,
	},
	[9] = 
	{
		szName = "Kim Ô Bội",
		tbMaterial = tbCommonMaterial,
		tbAdditive = {{szName = "Đồ Phổ Kim Ô Bội", tbProp = {6,1,2988}, nSuccessRate = 10, nMaxSuccessRate = 80},			
					{szName = "Kim Hoa Chi Bảo", tbProp = {6,1,3002}, nSuccessRate = 1, nMaxSuccessRate = 9},
					{szName = "Phỉ Thúy Chi Bảo", tbProp = {6,1,3003}, nSuccessRate = 2, nMaxSuccessRate = 18},
					{szName = "Phong Vân Chi Bảo", tbProp = {6,1,3004}, nSuccessRate = 5, nMaxSuccessRate = 45},
				},
		tbBMaterial = tbBaseMaterial,
		tbAdditiveEx = {{szName = "Đồ Phổ Kim Ô Bội", tbProp = {6,1,2988}, nCount = 1},
				  {szName="Kim Ô Lệnh", tbProp={6, 1, 2349}, nCount = 1},			
		},				
		
		nWidth = 1,
		nHeight = 2,
		nFreeItemCellLimit = 1,
	},
	[10] = 
	{
		szName = "Kim Ô Hạ Giới Chỉ",
		tbMaterial = tbCommonMaterial,
		tbAdditive = {{szName = "Đồ Phổ Kim Ô Hạ Giới", tbProp = {6,1,2990}, nSuccessRate = 10, nMaxSuccessRate = 80},		
					{szName = "Kim Hoa Chi Bảo", tbProp = {6,1,3002}, nSuccessRate = 1, nMaxSuccessRate = 9},
					{szName = "Phỉ Thúy Chi Bảo", tbProp = {6,1,3003}, nSuccessRate = 2, nMaxSuccessRate = 18},
					{szName = "Phong Vân Chi Bảo", tbProp = {6,1,3004}, nSuccessRate = 5, nMaxSuccessRate = 45},
				},		
		tbBMaterial = tbBaseMaterial,
		tbAdditiveEx = {{szName = "Đồ Phổ Kim Ô Hạ Giới", tbProp = {6,1,2990}, nCount = 1},
				  {szName="Kim Ô Lệnh", tbProp={6, 1, 2349}, nCount = 1},			
		},				

		nWidth = 1,
		nHeight = 1,
		nFreeItemCellLimit = 1,
	},
}


local tbOpt = {}

--for i=1, getn(tbFormulaList) do
--	tbEquip_jinwu[i].szName = tbFormulaList[i].szName
--	tbFormulaList[i].tbProduct = tbEquip_jinwu[i]
--	
--	local p = tbItem2Jinwu:new(tbFormulaList[i], "Item2Jinwu", INVENTORY_ROOM.room_giveitem)
--	
--	local szOpt = format("Chế tạo %s", tbFormulaList[i].tbProduct.szName)
--	tinsert(tbOpt, {szOpt, p.ComposeGiveUI, {p}})
--end
--tinsert(tbOpt, {"Hủy bỏ "})

for i=1, getn(tbFormulaList) do
	tbEquip_jinwu[i].szName = tbFormulaList[i].szName
	tbFormulaList[i].tbProduct = tbEquip_jinwu[i]
	
	local p = tbItem2Jinwu:new(tbFormulaList[i], "Item2Jinwu", INVENTORY_ROOM.room_giveitem)
	
	local szOpt = format("Chế tạo %s", tbFormulaList[i].tbProduct.szName)
	tinsert(tbOpt, {szOpt, p.SelectEquip, {p, 1, 5}})
end
tinsert(tbOpt, {"Hủy bỏ "})

local msg = "Hợp thành trang bị Kim Ô cần phải có 1 Kim Ô Kim Bài, 5 viên Thanh Câu Thạch, 4 viên Vân Lộc Thạch, 3 viên Thương Lang Thạch, 2 viên Huyền Viên Thạch, 1 Kim Ô Lệnh và 1 trang bị Tử Mãng tương ứng với môn phái và hệ tấn công chủ đạo của trang bị chế tạo, yêu cầu ít nhất cần phải có 1 Kim Ô Đồ Phổ tương ứng, 5000 vạn ngân lượng, và nguyên liệu làm tăng thêm tỉ lệ thành công nếu cần."
--nItem2EquipRegId = pEventType:Reg("Thợ rèn trong thành", "Chế tạo trang bị Kim Ô", CreateNewSayEx, {format("%s, lựa chọn trang bị mà ngươi muốn chế tạo:", msg), tbOpt})

