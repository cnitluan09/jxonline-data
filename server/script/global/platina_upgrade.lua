Include("\\script\\global\\platina_head.lua");
Include("\\script\\lib\\basic.lua");
local nOpenLevel = 7
function platina_main()
	local aryDescribe = {
	"<dec><npc>Trước kia, ta từng giúp quan phủ dùng các <color=yellow>mảnh Bổ Thiên Thạch<color> để chế tạo ra thần binh lợi khí. Nếu như <sex>có thể tìm ra<color=yellow>mảnh Bổ Thiên Thạch<color> này, ta có thể giúp ngươi chế tạo trang bị Bạch Kim, nhất định không thể thiếu vật liệu này.",
	"Ta muốn thăng cấp cho trang bị Bạch Kim này/upgrade_paltinaequip",
	"Ta muốn chế tạo trang bị Hoàng Kim thành trang bị Bạch Kim/upgrade_goldformplatina",
	"Cách thu thập mảnh Bổ Thiên Thạch/about_aerolite",
	"Trang bị Bạch Kim là gì/about_platina",
	"Để ta suy nghĩ kỹ lại xem/cancel",
	};
	CreateTaskSay(aryDescribe);
end;

----将黄金装备打造成白金装备
function upgrade_goldformplatina()
	CreateTaskSay({
		"<dec><npc>Nâng cấp trang bị hoàng kim lên bạch kim nguyên liệu cần có: 1 bổ thiên thạch (trung), 1 huyền tinh khoáng thạch cấp 8, 1 thần bí khoáng thạch và 1000 vạn lượng. Bổ thiên thạch có thể dùng điểm vinh dự hoặc mua tại Kỳ Trân Các. Chuẩn bị xong tất cả nguyên liệu thì chúng ta có thể bắt đầu công việc chế tạo trang bị.<enter> Nếu như ngươi muốn biết sau khi nâng cấp thành trang bị bạch kim có thuộc tính như thế nào, thì cứ đưa trang bị hoàng kim cho ta sẽ biết ngay.",
		"Ta muốn xem thuộc tính của trang bị Bạch Kim sau khi nâng cấp từ trang bị Hoàng Kim này./want_upgoldeq_preview",
		"Có thể giúp ta chế tạo trang bị này thành trang bị Bạch Kim được không?/want_upgoldeq",
		"ta nghĩ lại xem /cancel"
	});
end;

function want_upgoldeq_preview()
	GiveItemUI("Xem qua chế tạo trang bị Bạch Kim", "Đặt trang bị Hoàng Kim muốn chế tạo vào hộp đựng vật phẩm.", "do_upgoldeq_preview", "cancel",1);
end;

function do_upgoldeq_preview(nItemCount)
	local tbDialog =
	{
		"",
		"Để ta thử lại xem/want_upgoldeq_preview",
		"Thật ngại quá, ta sẽ quay lại sau./cancel"
	};
	
	if (nItemCount ~= 1) then
		tbDialog[1] = "<dec><npc>Đại hiệp bỏ số lượng vật phẩm không đúng.";
		CreateTaskSay(tbDialog);
		return
	end

	-- 判断黄金装备是否符合要求
	local nCurItemIdx = GetGiveItemUnit(nItemCount);
	local bSuccess, szErrorMsg, nComposeEntryIdx = fit_formed_eq(nCurItemIdx);
	
	if (bSuccess == 0) then
		tbDialog[1] = szErrorMsg;
		return
	end
	
	
	-- 预览
	local szDesc = preview_eq_format(nCurItemIdx);
	CreateTaskSay({"<dec><npc>Trang bị Bạch Kim hoàn thành là <color=yellow>"..TB_PLATINAEQ_GOLDEQ[nComposeEntryIdx][4]..", thuộc tính như sau: <enter>"..szDesc,
		"Giúp ta xem trang bị Bạch Kim hoàn thành từ những trang bị khác sẽ như thế nào./want_upgoldeq_preview",
		"Có thể giúp ta chế tạo trang bị này thành trang bị Bạch Kim được không/want_upgoldeq",
		"Ta biết rồi, xin đa tạ./cancel"});
end;

