-- 文件名　：makesnowman.lua
-- 创建者　：zhongchaolong
-- 创建时间：2007-11-23 10:56:30

Include("\\script\\event\\xmas07_makesnowman\\head.lua")
Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\lib\\basic.lua");
function main()
	xmas07_makeSnowMan_main()
end
function xmas07_makeSnowMan_main()
	if xmas07_makeSnowMan_isActPeriod() == 0 then
		Say(format("Hoạt động <color=yellow>%s<color> đã kết thúc!",xmas07_makeSnowMan_ActName),0)
		return 0;
	end
	local tbDialog =
	{
		"<dec><npc>Ha ha, giáng sinh vui vẻ!",
		"Ta muốn tìm hiểu nội dung hoạt động/xmas07_makeSnowMan_Content",
		"Ta muốn tạo người tuyết./xmas07_makeSnowMan_wantCompose",
		"Kết thúc đối thoại/OnCancel",
	}

	CreateTaskSay(tbDialog)
end
function xmas07_makeSnowMan_Content()
	local tbDialog =
	{
		"<dec><npc>Từ <color=red>0h00 ngày 08-12-2007 đến 24h00 ngày 13-01-2008<color>, các võ lâm nhân sỹ khi đánh quái sẽ có cơ hội nhặt được <color=yellow>“Hộp quà giáng sinh”<color>, mở hộp quà giáng sinh sẽ ngẫu nhiên nhận được nguyên liệu tạo người tuyết. Sau khi thu thập đủ nguyên liệu có thể đến đây để chế tạo <color=yellow>Người Tuyết <color> các loại.<enter>ở khu vực bên ngoài thành, sử dụng  “Hoàng Tuyết Nhân”, “Tử Tuyết Nhân” hoặc “Lục Tuyết Nhân” có thể nhận được <color=red>1000000 điểm kinh nghiệm<color> và 1 <color=red>vật phẩm ngẫu nhiên<color>, dĩ nhiên nếu may mắn có thể gọi ra <color=yellow>Boss Tuyết Nhân<color>, đánh bại Boss Tuyết Nhân sẽ có cơ hội nhận được phần thưởng có giá trị.",
		"Ha ha, ta hiểu rồi/xmas07_makeSnowMan_main"
	}
	CreateTaskSay(tbDialog)
end
function xmas07_makeSnowMan_wantCompose()
	local tbDialog = 
	{
		"<dec><npc>Các võ lâm nhân sỹ khi đánh quái sẽ có cơ hội nhặt được <color=yellow>Băng Tinh<color> hệ kim, mộc, thủy, hỏa, thổ. Sử dụng các loại băng tinh khác nhau sẽ chế tạo được Người Tuyết khác nhau, đại hiệp muốn loại nào?",
		"Ta muốn chế tạo 'Hoàng Tuyết Nhân'/#xmas2007_makeSnowMan_compose([[Yellow]])",
		"Ta muốn chế tạo 'Tử Tuyết Nhân'/#xmas2007_makeSnowMan_compose([[Purple]])",
		"Ta muốn chế tạo 'Lục Tuyết Nhân'/#xmas2007_makeSnowMan_compose([[Green]])",
		"Lúc khác quay lại/OnCancel"
	}
	CreateTaskSay(tbDialog)
end
xmas2007_makeSnowMan_tbItem =
{
	{1, {6,1,1634,1,0,0}, "Hoàng Tuyết Nhân"},
	{1, {6,1,1635,1,0,0}, "Tử Tuyết Nhân"},
	{1, {6,1,1636,1,0,0}, "Lục Tuyết Nhân"},
}
xmas2007_makeSnowMan_tbMaterial =
{
	{0, {6,1,1633,nil,nil,nil}, "Ngũ Sắc Băng Tinh"},
	{0, {6,1,1628,nil,nil,nil}, "Kim Băng Tinh"},
	{0, {6,1,1629,nil,nil,nil}, "Mộc Băng Tinh"},
	{0, {6,1,1630,nil,nil,nil}, "Thủy Băng Tinh"},
	{0, {6,1,1631,nil,nil,nil}, "Hỏa Băng Tinh"},
	{0, {6,1,1632,nil,nil,nil}, "Thổ Băng Tinh"},
}
xmas2007_makeSnowMan_Recipe =
{
	Yellow	= {tbItemList = {1,2,3,4,5,6}, nMoney = 0, tbResult = xmas2007_makeSnowMan_tbItem[1]},		--1五色冰晶 + 2 金冰晶 + 3 木冰晶 + 4 水冰晶 + 5 火冰晶 + 6 土冰晶
	Purple	= {tbItemList = {0,2,3,4,5,6}, nMoney = 0, tbResult = xmas2007_makeSnowMan_tbItem[2]},		--0五色冰晶 + 2 金冰晶 + 3 木冰晶 + 4 水冰晶 + 5 火冰晶 + 6 土冰晶
	Green	= {tbItemList = {0,2,3,4,5,6},nMoney = 100000, tbResult = xmas2007_makeSnowMan_tbItem[3]},	--10 万两 + 0五色冰晶 + 2 金冰晶 + 3 木冰晶 + 4 水冰晶 + 5 火冰晶 + 6 土冰晶
}

