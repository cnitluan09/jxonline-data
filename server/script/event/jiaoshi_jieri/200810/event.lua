
Include("\\script\\event\\jiaoshi_jieri\\200810\\lib\\compose.lua")
Include("\\script\\event\\jiaoshi_jieri\\200810\\timectrl.lua")
Include("\\script\\event\\jiaoshi_jieri\\200810\\lib\\lib.lua")
function jiaoshi0810_DailogMain(nItemIndex, szDescLink)
	nItemIndex = nItemIndex or -1
	szDescLink = szDescLink or "<npc>"
	if not jiaoshi0810_IsActTime() then
		Talk(1,"", "Hoạt động đã kết thúc.")
		return 
	end
	
	local tbSay = 
	{
		"<dec>"..szDescLink.."Ngày Nhà Giáo Việt Nam là ngày tôn vinh công ơn của những người thầy, người cô đã góp công giáo dưỡng chúng ta nên người. Nhân dịp này, ta có nhiều món quà để tặng cho các đệ tử xuất sắc và hiếu thảo. Ngươi có muốn tham gia hoạt động này không?",
		format("Đệ tử muốn tìm hiểu nội dung của hoạt động/#jiaoshi0810_Content(%d, [[%s]])", nItemIndex, szDescLink),
		format("Đệ tử muốn tham gia hoạt động này/#jiaoshi0810_Attend(%d, [[%s]])",nItemIndex, szDescLink),
		"Đệ tử biết rồi, ta sẽ quay lại sau./OnCancel"	
	}
	CreateTaskSay(tbSay)
end

function jiaoshi0810_Attend(nItemIndex, szDescLink)
	nItemIndex = nItemIndex or -1
	szDescLink = szDescLink or "<npc>"
	local tbSay = jiaoshi0810_MakeComposeListOpt(nItemIndex, szDescLink)
	tinsert(tbSay, 1, "<dec>"..szDescLink.."Hoạt động Đáp Tạ Ân Sư diễn ra từ ngày 14-11-2008 đến 23-11-2008. Trong thời gian diễn ra sự kiện, các đệ tử có thể sử dụng các vật phẩm thu thập được trong quá trình bôn tẩu giang hồ để làm quà tặng cho Ân Sư.")
	tinsert(tbSay, "Đệ tử chỉ ghé thăm Ân Sư thôi./OnCancel")
	CreateTaskSay(tbSay)
end

local tbFormulaList = 
{
	[1] =
	{
		tbMaterial = 
		{
			{szName="Huyền tinh khoáng thạch (cấp 1)", tbProp={6, 1, 147, 1, 0, 0},nCount = 1},
			{szName="Phúc Duyên Tinh Thạch", tbProp={6, 1, 1835, 1, 0, 0},nCount = 3},
			{nJxb = 10000}
		},
		tbProduct = 
		{
			{szName="Bí Kíp Gia Truyền", tbProp={6, 1, 1834, 1, 0, 0}, nExpiredTime = 20081201},
		}
		
	},
	[2] =
	{
		tbMaterial = 
		{
			{szName="Huyền tinh khoáng thạch (cấp 2)", tbProp={6, 1, 147, 2, 0, 0},nCount = 1},
			{szName="Phúc Duyên Tinh Thạch", tbProp={6, 1, 1835, 1, 0, 0},nCount = 1},
			{nJxb = 10000}
		},
		tbProduct = 
		{
			{szName="Bí Kíp Gia Truyền", tbProp={6, 1, 1834, 1, 0, 0}, nExpiredTime = 20081201},
		}
		
	},
	[3] =
	{
		tbMaterial = 
		{
			{szName="Mật đồ thần bí ", tbProp={6, 1, 196},nCount = 1},
			{szName="Phúc Duyên Tinh Thạch", tbProp={6, 1, 1835, 1, 0, 0},nCount = 1},
			{nJxb = 40000}
		},
		tbProduct = 
		{
			{szName="Bí Kíp Gia Truyền", tbProp={6, 1, 1834, 1, 0, 0}, nExpiredTime = 20081201},
		}
		
	},
	[4] =
	{
		tbMaterial = 
		{
			{szName="Mật đồ thần bí ", tbProp={6, 1, 196}, nCount = 10},
			{nJxb = 40000}
		},
		tbProduct = 
		{
			{szName="Bí Kíp Gia Truyền", tbProp={6, 1, 1834, 1, 0, 0}, nExpiredTime = 20081201},
		}
		
	}
}


