-- 文件名　：yandiduihuan.lua
-- 创建者　：zhongchaolong
-- 创建时间：2008-05-14 16:38:43
--炎帝装备重铸
Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\lib\\awardtemplet.lua")
IncludeLib("ITEM")
yandiduihuan_tbItemList = 
{
--	{szName="Toại Nhân Xích Huyết Nguyên Vũ Giáp", nQuality=1, tbProp={0, 442}},
--	{szName="Toại Nhân Bách Luyện Khôi", nQuality=1, tbProp={0, 443}},
--	{szName="Toại Nhân Trục Thiên Ngoa", nQuality=1, tbProp={0, 445}},
--	{szName="Toái Nhân Kim Lũ Nhuyễn Vi Hộ Uyển", nQuality=1, tbProp={0, 446}},
--	{szName="Phục Hi Hoan ảnh Kịch", nQuality=1, tbProp={0, 455}},
--	{szName="Phục Hi Vô Lượng Tịch Tà Thủ", nQuality=1, tbProp={0, 456}},
--	{szName="Phục Hi Toái Tâm", nQuality=1, tbProp={0, 457}},
--	{szName="Nữ Oa Hồng Nhan Phát Đái", nQuality=1, tbProp={0, 463}},
--	{szName="Nữ Oa Lục Nghệ Nghê Thường Thúc Đái", nQuality=1, tbProp={0, 464}},
--	{szName="Nữ Oa Hàn Tương", nQuality=1, tbProp={0, 467}},
--	{szName="Chúc Dung Liệt Diệm Nộ Phong Trang", nQuality=1, tbProp={0, 472}},
--	{szName="Chúc Dung Kinh Chích Bất Diệt Trảo", nQuality=1, tbProp={0, 476}},
--	{szName="Chúc Dung Phá Nhật", nQuality=1, tbProp={0, 477}},
--	{szName="Thần Nông Tiêu Dương Địa Hoàng Y", nQuality=1, tbProp={0, 482}},
--	{szName="Thần Nông Nộ Lôi Đầu Hoàn", nQuality=1, tbProp={0, 483}},
--	{szName="Thần Nông Ngự Phong Lữ", nQuality=1, tbProp={0, 485}},
--	{szName="Thần Nông Trảm Nhạc", nQuality=1, tbProp={0, 487}},
}

yandiduihuan_Material = 
{
--	{szName="Phượng Minh Chùy", tbProp={6, 1, 1746}},
--	{szName="Huyền tinh khoáng thạch cấp 8", tbProp={6, 1, 147, 8}},
--	{szName="Mảnh Bổ Thiên Thạch (trung)", tbProp={6, 1, 1309}},
--	{szName="Thần bí khoáng thạch", tbProp={6, 1, 398}},
}
yandiduihuan_CostMoney = 10000000 --1QW


function yandiduihuan_CalcItemCount(tbMaterial)
	if type(tbMaterial[1]) == "table" then
		local nNeedCount = 0
		local tbNeedCount = {}
		for i = 1, getn(tbMaterial) do
			local nCount = 0
			nCount, tbNeedCount[i] = yandiduihuan_CalcItemCount(tbMaterial[i])
			nNeedCount = nNeedCount + nCount
		end
		return nNeedCount, tbNeedCount
	else
		local nCount = tbMaterial.nCount or 1
		return nCount, nCount
	end
	
end

function yandiduihuan_checkGoldItem(nCount)
	for i=1, nCount do
		local tbItem = yandiduihuan_MakeItemTable(GetGiveItemUnit(i))
		if tbItem.nQuality == 1 then
			if yandiduihuan_tbItemList ~= nil then
				for j=1,getn(yandiduihuan_tbItemList) do
					if (yandiduihuan_checkOne(yandiduihuan_tbItemList[j], tbItem) == 1) then
						return tbItem,i
					end
				end
			end
		end
	end
end