function xmas2007_makeSnowMan_ComposeConfirm(szSelect)
	local tbMaterial = xmas2007_makeSnowMan_tbMaterial;
	local szMaterialList = nil;
	for i=1,getn(tbMaterial) do
		tbMaterial[i][1] = xmas2007_makeSnowMan_Recipe[szSelect].tbItemList[i];
		if tbMaterial[i][1] ~= 0 then
			if not szMaterialList then
				szMaterialList = format("<color=red>%d<color> <color=yellow>%s<color>",tbMaterial[i][1],tbMaterial[i][3])
			else
				szMaterialList = format("%s, <color=red>%d<color> <color=yellow>%s<color>",szMaterialList,tbMaterial[i][1],tbMaterial[i][3])
			end
		end
	end
	local tbAwardItem = xmas2007_makeSnowMan_Recipe[szSelect].tbResult
	local nMoney = xmas2007_makeSnowMan_Recipe[szSelect].nMoney;
	
	if xmas2007_makeSnowMan_CheckMaterial(tbMaterial) ~= 1 then
		Say(format("Đại hiệp không có đủ nguyên liệu, cần phải có %s mới có thể chế tạo được.",szMaterialList), 1 , "Thật ngại quá, ta sẽ quay lại sau./OnCancel")
		return 0;
	end
	if Pay(nMoney) == 0 then
		Say(format("Không được rồi, không mang theo đủ tiền, cần có <color=yellow>%d<color> lượng",nMoney),0)
		return 0;
	end
	if nMoney ~= 0 then
		Msg2Player(format("Tiêu phí <color=yellow>%d<color> lượng",nMoney))
	end
	if xmas2007_makeSnowMan_ConsumeMaterial(tbMaterial) ~= 1 then
		Say("Chế tạo thất bại, mất đi một số nguyên liệu.",0)
		return 0;
	end
	xmas2007_SnowManItem_AddItem(tbAwardItem[3],tbAwardItem[2]);
	Say(format("Ông già Tuyết: Ha ha, <color=yellow>%s<color> đã chế tạo thành công, hãy nhận lấy!",tbAwardItem[3]))
end
function xmas2007_makeSnowMan_compose(szSelect)
	local tbMaterial = xmas2007_makeSnowMan_tbMaterial;
	local szMaterialList = nil;
	for i=1,getn(tbMaterial) do
		tbMaterial[i][1] = xmas2007_makeSnowMan_Recipe[szSelect].tbItemList[i];
		if tbMaterial[i][1] ~= 0 then
			if not szMaterialList then
				szMaterialList = format("<color=red>%d<color> <color=yellow>%s<color>",tbMaterial[i][1],tbMaterial[i][3])
			else
				szMaterialList = format("%s, <color=red>%d<color> <color=yellow>%s<color>",szMaterialList,tbMaterial[i][1],tbMaterial[i][3])
			end
		end
	end
	local tbAwardItem = xmas2007_makeSnowMan_Recipe[szSelect].tbResult
	local nMoney = xmas2007_makeSnowMan_Recipe[szSelect].nMoney;
	if nMoney ~= 0 then 
		szMaterialList = format("%s, cần phải có <color=yellow>%d<color> lượng",szMaterialList,nMoney)
	end
	local tbNpcSay =
	{
		format("<dec><npc>Chế tạo <color=yellow>%s<color>, cần có: %s.",tbAwardItem[3],szMaterialList),
		format("Chế tạo người Tuyết/#xmas2007_makeSnowMan_ComposeConfirm([[%s]])",szSelect),
		"Để ta chuẩn bị đã/OnCancel",
	}
	CreateTaskSay(tbNpcSay)
end

function xmas2007_makeSnowMan_CheckMaterial(tbMaterial)
	for i=1,getn(tbMaterial) do
		local tbItem =  tbMaterial[i]
		local nLevel = tbItem[2][4] or -1
		if tbItem[1] > 0 and CalcEquiproomItemCount(tbItem[2][1],tbItem[2][2],tbItem[2][3],nLevel) < tbItem[1] then
			return 0;
		end
	end
	return 1;
end

function xmas2007_makeSnowMan_ConsumeMaterial(tbMaterial)
	for i=1,getn(tbMaterial) do
		local tbItem =  tbMaterial[i]
		local nLevel = tbItem[2][4] or -1
		--print(tbItem[1],tbItem[2][1],tbItem[2][2],tbItem[2][3],nLevel)
		if tbItem[1] > 0 and ConsumeEquiproomItem(tbItem[1],tbItem[2][1],tbItem[2][2],tbItem[2][3],nLevel) ~= 1 then
			return 0;
		end
	end
	return 1;
end

function OnCancel()
end