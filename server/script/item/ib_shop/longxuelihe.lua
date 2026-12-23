-- 文件名　：longxuelihe.lua
-- 创建者　：wangjingjun
-- 内容　　：龙血礼盒 使用可获得
-- 创建时间：2011-07-11 11:54:21

Include("\\script\\lib\\awardtemplet.lua")

local tbAward = 
{
	{szName = "Long Huyết Hoàn", tbProp = {6,1,2117,1,0,0}, nCount = 3},	
	{szName = "Tống Kim Phi Tốc hoàn", tbProp = {6,1,190,1,0,0}, nCount = 5},
	{szName = "Tống Kim Ngoại Phổ hoàn", tbProp = {6,1,178,1,0,0}, nCount = 5},	-- 物品ID不确定
}


function main(nItemIndex)
	local nWidth = 1
	local nHeight = 1
	local nCount = 5
	if CountFreeRoomByWH(nWidth, nHeight, nCount) < nCount then
		Say(format("Để bảo đảm tài sản của đại hiệp, xin hãy để trống %d %dx%d hành trang", nCount, nWidth, nHeight))
		return 1
	end
	-- 判断背包空间
	tbAwardTemplet:GiveAwardByList(%tbAward, "Sử Dụng Long Huyết Lễ Hộp", 1)
	return 0
end