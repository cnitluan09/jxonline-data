Include("\\script\\lib\\baseclass.lua");
Include("\\script\\lib\\compose_jinnang.lua");
Include("\\script\\event\\jiefang_jieri\\200904\\taskctrl.lua");

if not tbJiefang0904_jiu then
	tbJiefang0904_jiu = tbBaseClass:new()
end

tbFormulaList = 
{
	[1] =
	{
		nFreeItemCellLimit = 1,
		szFailMsg = "Số lượng không đủ, tập hợp cho đủ rồi quay lại nhé!",
		tbMaterial = 
		{
			{szName="Bao gạo", 	tbProp={6, 1, 2010, 1, 0, 0}, nCount = 2},
			{szName="Nước tinh khiết", 	tbProp={6, 1, 2011, 1, 0, 0}, nCount = 3},
			{szName="Men rượu", 	tbProp={6, 1, 2012, 1, 0, 0}, nCOunt = 1},
			{nJxb=30000},
		},
		tbProduct = 
		{
			szName="Bầu rượu",	tbProp={6, 1, 2013, 1, 0, 0},	nExpiredTime = 20090608,
		},
	},
	[2] =
	{
		nFreeItemCellLimit = 1,
		szFailMsg = "Số lượng không đủ, tập hợp cho đủ rồi quay lại nhé!",
		tbMaterial = 
		{
			{szName="Bao gạo", 	tbProp={6, 1, 2010, 1, 0, 0}, nCount = 2},
			{szName="Nước tinh khiết", 	tbProp={6, 1, 2011, 1, 0, 0}, nCount = 3},
			{szName="Men rượu", 	tbProp={6, 1, 2012, 1, 0, 0}, nCOunt = 1},
			{szName="Nho tươi", 	tbProp={6, 1, 2007, 1, 0, 0}, nCOunt = 1},
		},
		tbProduct = 
		{
			szName="Rượu nho",	tbProp={6, 1, 2014, 1, 0, 0},	nExpiredTime = 20090608,
		},
	},
}

function tbJiefang0904_jiu:OnDailogMain(nItemIndex, szDescLink)
	if self:IsActDate() ~= 1 then
		return Talk(1, "", "Hoạt động đã kết thúc.")
	end
	nItemIndex = nItemIndex or -1
	szDescLink = szDescLink or "<npc>"
	self:MakeComposeClas(%tbFormulaList)
	local tbSay = self.tbComposeList:MakeOptByProductName("Đổi", nItemIndex, szDescLink)
	local szTitle	= "<dec>"..szDescLink.."Lễ quan: Hoạt động “Rượu mừng thắng lợi” diễn ra từ ngày 28-04-2009 đến 24:00 31-05-2009. Trong thời gian hoạt động, đại hiệp có thể thu thập “Túi mừng chiến thắng” để nhận được “Bao gạo”,”Nước tinh khiết”,”Men rượu”,và mua “Nho tươi” trong Kỳ Trân Các nếu cần . Đại hiệp có thể dùng các nguyên liệu này để đối lấy Bầu rượu và Rượu nho để nhận được phần thưởng điểm kinh nghiệm và các vật phẩm có giá trị. Nhưng hãy nhớ kỹ:đừng uống rượu quá nhiều sẽ có hại cho sức khỏe.";
	
	
	tinsert(tbSay , 1, szTitle);
	tinsert(tbSay , getn(tbSay)+1, "Kết thúc đối thoại/OnCancel");
	CreateTaskSay(tbSay)
--	if tbItemJingnianshijian then
--		 tbItemJingnianshijian:ReduceUseCount(nItemIndex)
--	end
	
end

function tbJiefang0904_jiu:MakeComposeClas(tbFormulaList)
	if  type(self.tbComposeList) ~= "table" then
		self.tbComposeList = tbComposeListForJinNang:new("tbJiefang0904_jiu_Compose", tbFormulaList)
	end
end


function tbJiefang0904_jiu:IsActDate()
	local nCurDate = tonumber(GetLocalDate("%Y%m%d"));
	return (jf0904_act_dateS <= nCurDate and nCurDate < jf0904_act_dateE);
end

function OnCancel()
end