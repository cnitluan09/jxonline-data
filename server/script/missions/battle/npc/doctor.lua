Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\common.lua")

tbGoodsList = 
{
	{ szName="Hành Quân Đơn đặc biệt", nJxb = 0, tbItem = { tbProp={6,1,1957,1,0,0},}},
	{ szName="Cẩm nang thay đổi trời đất", nJxb = 500000, tbItem = { tbProp={6,1,1781,1,0,0}, tbParam={60}}},
	{ szName="Hồi Thiên Tái Tạo Đơn", nJxb = 10000, tbItem = { tbProp={1,8,0,4,0,0},}},
}

--军需官
function main()
	local szTitle = "Ngươi có cần gì không? <enter>"..format("%s%s<enter>", strfill_left("vật phẩm ", 30), strfill_left("Giá cả ( lượng )", 20))
	local tbOpt = {}
	for i=1, getn(tbGoodsList) do
		
		local pGoods = tbGoodsList[i]
		local pOpt = {}
		szTitle = szTitle..format("%s%s<enter>", strfill_left(pGoods.szName, 30), strfill_left(pGoods.nJxb, 20))
		pOpt = {pGoods.szName, _buy_ask_number, {pGoods}}
		tinsert(tbOpt, pOpt)
	end
	tinsert(tbOpt, {"Không cần đâu! Cảm ơn!"})
	CreateNewSayEx(szTitle, tbOpt)
end

function _buy_ask_number(pGoods)
	local nMaxCount = CalcFreeItemCellCount()
	if pGoods.nJxb > 0 then
		local nCount = floor(GetCash() / pGoods.nJxb)
		if nMaxCount > nCount then
			nMaxCount = nCount
		end
	end
	
	g_AskClientNumberEx(1, nMaxCount, "Xin mời nhập số", {_buy_call_back, {pGoods}})
end

function _buy_call_back(pGoods, nCount)
	if CalcFreeItemCellCount() < nCount then
		return Talk(1, "", format("ít nhất cần phải có <color=yellow>%d<color> ô trống hành trang", nCount))
	end
	if nCount <= 0 then
		return
	end
	
	local nMoney = nCount * pGoods.nJxb
	if GetCash() < nMoney then
		return Talk(1, "", format("Xin đại hiệp lượng thứ ngân lượng trong hành trang không đủ để mua %d cái %s", nCount, pGoods.szName))
	end
	if nMoney == 0 or Pay(nMoney) == 1 then
		tbAwardTemplet:Give(pGoods.tbItem, nCount, {"TRIP", "BUY"})
	end
end