function yandiduihuan_GiveStep(nCount)

	local tbMaterial = yandiduihuan_Material
	local nNeedCount, tbNeedCount = yandiduihuan_CalcItemCount(tbMaterial)
	
	
	if nCount ~=  nNeedCount + 1 then
		Msg2Player("Bỏ vào số lượng không đúng.")
		return Say("Đại hiệp bỏ nguyên liệu vào không đúng, không thể tiến hành trùng luyện được. Nguyên liệu để trùng luyện trang bị hoàng kim Viêm Đế là 1 trang bị hoàng kim Viêm Đế, 1 Phụng Minh chùy, 1 huyền tinh cấp 8, 1 mảnh bổ thiên thạch (trung), 1000 vạn ngân lượng", 0)
	end
	
	local tbAwardItem, nCheckedId = yandiduihuan_checkGoldItem(nCount)
	
	if tbAwardItem == nil then
		Msg2Player("Bỏ trang bị viêm đế vào không phù hợp với yêu cầu.")
		return Say("Bỏ trang bị viêm đế vào không phù hợp với yêu cầu.", 0)
	end
	
	for i=1,nCount do
		if i ~= nCheckedId then
			local tbItem = yandiduihuan_MakeItemTable(GetGiveItemUnit(i))
			local nId,nItemCount = yandiduihuan_checkItem(tbMaterial, tbItem)
			if nId > 0 and tbNeedCount[nId] >= nItemCount then
				nNeedCount = nNeedCount - nItemCount
				tbNeedCount[nId] = tbNeedCount[nId] - nItemCount
			else
				Msg2Player("Bỏ vào nguyên liệu không đúng");
				return Say(format("Cung cấp cho ta nguyên liệu không đúng nên không thể trùng luyện được.  Nguyên liệu trùng luyện<color=yellow>%s<color>là 1 <color=yellow>%s<color>, 1 Phượng Minh chùy, 1 huyền tinh cấp 8, 1 bổ thiên thạch (trung), 1000 vạn ngân lượng", tbAwardItem.szName, tbAwardItem.szName), 0)
			end
		end
			
	end	
	if (nNeedCount == 0) then
		if  Pay(yandiduihuan_CostMoney) == 1 then 
			local nItemIndex = GetGiveItemUnit(nCheckedId)
			yandiduihuan_LogEquip(nItemIndex, "Trước khi trùng luyện Viêm Đế")
			for i = 1, nCount do
				RemoveItemByIndex(GetGiveItemUnit(i))
			end
			tbAwardItem.CallBack = yandiduihuan_LogEquip
			tbAwardTemplet:GiveAwardByList(tbAwardItem, "Sau khi trùng luyện Viêm Đế")
			return Say(format("Vật phẩm <color=yellow>%s<color> đã trùng luyện thành công", tbAwardItem.szName), 0)
		else
			return Say("Không đủ tiền để tiến hành trùng luyện này.", 0)
		end
				
	else
		Msg2Player("Bỏ vật phẩm vào không đúng yêu cầu");
	end
end


function yandiduihuan_MakeItemTable(nItemIndex)
	local tbItem = {}
	tbItem.szName		= GetItemName(nItemIndex)
	tbItem.nQuality		= GetItemQuality(nItemIndex);
	tbItem.nBindState	= GetItemBindState(nItemIndex);
	tbItem.nCount		= GetItemStackCount(nItemIndex) or 1
	tbItem.tbProp = {}
	if tbItem.nQuality == 0 then -- 普通物品
		tbItem.tbProp[1], tbItem.tbProp[2], tbItem.tbProp[3], tbItem.tbProp[4], tbItem.tbProp[5], tbItem.tbProp[6] = GetItemProp(nItemIndex)
	elseif tbItem.nQuality == 1 or tbItem.nQuality == 4 then --黄金 or 白金
		local nGenre = GetItemProp(nItemIndex)
		if nGenre == 7 then
			tbItem.tbProp[1] = nGenre
		else
			tbItem.tbProp[1], tbItem.tbProp[2] = 0, GetGlodEqIndex(nItemIndex)	
		end
	elseif tbItem.nQuality == 2 then -- 紫色装备
		tbItem.tbProp[1], tbItem.tbProp[2], tbItem.tbProp[3], tbItem.tbProp[4], tbItem.tbProp[5], tbItem.tbProp[6] = GetItemProp(nItemIndex)
	end
	return tbItem
