-- 文件名　：hechengqizi.lua
-- 创建者　：zhongchaolong
-- 创建时间：2008-04-14 14:32:38

--10 旗的碎片1 + 6 旗的碎片2 + 3 旗的碎片3 + 1 旗的碎片4 + 3 万两	获得：1张战胜旗
--被注：- 原料将会在玩家背包种自动扣除。

Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\event\\jiefang_jieri\\200804\\lib\\compose.lua")
jiefang_0804_zhanshengqi = {}

jiefang_0804_zhanshengqi.szName = "jiefang_0804_zhanshengqi"

jiefang_0804_zhanshengqi.tbRecipe =
{
	tbItemList = {
		{szName="Mảnh cờ 1", tbProp={6, 1, 1735}, nCount = 10},
		{szName="Mảnh cờ 2", tbProp={6, 1, 1736}, nCount = 6},
		{szName="Mảnh cờ 3", tbProp={6, 1, 1737}, nCount = 3},
		{szName="Mảnh cờ 4", tbProp={6, 1, 1738}, nCount = 1},
	},
	nMoney = 30000,
	tbAwardItem =
	{
		{szName="Lá Cờ Chiến Thắng", tbProp={6, 1, 1739, 1, 0, 0}},
	}
}

function jiefang_0804_zhanshengqi:main()
	local tbSay = 
	{
		"<dec><npc>Từ 26-04-2008 đến 24h00 18-05-2008, khi đánh quái sẽ thu thập được các mảnh cờ, có thể mang các mảnh cờ đến lão phu để hợp thành lá cờ chiến thắng hoàn chỉnh.",
		format("Ta muốn hợp thành Lá cờ chiến thắng/#%s:Compose()", self.szName),
		"Ta sẽ ghé lại sau/no"
	}
	CreateTaskSay(tbSay);
end

function jiefang_0804_zhanshengqi:Compose()
	if (CalcFreeItemCellCount() < 10) then
		Say("Túi hành trang đã đầy, hãy dọn dẹp hành trang để bảo đảm an toàn cho vật phẩm.",0)
		return 0;
	end
	local tbRecipe = self.tbRecipe
	jiefang_0804_ComposeClass:Compose("Hợp thành 1 lá cờ chiến thắng", tbRecipe.tbItemList, tbRecipe.nMoney,  tbAwardTemplet.GiveAwardByList, tbAwardTemplet, tbRecipe.tbAwardItem, self.szName, 1, Say, "Lễ Quan: Chúc mừng đại hiệp đã hợp thành lá cờ chiến thắng hoàn chỉnh!", 0)
end