function want_upgoldeq()
	GiveItemUI("Chế tạo trang bị Bạch Kim", "Mang trang bị Hoàng Kim ngươi muốn chế tạo và 1 mảnh Bổ Thiên Thạch (trung), 1 Huyền Tinh Khoáng Thạch cấp 8, và 1 Thần bí khoáng thạch vào hộp vật phẩm dưới đây. Chế tạo cần tiêu phí 1000 vạn lượng, ngươi chuẫn bị kỹ chưa?", "do_upgoldeq_process", "cancel",1);
end;

function do_upgoldeq_process(nItemCount)
	local tbDialog =
	{
		"",
		"Để ta thử lại xem/want_upgoldeq",
		"Thật ngại quá, ta sẽ quay lại sau./cancel"
	};

	local nComposeEntryIdx	= 0;
	local nEquipItemIdx		= 0;
	local nSrcItemValueSum	= 0;
	local tbMaterialIdx		= {};
	
	local tb_material = {};
	for szkey, tb_item in tb_gold2planita_material do
		tb_material[szkey] = {};
		tb_material[szkey][1] = 0;
	end
	
	for i = 1, nItemCount do
		local nCurItemIdx 		= GetGiveItemUnit(i);
		local nCurItemName 		= GetItemName(nCurItemIdx);
		local nCurItemQuality	= GetItemQuality(nCurItemIdx);
		local tbCurItemProp 	= pack(GetItemProp(nCurItemIdx));
		
		-- 黄金装备
		if (nCurItemQuality == 1) then
			
			-- 只能放入一件黄金装备
			if (nComposeEntryIdx ~= 0) then
				tbDialog[1] = "<dec><npc>Rốt cuộc ngươi muốn chế tạo trang bị Hoàng Kim nào? Ta không hoa mắt chứ?";
				CreateTaskSay(tbDialog);
				return
			end
			
			-- 判断黄金装备是否符合条件
			local bSuccess, szErrorMsg, nEqEntryIdx	= fit_formed_eq(nCurItemIdx);
			if (bSuccess == 0) then
				tbDialog[1] = szErrorMsg;
				CreateTaskSay(tbDialog);
				return
			end

			nEquipItemIdx	= nCurItemIdx;
			nComposeEntryIdx= nEqEntryIdx;
			
		else
			
			local bSuccess, szErrorMsg = fit_formed_material(nCurItemIdx, tb_gold2planita_material, nEquipItemIdx);
			if (bSuccess == 0) then
				tbDialog[1] = szErrorMsg;
				CreateTaskSay(tbDialog);
				return
			end
			
			local szItemKey = tbCurItemProp[1]..","..tbCurItemProp[2]..","..tbCurItemProp[3];
			tb_material[szItemKey][1] = tb_material[szItemKey][1] + GetItemStackCount(nCurItemIdx);
			tbMaterialIdx[getn(tbMaterialIdx) + 1] = nCurItemIdx;
		end
	end
	
	-- 必须要有件黄金装备
	if (nComposeEntryIdx == 0) then
		tbDialog[1] = "<dec><npc>Nếu muốn ta giúp ngươi, hãy giao trang bị đó cho ta.";
		CreateTaskSay(tbDialog);
		return
	end
	
	-- 必需材料的个数必须满足要求
	for szkey, tb_item in tb_gold2planita_material do
		if (tb_item.nCount) then
			if (tb_material[szkey][1] ~= tb_item.nCount) then
				tbDialog[1] = "<dec><npc>Muốn chế tạo trang bị này, tối thiểu ta cũng cần <color=yellow>"..tb_item.nCount.."cái"..tb_item.szName.."<color>, đặt nhiều quá sẽ thiệt thòi cho ngươi, nhưng ít quá thì ta không chế tạo được."
				CreateTaskSay(tbDialog);
				return
			end
		end
	end

	do_upgrade_platina(nEquipItemIdx, TB_PLATINAEQ_GOLDEQ[nComposeEntryIdx][4], tbMaterialIdx, tb_material, 1);
end

----白金装备升级
function upgrade_paltinaequip()
	CreateTaskSay({
		"<dec><npc>Thăng cấp thành trang bị Bạch Kim yêu cầu những vật liệu sau: 1 mảnh <color=yellow>Bổ Thiên Thạch (trung)<color> và 1000 vạn lượng. Có thể dùng điểm vinh dự để đổi mảnh Bổ Thiên Thạch, ngươi đã chuẩn bị sẵn sàng rồi, chúng ta có thể bắt đầu.<enter><color=red>Thăng cấp trang bị Bạch Kim sẽ có rủi ro nhất định, nếu như thất bại thì những vật liệu và 1000 vạn sẽ bị mất.<color><enter>Nếu ngươi muốn biết thuộc tính trang bị Bạch Kim hoàn thành như thế nào có thể mang trang bị Hoàng Kim đến đây cho ta xem thử.",
		"Ta muốn xem thuộc tính trang bị Bạch Kim hoàn thành./#want_upplatinaeq(1)",
		"Có thể giúp ta thăng cấp trang bị này không/#want_upplatinaeq(0)",
		"ta nghĩ lại xem /cancel"
	});
