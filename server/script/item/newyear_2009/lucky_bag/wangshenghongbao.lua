Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")

function main()
local nNam = tonumber(GetLocalDate("%Y")); 
local nThang = tonumber(GetLocalDate("%m")); 
local nNgay = tonumber(GetLocalDate("%d")); 
dofile("/script/global/hoanghuan/item/hoangkimcl.lua")
	if (CalcFreeItemCellCount() < 5) then
		Talk(1, "", "<#>Xin hãy sắp xếp lại hành trang ít nhất còn trống 5 ô rồi hãy mở Bảo Rương")
		return 1
	end
    	--ConsumeEquiproomItem(1, 6, 2812, 1, -1);--扣除信使宝箱
    	local tbAward = 
    	{
	{szName="Tẩy Tủy Kinh",  tbProp={6,1,22,90,0,0},nRate=1,nBindState = -2},
	{szName="Võ Lâm Mật Tịch", tbProp={6,1,26,90,0,0},nRate=1,nBindState = -2},
	{szName="Tiền Đồng",  tbProp={4,417,1,1,0,0,0},nRate=1,nBindState = -2,nCount = 100},
	{szName="Tiền Đồng",  tbProp={4,417,1,1,0,0,0},nRate=2,nBindState = -2,nCount = 50},
	{szName="Tiền Đồng",  tbProp={4,417,1,1,0,0,0},nRate=5,nBindState = -2,nCount = 40},
	{szName="Tiền Đồng", tbProp={4,417,1,1,0,0,0},nRate=10,nBindState = -2,nCount = 30},
	{szName="Tiền Đồng", tbProp={4,417,1,1,0,0,0},nRate=10,nBindState = -2,nCount = 20},
	{szName="Tiền Đồng",  tbProp={4,417,1,1,0,0,0},nRate=10,nBindState = -2,nCount = 10},
	{szName="Tiền Đồng",  tbProp={4,417,1,1,0,0,0},nRate=10,nBindState = -2,nCount = 9},
	{szName="Tiền Đồng",  tbProp={4,417,1,1,0,0,0},nRate=10,nBindState = -2,nCount = 8},
	{szName="Tiền Đồng",  tbProp={4,417,1,1,0,0,0},nRate=10,nBindState = -2,nCount = 7},
	{szName="Tiền Đồng",  tbProp={4,417,1,1,0,0,0},nRate=10,nBindState = -2,nCount = 6},
	{szName="Tiền Đồng", tbProp={4,417,1,1,0,0,0},nRate=10,nBindState = -2,nCount = 5},
	{szName="Tiền Đồng",  tbProp={4,417,1,1,0,0,0},nRate=10,nBindState = -2,nCount = 1},	
    	}
    	tbAwardTemplet:GiveAwardByList(tbAward, format("USE %s", "Bảo Rương Hoàng Kim"))
    	return
end