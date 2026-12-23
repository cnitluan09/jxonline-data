
Include("\\script\\lib\\composeclass.lua")
Include("\\script\\event\\shengdan_jieri\\200811\\timectrl.lua")
Include("\\script\\lib\\string.lua")
function shengdan0811_DailogMain(nItemIndex, szDescLink)
	nItemIndex = nItemIndex or -1
	if not shengdan0811_IsActTime() then
		Talk(1,"", "Hoạt động đã kết thúc.")
		return 
	end
	szDescLink = szDescLink or "<npc>"
	local tbSay = 
	{
		"<dec>"..szDescLink.."Giáng sinh năm nay diễn ra từ 05-12-2008 đến 24:00 04-01-2008. Các vị đồng đạo muốn tìm hiểu nội dung và chuẩn bị tham gia hoạt động nào?",
		format("Tại hạ muốn tìm hiểu hoạt động lần này./#shengdan0811_Content(%d,[[%s]])", nItemIndex, szDescLink),
		format("Tại hạ muốn tham gia hoạt động lần này/#shengdan0811_Attend(%d, [[%s]])",nItemIndex, szDescLink),
		"Ta nhất định sẽ quay trở lại./OnCancel"	
	}
	CreateTaskSay(tbSay);
end

function shengdan0811_Attend(nItemIndex, szDescLink)
	nItemIndex = nItemIndex or -1
	szDescLink = szDescLink or "<npc>"
	local tbSay = shengdan0811_MakeComposeListOpt(nItemIndex, szDescLink)
	
	
	
	tinsert(tbSay, 1, "<dec>"..szDescLink.."Quý đồng đạo muốn đổi nguyên liệu thành phần thưởng gì?")
	tinsert(tbSay, "Ta sẽ quay lại sau./OnCancel")
	CreateTaskSay(tbSay)
end

local tbFormulaList = 
{
	[1] =
	{
		tbMaterial = 
		{
			{szName="Nến Giáng Sinh", tbProp={6, 1, 1843, 1, 0, 0}, nCount = 3},
			{szName="Chuông Giáng Sinh", tbProp={6, 1, 1844, 1, 0, 0}, nCount = 3},
			{szName="Vớ Giáng Sinh", tbProp={6, 1, 1845, 1, 0, 0}, nCount = 3},
			{szName="Thiệp Giáng Sinh", tbProp={6, 1, 1846, 1, 0, 0}, nCount = 3},
			{szName="Phúc Duyên Tinh Thạch", tbProp={6, 1, 1835, 1, 0, 0}, nCount = 3},
			{nJxb = 2e4}
		},
		tbProduct = 
		{
			szName="Bánh Kem Dâu", tbProp={6, 1, 1848, 1, 0, 0}, nExpiredTime = 20090111

		}
		
	},
	[2] =
	{
		tbMaterial = 
		{
			
			{szName="Nến Giáng Sinh", tbProp={6, 1, 1843, 1, 0, 0}, nCount = 1},
			{szName="Chuông Giáng Sinh", tbProp={6, 1, 1844, 1, 0, 0}, nCount = 1},
			{szName="Vớ Giáng Sinh", tbProp={6, 1, 1845, 1, 0, 0}, nCount = 1},
			{szName="Thiệp Giáng Sinh", tbProp={6, 1, 1846, 1, 0, 0}, nCount = 1},
			{szName="Ngôi Sao Giáng Sinh", tbProp={6, 1, 1847, 1, 0, 0}, nCount = 3},
			{szName="Phúc Duyên Tinh Thạch", tbProp={6, 1, 1835, 1, 0, 0}, nCount = 3},
			{nJxb = 2e4}
		},
		tbProduct = 
		{
			szName="Bánh Kem Socola", tbProp={6, 1, 1849, 1, 0, 0}, nExpiredTime = 20090111
		}
		
	},
}