end;

function want_upplatinaeq(bPreview)
	if (bPreview == 1) then
		GiveItemUI("Xem quá trình thăng cấp trang bị Bạch Kim", "Hãy đặt trang bị Bạch Kim muốn thăng cấp và mảnh Bổ Thiên Thạch vào hộp vật phẩm.", "do_upplatinaeq_preview", "cancel",1);
	else
		GiveItemUI("Thăng cấp trang bị Bạch Kim", "Hãy đặt trang bị Bạch Kim muốn thăng cấp và mảnh Bổ Thiên Thạch vào hộp vật phẩm, thăng cấp tiêu tốn 1000 vạn lượng.", "do_upplatinaeq_process", "cancel",1);
	end;
end;

function do_upplatinaeq_preview(nItemCount)
	local tbDialog =
	{
		"",
		"Để ta thử lại xem/#want_upplatinaeq(1)",
		"Thật ngại quá, ta sẽ quay lại sau./cancel"
	};
	
	local nComposeEntryIdx	= 0;
	local nEquipItemIdx		= 0;
	local nSrcItemValueSum	= 0;
	
	local tb_enhanceitem_count = {};
	for szkey, tb_item in tb_upgrade_material do
		tb_enhanceitem_count[szkey] 	= {};
		tb_enhanceitem_count[szkey][1] 	= 0;
	end;
	 
	for i = 1, nItemCount do
		local nCurItemIdx 		= GetGiveItemUnit(i);
		local nCurItemQuality	= GetItemQuality(nCurItemIdx);
		local tbCurItemProp 	= pack(GetItemProp(nCurItemIdx));

		if (nCurItemQuality == 4) then
			
			if (nComposeEntryIdx ~= 0) then
				tbDialog[1] = "<dec><npc>Rốt cuộc ngươi muốn nâng cấp thành trang bị bạch kim nào? Có phải ta đang hoa mắt chăng?";
				CreateTaskSay(tbDialog);
				return
			end
			
			local bSuccess, szErrorMsg, nEqEntryIdx	= fit_formed_eq(nCurItemIdx);
			if (bSuccess == 0) then
				tbDialog[1] = szErrorMsg;
				CreateTaskSay(tbDialog);
				return
			end

			nEquipItemIdx	= nCurItemIdx;
			nComposeEntryIdx= nEqEntryIdx;
		else
			local bSuccess, szErrorMsg = fit_formed_material(nCurItemIdx, tb_upgrade_material, nEquipItemIdx);
			if (bSuccess == 0) then
				tbDialog[1] = szErrorMsg;
				CreateTaskSay(tbDialog);
				return
			end
			
			local szItemKey = tbCurItemProp[1]..","..tbCurItemProp[2]..","..tbCurItemProp[3];
			if (tb_upgrade_material[szItemKey]["nValue"]) then
				nSrcItemValueSum = nSrcItemValueSum + tb_upgrade_material[szItemKey]["nValue"] * GetItemStackCount(nCurItemIdx);
			end
			
			tb_enhanceitem_count[szItemKey][1] = tb_enhanceitem_count[szItemKey][1] + GetItemStackCount(nCurItemIdx);
		end
	end
	
	if (nComposeEntryIdx == 0) then
		tbDialog[1] = "<dec><npc>Hãy đưa cho ta trang bị cần nâng cấp thành bạch kim, nếu không thì làm sao ta biết cách nâng cấp bây giờ?";
		CreateTaskSay(tbDialog);
		return
	end

	local nUpGradeProb = nSrcItemValueSum / (TB_PLATINAEQ_GOLDEQ[nComposeEntryIdx][3] * TB_PLATINAEQ_UPGRADERATE[GetPlatinaLevel(nEquipItemIdx)]);	
	if (nUpGradeProb >= 1) then
		nUpGradeProb = 1;
	elseif (nUpGradeProb >= 0.9999) then
		nUpGradeProb = 0.9999;
	end
	
	local szDesc = preview_eq_format(nEquipItemIdx);
	CreateTaskSay({format("<dec><npc>Theo như kinh nghiệm của ta, trang bị bạch kim này có <color=yellow>%5.2f%%<color>  khả năng nâng lên cấp kế tiếp và có thuộc tính: <enter>%s", nUpGradeProb*100, szDesc),
					"Giúp ta xem trang bị Bạch Kim hoàn thành từ những trang bị khác sẽ như thế nào./#want_upplatinaeq(1)",
					"Có thể giúp ta chế tạo trang bị này thành trang bị Bạch Kim được không/#want_upplatinaeq(0)",
					"Ta biết rồi, xin đa tạ./cancel"});