function jiaoshi0810_Content(nItemIndex, szDescLink)
	nItemIndex = nItemIndex or -1
	szDescLink = szDescLink or "<npc>"
	local szMsg = "<dec>"..szDescLink.."Ta chỉ mong sớm được gặp lại các đệ tử của ta để thoả lòng mong nhớ nhớ bấy lâu. Ta không cần đến những món quà cao sang mà chỉ mong nhận được những món quà thật giản dị, đó là bằng chứng cho những thành tích trong quá trình rèn luyện của các đệ tử.<enter>"
	for i=1, getn(%tbFormulaList) do
		szMsg = szMsg..jiaoshi0810_MakeComposeMsg(%tbFormulaList[i]).."<enter>"
	end
	local tbSay = 
	{
		szMsg,
		"Đệ tử rõ rồi, đa tạ ân sư!/OnCancel"
	}
	CreateTaskSay(tbSay)
end

function jiaoshi0810_MakeComposeMsg(tbFormula)
	local tbMaterial = tbFormula.tbMaterial
	local szMsg = nil
	for i=1, getn(tbMaterial) do
		local szName
		if tbMaterial[i].nJxb then
			szName = jiaoshi0810_TransferDigit2CnNum(tbMaterial[i].nJxb).." lượng"
		else
			szName = tbMaterial[i].szName.."X"..(tbMaterial[i].nCount or 1)
		end
		
		if not szMsg then
			szMsg = szName
		else
			szMsg = szMsg.."+"..szName	
		end
		
	end
	return szMsg
end

function jiaoshi0810_MakeComposeListOpt(nItemIndex, szDescLink)
	nItemIndex = nItemIndex or -1
	szDescLink = szDescLink or "<npc>"
	local tbOpt = {}
	for i=1, getn(%tbFormulaList) do
		tinsert(tbOpt, format("%s/#jiaoshi0810_Compose(%d,%d, [[%s]])",jiaoshi0810_MakeComposeMsg(%tbFormulaList[i]), nItemIndex, i, szDescLink))
	end
	return tbOpt
end

function jiaoshi0810_Compose(nItemIndex, nId, szDescLink)
	nItemIndex = nItemIndex or -1
	szDescLink = szDescLink or "<npc>"
	local szMsg = format("<dec>"..szDescLink.."Đổi %s cần: <enter>%s, ", %tbFormulaList[nId].tbProduct[1].szName ,jiaoshi0810_ComposeClass:GetMaterialList(%tbFormulaList[nId].tbMaterial))
	local tbSay = 
	{
		szMsg,
		format("Xác nhận/#jiaoshi0810_ComposeConfirm(%d, %d)", nItemIndex, nId),
		"Hủy bỏ /OnCancel"
	}
	CreateTaskSay(tbSay)
end

function jiaoshi0810_ComposeConfirm(nItemIndex, nId)
	nItemIndex = nItemIndex or -1
	
	
	if tbItemJingnianshijian then
		if tbItemJingnianshijian:CheckItem(nItemIndex) ~= 1 then
			return 0
		end
	end
	
	
	if jiaoshi0810_ComposeClass:Compose(%tbFormulaList[nId], "jiaoshi0810_Compose"..jiaoshi0810_MakeComposeMsg(%tbFormulaList[nId]) ) == 1 then
		if tbItemJingnianshijian then
			 tbItemJingnianshijian:ReduceUseCount(nItemIndex)
		end
		return 1
	end
	return 0
end



function OnCancel()
	
end