function shengdan0811_Content(nItemIndex, szDescLink)
	nItemIndex = nItemIndex or -1
	szDescLink = szDescLink or "<npc>"
	local szMsg = "<dec>"..szDescLink.."Hoạt động giáng sinh năm nay diễn ra từ 05-12-2008 đến 04-01-2009. Trong thời gian hoạt động người chơi có thể thu được hộp quà xanh thông qua đánh quái và thu được hộp quà đỏ thông qua ủy thác trên mạng. Mở các hộp quà trên, quý đồng đạo sẽ thu thập được các vật phẩm cần thiết để đổi lấy các loại bánh kem tại NPC Ông Già Tuyết. Sử dụng các loại bánh kem sẽ được kinh nghiệm và các phần quà giá trị. Ngoài ra, quý đồng đạo còn có khả năng nhận được các loại phần thưởng đặc biệt như: Tiểu Băng Tinh, Nến Trắng và Nến Xanh khi sử dụng Bánh Kem Socola<enter>Các hạ cần có đủ những vật phẩm sau đây để đổi lấy các loại Bánh Kem:<enter>"
	for i=1, getn(%tbFormulaList) do
		szMsg = szMsg..shengdan0811_MakeComposeMsg(%tbFormulaList[i]).."<enter>"
	end
	local tbSay = 
	{
		szMsg,
		"Ta đã biết rồi. /OnCancel"
	}
	CreateTaskSay(tbSay)
end

function shengdan0811_MakeComposeMsg(tbFormula, nType)
	if nType == 1 then
		return tbFormula.tbProduct.szName
	end
	local tbMaterial = tbFormula.tbMaterial
	local szMsg = nil
	for i=1, getn(tbMaterial) do
		local szName
		if tbMaterial[i].nJxb then
			szName = transferDigit2CnNum(tbMaterial[i].nJxb).." lượng"
		else
			szName = tbMaterial[i].szName.."X"..(tbMaterial[i].nCount or 1)
		end
		
		if not szMsg then
			szMsg = szName
		else
			szMsg = szMsg.."+"..szName	
		end
	end
	szMsg = szMsg.."="..tbFormula.tbProduct.szName
	return szMsg
end

function shengdan0811_MakeComposeListOpt(nItemIndex, szDescLink)
	nItemIndex = nItemIndex or -1
	szDescLink = szDescLink or "<npc>"
	local tbOpt = {}
	for i=1, getn(%tbFormulaList) do
		tinsert(tbOpt, format("Tại hạ muốn đổi %s/#shengdan0811_Compose(%d,%d, [[%s]])",shengdan0811_MakeComposeMsg(%tbFormulaList[i], 1), nItemIndex, i, szDescLink))
	end
	return tbOpt
end

function shengdan0811_Compose(nItemIndex, nId, szDescLink)
	nItemIndex = nItemIndex or -1
	szDescLink = szDescLink or "<npc>"
	local szMsg = format("<dec>"..szDescLink.."Đổi %s cần: <enter>%s, ", %tbFormulaList[nId].tbProduct.szName ,tbComposeClass:GetMaterialList(%tbFormulaList[nId].tbMaterial))
	local tbSay = 
	{
		szMsg,
		format("Xác nhận/#shengdan0811_ComposeConfirm(%d, %d)", nItemIndex, nId),
		"Hủy bỏ /OnCancel"
	}
	CreateTaskSay(tbSay)
end

function shengdan0811_ComposeConfirm(nItemIndex, nId)
	nItemIndex = nItemIndex or -1
	
	
	if tbItemJingnianshijian then
		if tbItemJingnianshijian:CheckItem(nItemIndex) ~= 1 then
			return 0
		end
	end
	--这里判断背包空间
	if ( CalcFreeItemCellCount() < 1 ) then
		Say("Hành trang của đại hiệp không đủ chỗ trống!",0);
		return
	end
	
	if tbComposeClass:Compose(%tbFormulaList[nId], "shengdan0811_Compose"..shengdan0811_MakeComposeMsg(%tbFormulaList[nId]) ) == 1 then
		if tbItemJingnianshijian then
			 tbItemJingnianshijian:ReduceUseCount(nItemIndex)
		end
		return 1
	end
	return 0
end



function OnCancel()
	
end


