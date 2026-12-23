-- 文件名　：lingjiang.lua
-- 创建者　：zhongchaolong
-- 创建时间：2008-04-14 14:34:01

-- 把铁牛郎牙佩到各新手村的礼官NPC 出兑换奖励。
-- 奖励包括：一张战备银票+1个8玄晶+下面物品列表中的随机一个

Include("\\script\\event\\jiefang_jieri\\200804\\lib\\compose.lua")
jiefang_0804_mieshanzei = {}

jiefang_0804_mieshanzei.szName = "jiefang_0804_mieshanzei"

jiefang_0804_mieshanzei.tbRecipe = 
{
	tbItemList = 
	{
		{szName="Thiết Ngưu Lang Nha Bội", tbProp={6, 1, 1733}, nCount = 1},		
	},
	nMoney = 0,
	tbAwardItem = 
	{
		[1] = {szName="Ngân phiếu chiến bị", tbProp={6, 1, 1732, 1, 0, 0}, nExpiredTime = 20090111},
		[2] = {szName="Huyền tinh khoáng thạch cấp 8", tbProp={6, 1, 147, 8, 0, 0}},
		[3] = {
			{szName="Động Sát Bạch Kim Điêu Long Giới", nQuality=1, tbProp={0, 143},nRate = 25},
			{szName="Động Sát Bạch Ngọc Càn Khôn Bội", nQuality=1, tbProp={0, 144},nRate = 25},
			{szName="Động Sát Bạch Kim Tú Phụng Giới", nQuality=1, tbProp={0, 145},nRate = 25},
			{szName="Động Sát Phỉ Thúy Ngọc Hạng Khuyên", nQuality=1, tbProp={0, 146},nRate = 25},
		}
	},
}

function jiefang_0804_mieshanzei:main()
	local tbSay = 
	{
		"<dec><npc>Gần đây, một nhóm sơn tặc thường xuyên đến các thôn trấn quấy nhiễu dân lành, tình hình ngày càng nghiêm trọng, các đại hiệp hãy ra sức đánh đuổi bọn giặc này. Ngoài cơ hội nhặt được <color=yellow>Thiết Ngưu Lang Nha Bội<color> trên người bọn chúng, lão phu còn có phần thưởng hậu hỉ gửi tặng.",
		format("Ta đã nhặt được Thiết Ngưu Lang Nha Bội/#%s:Compose()", self.szName),
		"Kết thúc đối thoại/no"
	}
	CreateTaskSay(tbSay);
end

function jiefang_0804_mieshanzei:Compose()
	local szMsg = "Đại hiệp xin hãy nhanh chóng tham gia đội ngũ tiêu diệt sơn tặc?"
	local tbRecipe = self.tbRecipe
	jiefang_0804_ComposeClass:Compose(szMsg, tbRecipe.tbItemList, tbRecipe.nMoney,  tbAwardTemplet.GiveAwardByList, tbAwardTemplet, tbRecipe.tbAwardItem, self.szName, 1, Say, "Đại hiệp đã có thành tích rất xuất sắc trong việc đánh đuổi sơn tặc, xin hãy nhận lấy phần thưởng này?", 0)
end