end

function do_upplatinaeq_process(nItemCount)
	local tbDialog =
	{
		"",
		"Để ta thử lại xem/#want_upplatinaeq(0)",
		"Thật ngại quá, ta sẽ quay lại sau./cancel"
	};
	
	local nComposeEntryIdx 	= 0;
	local nEquipItemIdx 	= 0;
	local nSrcItemValueSum 	= 0;
	local nUpGradeProb 		= 0;
	local tbMaterialIdx		= {};

	local tb_enhanceitem_count = {};
	for szkey, tb_item in tb_upgrade_material do
		tb_enhanceitem_count[szkey]		= {};
		tb_enhanceitem_count[szkey][1] 	= 0;
	end
	
	-- 先遍历一遍 找到需要升级的白金装备或者需要打造的黄金装备
	for i = 1, nItemCount do
		local nCurItemIdx 		= GetGiveItemUnit(i);
		local nCurItemQuality	= GetItemQuality(nCurItemIdx);
		local tbCurItemProp 	= pack(GetItemProp(nCurItemIdx));

		if (nCurItemQuality == 4) then
			if (nComposeEntryIdx ~= 0) then
				tbDialog[1] = "<dec><npc>Rốt cuộc ngươi muốn nâng cấp thành trang bị bạch kim nào? Có phải ta đang hoa mắt chăng?";
				CreateTaskSay(tbDialog);
				return
			end
			
			local bSuccess, szErrorMsg, nEqEntryIdx	= fit_formed_eq(nCurItemIdx);
			if (bSuccess == 0) then
				tbDialog[1] = szErrorMsg;
				CreateTaskSay(tbDialog);
				return
			end

			nEquipItemIdx	= nCurItemIdx;
			nComposeEntryIdx= nEqEntryIdx;
		end
	end
	
	if (nComposeEntryIdx == 0) then
		tbDialog[1] = "<dec><npc>Nếu muốn ta giúp ngươi, hãy giao trang bị đó cho ta.";
		CreateTaskSay(tbDialog);
		return
	end
	
	-- 校验材料是否匹配
	for i = 1, nItemCount do
		local nCurItemIdx 		= GetGiveItemUnit(i);
		local nCurItemQuality	= GetItemQuality(nCurItemIdx);
		local nCurItemName 		= GetItemName(nCurItemIdx);
		local tbCurItemProp		= pack(GetItemProp(nCurItemIdx));

		if (nCurItemQuality ~= 4) then
			local bSuccess, szErrorMsg = fit_formed_material(nCurItemIdx, tb_upgrade_material, nEquipItemIdx);
			if (bSuccess == 0) then
				tbDialog[1] = szErrorMsg;
				CreateTaskSay(tbDialog);
				return
			end
				
			local szItemKey = tbCurItemProp[1]..","..tbCurItemProp[2]..","..tbCurItemProp[3];
			if (tb_upgrade_material[szItemKey]["nValue"]) then
				nSrcItemValueSum = nSrcItemValueSum + tb_upgrade_material[szItemKey]["nValue"] * GetItemStackCount(nCurItemIdx);
			end
			
			tbMaterialIdx[getn(tbMaterialIdx) + 1] = nCurItemIdx;
			tb_enhanceitem_count[szItemKey][1] = tb_enhanceitem_count[szItemKey][1] + GetItemStackCount(nCurItemIdx);
		end
	end
	
	for szkey, tb_item in tb_upgrade_material do
		if (tb_item.nCount) then
			if (tb_item.nUpgradeLevel and tb_item.nUpgradeLevel ~= GetPlatinaLevel(nEquipItemIdx)) then
			elseif(tb_item.nCount ~= tb_enhanceitem_count[szkey][1]) then
				tbDialog[1] = "<dec><npc>Muốn chế tạo trang bị này ta chỉ cần <color=yellow>"..tb_item.nCount.."cái"..tb_item.szName.."<color>, đặt nhiều quá sẽ thiệt thòi cho ngươi, nhưng ít quá thì ta không chế tạo được."
				CreateTaskSay(tbDialog);
				return
			end
		end
	end
	
	nUpGradeProb = nSrcItemValueSum / (TB_PLATINAEQ_GOLDEQ[nComposeEntryIdx][3] * TB_PLATINAEQ_UPGRADERATE[GetPlatinaLevel(nEquipItemIdx)]);	
	if (nUpGradeProb >= 1) then
		nUpGradeProb = 1;
	elseif (nUpGradeProb >= 0.9999) then
		nUpGradeProb = 0.9999;
	end
	
	do_upgrade_platina(nEquipItemIdx, TB_PLATINAEQ_GOLDEQ[nComposeEntryIdx][4], tbMaterialIdx, tb_enhanceitem_count, nUpGradeProb);
