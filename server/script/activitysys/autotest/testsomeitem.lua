Include("\\script\\lib\\unittest.lua")
tbItemList = 
{
	["Mộc Chế Bảo Hạp"] = {tbProp={6,1,2318,1,0,0},},
	["Đồng Chế Bảo Hạp"] = {tbProp={6,1,2319,1,0,0},},
	["Ngân Chế Bảo Hạp"] = {tbProp={6,1,2320,1,0,0},},
	["Hoàng Kim Bảo rương"] = {tbProp={6,1,2321,1,0,0},},
	["Bảo rương Bạch Kim"] = {tbProp={6,1,2322,1,0,0},},
	["Bảo rương thần bí của Dã Tẩu"] = {tbProp={6,1,2374,1,0,0},},
	["Công Thành Chiến Lễ Bao"] = {tbProp={6,1,2377,1,0,0},},
	["Chí Tôn Bí Bảo"] = {tbProp={6,1,2375,1,0,0},},
	["Tài Bảo Thủy Tặc"] = {tbProp={6,1,2376,1,0,0},},
	["Phong Hỏa Cẩm Nang"] = {tbProp={6,1,2373,1,0,0},},
	
}

tbRequireList = 
{
	["Mộc Chế Bảo Hạp"] = {nMinCell = 1, },
	["Đồng Chế Bảo Hạp"] = {nMinCell = 1, },
	["Ngân Chế Bảo Hạp"] = {nMinCell = 1, },
	["Hoàng Kim Bảo rương"] = {nMinCell = 1, },
	["Bảo rương Bạch Kim"] = {nMinCell = 1, },
	["Bảo rương thần bí của Dã Tẩu"] = 
	{
		nMinCell = 1, 
		tbItem = {tbProp={6,1,2348,1,-1,0}, nCount = 6},
	},
	["Công Thành Chiến Lễ Bao"] = {nMinCell = 1, },
	["Chí Tôn Bí Bảo"] = 
	{
		nMinCell = 1, 
		tbItem = {tbProp={6,1,2348,1,-1,0}, nCount = 12},
	},
	["Tài Bảo Thủy Tặc"] = {nMinCell = 1},
	["Phong Hỏa Cẩm Nang"] = {nMinCell = 1,},

	
}

local tbTestAward = {}

function tbTestAward:GiveAwardByList(tbItem, szLogTitle, nAwardCount)
	self.tbItem = tbItem
	self.szLogTitle = szLogTitle
	self.nAwardCount = nAwardCount
end

suite = TestSuite:new("Đạo cụ hệ thống hoạt động tự động test")

ItemCase = {}

function ItemCase:new(szName)
	local tb = TestCase:new("Sử dụng "..szName, self)
	tb.szName = szName
	tb.szExePath = "\\script\\item\\activityitem.lua"
	tb.tbRequire = tbRequireList[szName]
	
	
	return tb
end


function ItemCase:setUp()
	ThrowAllItem()

	if not self.tbAwardClass then
		self.tbAwardClass = DynamicExecute(self.szExePath, "getglobal", "tbAwardTemplet")	
	end
	
	
	DynamicExecute(self.szExePath, "setglobal", "tbAwardTemplet", %tbTestAward)
	
	
	local tbItem = tbItemList[self.szName]
	local tbItemProp = tbItem.tbProp
	local nItemIndex = AddItemNoStack(unpack(tbItemProp))
	self.nItemIndex = nItemIndex
	
	
	if self.tbRequire.tbItem then
		DynamicExecuteByPlayer(PlayerIndex, "\\script\\lib\\awardtemplet.lua", "tbAwardTemplet:GiveAwardByList", self.tbRequire.tbItem, "testitem")
	end
end

function ItemCase:tearDown()
	
	DynamicExecute(self.szExePath, "setglobal", "tbAwardTemplet", self.tbAwardClass)
	
	
	
	RemoveItemByIndex(self.nItemIndex)
	
	if self.tbRequire.tbItem then
		local tbProp = self.tbRequire.tbItem.tbProp
		local nCount = CalcEquiproomItemCount(tbProp[1], tbProp[2], tbProp[3],tbProp[4])
		ConsumeEquiproomItem(nCount, tbProp[1], tbProp[2], tbProp[3],tbProp[4])
		
		
	end
	
