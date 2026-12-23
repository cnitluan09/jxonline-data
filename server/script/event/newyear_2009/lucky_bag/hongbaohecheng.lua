Include("\\script\\lib\\compose_jinnang.lua")

Include("\\script\\lib\\string.lua")

local hongbao_tbFormulaList = 
{
	[1] =
	{
		szFailMsg = "<color=red>Chỉ dùng mấy nguyên liệu này thì không thể đổi được Thịnh Vượng Hồng Bao được, ngươi hãy đi tìm nguyên liệu đủ đi đã.<color>",
		nFreeItemCellLimit = 0.01,
		tbMaterial = 
		{
			{szName="Phúc", tbProp={6, 1, 1912, 1, 0, 0}, nCount = 3},
			{szName="Lộc", tbProp={6, 1, 1913, 1, 0, 0}, nCount = 3},
			{szName="Thọ", tbProp={6, 1, 1914, 1, 0, 0}, nCount = 3},
			{nJxb = 8e4}
		},
		tbProduct = 
		{
			szName="Thịnh Vượng Hồng Bao", tbProp={6, 1, 1892, 1, 0, 0}, nExpiredTime = 20090223,
		},
	},
	[2] =
	{
		szFailMsg = "<color=red>Chỉ dùng mấy nguyên liệu này thì không thể đổi được Phát Tài Hồng Bao, Ngươi hãy đi tìm đủ nguyên liệu trước đi đã!<color>",
		nFreeItemCellLimit = 0.01,
		tbMaterial = 
		{
			{szName="Phúc", tbProp={6, 1, 1912, 1, 0, 0}, nCount = 2},
			{szName="Lộc", tbProp={6, 1, 1913, 1, 0, 0}, nCount = 2},
			{szName="Thọ", tbProp={6, 1, 1914, 1, 0, 0}, nCount = 2},
			{szName="Lục Bảo Châu", tbProp={6, 1, 1891, 1, 0, 0}, nCount = 1},
		},
		tbProduct = 
		{
			szName="Phát Tài Hồng Bao", tbProp={6, 1, 1893, 1, 0, 0}, nExpiredTime = 20090223,
		}
	},
}

function newyear0901_hongbao_dialogmain(tbFormulaList, nItemIndex, szDescLink)
	
	if (newyear0901_hongbao_IsActDate() ~= 1) then
		return Talk(1, "", "Hoạt động đã kết thúc.")
	end
	
	tbFormulaList = tbFormulaList or %hongbao_tbFormulaList
	newyear0901_hongbao_MakeComposeClas(tbFormulaList)
	nItemIndex = nItemIndex or -1
	szDescLink = szDescLink or "<npc>"
	
	local tbSay = newyear0901_hongbao_Compose:MakeOptByProductName("Ta muốn đổi", nItemIndex, szDescLink);
	tinsert(tbSay , 1, "<dec>"..szDescLink.."Hoạt động bao lì xì may mắn diễn ra từ ngày 16-01-2009 đến 15-02-2009. Trong thời gian hoạt động, đại hiệp thu thập Lam Bảo Rương để nhận được chữ Phúc và Thọ; thu thập Hồng Bảo Rương để nhận chữ Lộc. Đại hiệp có thể dùng các chữ đó để đối lấy Thịnh Vượng Hồng Bao và Phát Tài Hồng Bao để nhận được phần thưởng điểm kinh nghiệm và các vật phẩm có giá trị. Đặc biệt khi sử dụng Phát Tài Hồng Bao sẽ thu được bộ Ngũ Quả và có thể đổi nhiều phần thưởng giá trị khác.");
	tinsert(tbSay , getn(tbSay)+1, "Kết thúc đối thoại/OnCancel");
	CreateTaskSay(tbSay);
end

function newyear0901_hongbao_IsActDate()
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	if (nDate < 20090116 or nDate > 20090215) then
		return 0;
	else
		return 1;
	end
end


--只在对话时产生一次
function newyear0901_hongbao_MakeComposeClas(tbFormulaList)
	if  type(newyear0901_hongbao_Compose) ~= "table" then
		local tbComposeList = tbComposeListForJinNang:new("newyear0901_hongbao_Compose", tbFormulaList)
	end
end