end;
----将黄金装备打造成白金装备 END


function getItemAllMagicList(nItemIdx)
	local tb_magic = {};
	for i = 1, 6 do
		tb_magic[getn(tb_magic) + 1] = pack(GetItemMagicAttrib(nItemIdx, i));
	end;
	return tb_magic;
end;

function about_aerolite()
	CreateTaskSay({
		"mảnh Bổ Thiên Thạch là bảo vật của trời đất, chốn nhân gian khó tìm. Tuy nhiên, ngươi có thể đến  <color=yellow>Sứ giả liên đấu<color> hỏi xem thế nào, nếu ngươi có <color=yellow>Điểm vinh dự<color> thì có thể mua được. Cũng có thể ghé vào <color=yellow>Kỳ Trân Các<color> xem thử.",
		"Ta biết rồi!/cancel",
	});
end;

function about_platina()
	CreateTaskSay({"<dec><npc>Thuộc tính của trang bị Bạch Kim sẽ do thuộc tính của trang bị Hoàng Kim chế tạo quyết định. Thuộc tính trang bị Hoàng Kim càng tốt thì trang bị Bạch Kim tạo thành sẽ càng tốt. Nếu không hài lòng với trang bị Hoàng Kim hiện tại, ta kiến nghị hãy tìm trang bị Hoàng Kim khác.", "Kết thúc đối thoại/cancel"});
end;


-- new func
-- 判断给予界面中的白金或者黄金装备是否是存在并且唯一
function fit_formed_eq(nCurItemIdx)	
	local nCurItemQuality	= GetItemQuality(nCurItemIdx);
	local nExpiredTime 		= ITEM_GetExpiredTime(nCurItemIdx);
	local tbCurItemProp 	= pack(GetItemProp(nCurItemIdx));
	
	local szErrorMsg 		= "";	
	local szGetEquipIDFunc 	= "";
	local nComposeEntryIdx	= 0;
	local szEqType			= "";
	if (nCurItemQuality == 1) then
		szGetEquipIDFunc = "GetGlodEqIndex";
		szEqType	= "Trang bị Hoàng Kim";
	else
		szGetEquipIDFunc = "GetPlatinaEquipIndex";
		szEqType	= "Trang bị Bạch Kim";
	end

	if (tbCurItemProp[1] ~= 0) then	--如果不是装备(可能是损坏装备)
		szErrorMsg = format("<dec><npc>Chỉ cần đưa cho ta %s chế tạo trang bị bạch kim là đủ, những thứ khác ngươi hãy thu lại.", szEqType);
		return 0, szErrorMsg
	end
	
	if (nExpiredTime > 0) then -- 有保质期的装备，不能！
		szErrorMsg = "<dec><npc>Trang bị có <color=fire>thời hạn sử dụng<color> thì không thể rèn được.";
		return 0, szErrorMsg
	end
	
	for szkey, tb_item in TB_PLATINAEQ_GOLDEQ do
		if (szkey == getglobal(szGetEquipIDFunc)(nCurItemIdx)) then
			nComposeEntryIdx = szkey;
			break;
		end
	end                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
	if (nComposeEntryIdx == 0) then
		szErrorMsg = format("<dec><npc>Rất tiếc, với kinh nghiệm hiện tại của ta thì không thể chế tạo được <color=yellow>%s<color>.", GetItemName(nCurItemIdx));
		return 0, szErrorMsg
	end
	
	
	if (nCurItemQuality == 4 and GetPlatinaLevel(nCurItemIdx) >= %nOpenLevel) then
		szErrorMsg = "<dec><npc>Với sức hiện tại của ta chỉ có thể giúp ngươi cường hóa trang bị này đến cấp này thôi, nhưng mà sau này ta có thể giúp ngươi tu luyện tiếp. Cứ tin ta đi rồi sẽ có một ngày ta sẽ giúp ngươi cường hóa món đồ này lên, đến lúc đó ngươi hãy quay lại gặp ta nhé!";
		return 0, szErrorMsg
	end;
	
	
	if (nCurItemQuality == 4 and GetPlatinaLevel(nCurItemIdx) >= 10) then
		szErrorMsg = "<dec><npc>Trang bị này đã đạt đẳng cấp cao nhất, không cần phải thăng cấp nữa.";
		return 0, szErrorMsg
	end;
	
	return 1, szErrorMsg, nComposeEntryIdx;