end



function yandiduihuan_checkItem(tbMaterial,tbItem)	
	for i = 1, getn(tbMaterial) do
		if yandiduihuan_checkOne(tbMaterial[i], tbItem) == 1 then
			return i, tbItem.nCount
		end
	end
	return 0;
end

function yandiduihuan_checkOne(tbSrcItem, tbDecItem)
	if tbSrcItem == nil or tbDecItem == nil then
		return 0;
	end
	if tbSrcItem.tbProp == nil or tbDecItem.tbProp == nil then
		return 0;
	end
	if tbSrcItem.nQuality ~= nil and tbSrcItem.nQuality ~= tbDecItem.nQuality then
		return 0;
	end
	if tbSrcItem.nBindState ~= nil and tbSrcItem.nBindState ~= tbDecItem.nBindState then
		return 0;
	end
	local i;
	for i=1,getn(tbSrcItem.tbProp) do
		if (tbSrcItem.tbProp ~= nil) then
			if (tbSrcItem.tbProp[i] ~= tbDecItem.tbProp[i]) then
				return 0;
			end
		end
	end
	return 1;
end

function yandiduihuan_LogEquip(nItemIndex, szLogTitle)
	local nGenre, nDetailType, nParticular, nLevel, nSeries, nLuck = GetItemProp(nItemIndex);
	
	local arynMagLvl	= GetItemAllParams(nItemIndex);
	local nQuality		= GetItemQuality(nItemIndex);
	local uRandSeed		= ITEM_GetItemRandSeed(nItemIndex)
	local szItemName	= GetItemName(nItemIndex)
	
	local szLogMsg = format("%s, {%d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d,%d}", szItemName, 4,uRandSeed,nQuality,nGenre,nDetailType,nParticular,nLevel,nSeries,nLuck,unpack(arynMagLvl))
	WriteLog(format("[%s]\t%s\tName:%s\tAccount:%s\t%s",szLogTitle or "Sau khi trùng luyện Viêm Đế",GetLocalDate("%Y-%m-%d %H:%M"),GetName(), GetAccount(),szLogMsg))	
	
end


function yandiduihuan_main()
	GiveItemUI("Giao diện trùng luyện trang bị hoàng kim Viêm Đế", "1 Phụng Minh chùy, 1 huyền tinh cấp 8, 1 bổ thiên thạc (trung), 1 thần bí khoáng thạch, 1000 vạn ngân lượng, 1 trang bị hoàng kim Viêm Đế", "yandiduihuan_GiveStep", "yandiduihuan_OnCancel", 1)
end


function yandiduihuan_shuoming()
	local tbSay = 
	{
		"<dec><npc>Trùng luyện trang bị Viêm Đế, cần 1 Phụng Minh Chùy, 1 bổ thiên thạch (trung), 1 thần bí khoáng thạch, 1000 vạn ngân lượng và 1 trang bị hoàng kim Viêm Đế.<enter>Trang bị Viêm Đế dùng để trùng luyện và trang bị sau khi trùng luyện là 1 loại trang bị hoàng kim, nếu như sử dụng toái nhân xích huyết nguyên võ giáp trùng luyện thì nhất định sẽ ra trang bị toái nhân xích huyết nguyên võ và có thuộc tính ngẫu nhiên.<enter>Ngoại trừ trang sức Viêm Đế ra thì tất cả những Viêm Đế đều có thể trùng luyện.",
		"Ta đã hiểu rõ rồi/yandiduihuan_OnCancel",
	}
	CreateTaskSay(tbSay)
end

function yandiduihuan_OnCancel()
	
end