end


--背包空间不足不能使用道具
function ItemCase:test_Use2_1()
	local tbItem = {}
	
	for nCell=0, 1 do
		for i=1, CalcFreeItemCellCount() + nCell - self.tbRequire.nMinCell  do
			local nItemIndex = AddItemNoStack(6,0,1,1,0,0,0)
			tinsert(tbItem, nItemIndex)
		end
		local nRet = DynamicExecuteByPlayer(PlayerIndex, self.szExePath, "main", self.nItemIndex)
		
		if nCell == 0 then
			self:assertTrue(nRet ~= 1, "Hành trang đủ ô nhưng không thể sử dụng")
		else
			self:assertTrue(nRet == 1, "Chưa thêm giới hạn ô trống hành trang")
		
			for i=1, getn(tbItem) do
				RemoveItemByIndex(tbItem[i])
			end
		end
	end
end

--没有需求道具不能使用
function ItemCase:test_Use3()
	local tbRequireItem = self.tbRequire.tbItem
	
	
	if not tbRequireItem then
		return 
	end
	local tbProp = tbRequireItem.tbProp
	ConsumeEquiproomItem(tbRequireItem.nCount - 1, tbProp[1], tbProp[2], tbProp[3],tbProp[4])
	
	local nOldCount = CalcEquiproomItemCount(tbProp[1], tbProp[2], tbProp[3],tbProp[4])
	
	
	local nRet = DynamicExecuteByPlayer(PlayerIndex, self.szExePath, "main", self.nItemIndex)
	
	self:assertTrue(nRet == 1, "Nguyên liệu không đủ cũng có thể sử dụng"..nRet)
	local nCount = CalcEquiproomItemCount(tbProp[1], tbProp[2], tbProp[3],tbProp[4])
	self:assertEquals(nCount, nOldCount, "Sử dụng thất bại hoàn khấu nguyên liệu")
	
	ConsumeEquiproomItem(nCount, tbProp[1], tbProp[2], tbProp[3], tbProp[4])
	
	DynamicExecuteByPlayer(PlayerIndex, "\\script\\lib\\awardtemplet.lua", "tbAwardTemplet:GiveAwardByList", tbRequireItem, "testitem", 2)	
	
	nRet = DynamicExecuteByPlayer(PlayerIndex, self.szExePath, "main", self.nItemIndex)

	
	self:assertTrue(nRet ~= 1, "Nguyên liệu đủ cũng không thể sử dụng")
	
	nCount = CalcEquiproomItemCount(tbProp[1], tbProp[2], tbProp[3],tbProp[4])
	self:assertEquals(nCount, tbRequireItem.nCount, "Khấu trừ nhiều hơn nguyên liệu cần thiết")	
	
	
end


function ItemCase:test_Use1()
	
	
	
	
	
	DynamicExecuteByPlayer(PlayerIndex, self.szExePath, "main", self.nItemIndex)
	self:assertTrue(%tbTestAward.szLogTitle ~= nil, format("Sử dụng %s nhận được phần thưởng, không có nhật ký", GetItemName(self.nItemIndex)))	
	local tbItem = %tbTestAward.tbItem
	local nTotalRate = 0
	self:assertTrue(tbItem ~= nil, format("Sử dụng %s nhận không được phần thưởng", GetItemName(self.nItemIndex)))
	
	if not tbItem then
		return
	end
	
	for i=1, getn(tbItem) do
		nTotalRate = nTotalRate + tbItem[i].nRate	
	end
	self:assertEquals(nTotalRate, 100, format("Phần thưởng %s có xác suất không đủ 100%%", GetItemName(self.nItemIndex)) )
end


for key, value in tbItemList do
	suite:add(ItemCase:new(key))
end