end

-- 判断给予界面中放入的材料是否合理（如果是预览，只要判断有价值量的材料是否都在（无价值量但是打造所需的材料不用管），如果是打造，则都要判断）
-- 参数：材料Idx，是否为预览，材料table，黄金装备idx
function fit_formed_material(nCurItemIdx, tb_material, nPlatinaIdx)
	local szErrorMsg	= "";
	local tbCurItemProp	= pack(GetItemProp(nCurItemIdx));
	local szItemKey		= tbCurItemProp[1]..","..tbCurItemProp[2]..","..tbCurItemProp[3];

	if (tb_material[szItemKey] == nil)  then
		szErrorMsg = "<dec><npc>Đại hiệp bỏ nguyên liệu vào không đúng như yêu cầu";
		return 0, szErrorMsg;
	end
	
	if (tb_material[szItemKey].nItemLevel) then
		if (tbCurItemProp[4] ~= tb_material[szItemKey]["nItemLevel"]) then
			szErrorMsg = format("<dec><npc>Cấp trang bị của %s hình như là không đúng thì phải.", GetItemName(nCurItemIdx));
			return 0, szErrorMsg;
		end
	end
	if (tb_material[szItemKey]["nUpgradeLevel"]) then
		if (GetPlatinaLevel(nPlatinaIdx) ~= tb_material[szItemKey]["nUpgradeLevel"]) then
			szErrorMsg = "<dec><npc>Nâng cấp trang bị bạch kim này có nguyên liệu không đúng như yêu cầu";
			return 0, szErrorMsg;
		end
	end
	
	return 1, szErrorMsg;
end

-- 预览的格式
function preview_eq_format(nCurItemIdx)
	local tbPlatinaMagicAttrib	= {};
	if (GetItemQuality(nCurItemIdx) == 4) then
		tbPlatinaMagicAttrib = pack(PreviewPlatinaUpgrade(nCurItemIdx));
	else
		tbPlatinaMagicAttrib = pack(PreviewPlatinaFromGold(nCurItemIdx));
	end
	
	local tbGoldMagicAttrib = getItemAllMagicList(nCurItemIdx);
	local szItemDesc = "";
	
	for i = 1, getn(tbPlatinaMagicAttrib) do
		if (tbGoldMagicAttrib[i][1] == tbPlatinaMagicAttrib[i][1] and tbGoldMagicAttrib[i][2] ~= tbPlatinaMagicAttrib[i][2]) then
			local szD = (tbPlatinaMagicAttrib[i][2]-tbGoldMagicAttrib[i][2]);
			if (szD > 0) then
				szD = "(+"..szD..")";
			else
				szD = "("..szD..")";
			end;
			szItemDesc = szItemDesc.."<color=yellow>"..GetItemMagicDesc(unpack(tbPlatinaMagicAttrib[i])).."<color><color=red>"..szD.."<color><enter>";
		else
			szItemDesc = szItemDesc.."<color=green>"..GetItemMagicDesc(unpack(tbPlatinaMagicAttrib[i])).."<color><enter>";
		end;
	end
	return szItemDesc;
end

-- 打造白金的过程
function do_upgrade_platina(nEqIdx, nUpgradeEqName, tbMaterialIdx, tb_enhanceitem_count, nUpGradeProb)
	-- 扣钱
	if (GetCash() < 10000000) then
		CreateTaskSay({"<dec><npc>Ngươi không mang theo chi phí chế tạo <color=yellow>1000 vạn<color> lượng.", "Ta biết rồi, để ta chuẩn bị đã/cancel"});
		return
	end
	Pay(10000000);
	
	-- 删原料
	for i = 1, getn(tbMaterialIdx) do
		if (RemoveItemByIndex(tbMaterialIdx[i]) ~= 1) then
			WriteLog(format("[%s]\t Date:%s\t Account:%s\t Name:%s\t xóa vật phẩm thất bại:%s",
						"[Task nâng cấp trang bị Bạch Kim ERROR!!]",
						GetLocalDate("%y-%m-%d %H:%M:%S"),
						GetAccount(),
						GetName(),
						GetItemName(tbMaterialIdx[i])));
			return
		end
	end
	
	if (random() > nUpGradeProb) then
		CreateTaskSay({"<dec><npc>Nâng cấp trang bị Bạch Kim thất bại, bị mất đi vật liệu chế tạo và 1000 vạn lượng.", "Ta sẽ quay lại sau/cancel"});
		Msg2Player("Nâng cấp trang bị Bạch Kim thất bại, bị mất đi vật liệu chế tạo và 1000 vạn lượng.");
		
		WriteLog(format("[%s]\t Date:%s\t Account:%s\t Name:%s\t giá trị lượng không đủ, xác suất là:%.4f",
						"[Task nâng cấp trang bị Bạch Kim FAIL!!]",
						GetLocalDate("%y-%m-%d %H:%M:%S"),
						GetAccount(),
						GetName(),
						nUpGradeProb))
		return
	end

	local szLog = "tiêu hao \t"..GetItemName(nEqIdx).."1 \t";
	for szkey, tb_temp in tb_enhanceitem_count do
		if (tb_temp[2]) then
			szLog = szLog..tb_temp[2]..":"..tb_temp[1].." \t"
		end;
	end;
	
	local szUpgradeItemFunc	= "";
	if (GetItemQuality(nEqIdx) == 1) then
		szUpgradeItemFunc = "UpgradePlatinaFromGoldItem";
	else
		szUpgradeItemFunc = "UpgradePlatinaItem";
	end
	
	local szBeforeItemInfo	= getItemInfo(nEqIdx);	--获得升级前的详细信息
	
	-- 升级后
	local nSuccess			= getglobal(szUpgradeItemFunc)(nEqIdx);
	local nItemLevel		= GetPlatinaLevel(nEqIdx);
	if nSuccess > 0 then		
		local szBehindItemInfo	= getItemInfo(nEqIdx);--获得升级后的详细信息
		
		CreateTaskSay({"<dec><npc>Nâng cấp trang bị Bạch Kim thành công, nhận được 1 trang bị Bạch Kim <color=yellow>"..nUpgradeEqName.."<color>, cấp"..nItemLevel..".", "Ta sẽ quay lại sau/cancel"});
		Msg2Player("Nâng cấp trang bị Bạch Kim thành công, đẳng cấp là"..nItemLevel.."trang bị Bạch Kim:"..nUpgradeEqName);
		
		WriteLog(format("[%s]\t Date:%s\t Account:%s\t Name:%s\t nhận trang bị bạch kim:%s\t %s",
					"[Task nâng cấp trang bị Bạch Kim SUCCESS!!]",
					GetLocalDate("%Y-%m-%d %H:%M:%S"),
					GetAccount(),
					GetName(),
					nUpgradeEqName,
					szLog));
		writeRecoinLog("[Nguyên liệu nâng cấp trang bị Bạch Kim]", szBeforeItemInfo);
		writeRecoinLog("[Kết quả nâng cấp trang bị Bạch Kim]", szBehindItemInfo);
	else
		WriteLog(format("[%s]\t Date:%s\t Account:%s\t Name:%s\t Thu được trang bị bạch kim thất bại:%s",
					"[Task nâng cấp trang bị Bạch Kim ERROR!!]",
					GetLocalDate("%Y-%m-%d %H:%M:%S"),
					GetAccount(),
					GetName(),
					szLog));
		writeRecoinLog("[Nguyên liệu nâng cấp trang bị Bạch Kim]", szBeforeItemInfo);
	end	
end
