--玄金装备NPC
Include("\\script\\global\\fantasygoldequip\\fantasygoldequip_head.lua");

g_szNpcName = "<color=green>Học trò thợ rèn:<color>";

--升级玄金或玄金之精
function fantasygold_upgrade()
	FantasyGoldEquip();
end

---------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------

--新黄金装备升级成玄金装备
function newgold_to_fantasygold()
	--若第五个参数不为0则允许绑定物品放入
	GiveItemUI("Chế tạo trang bị Huyền Kim", "Trang bị Huyền Kim mà ngươi muốn chế tạo cần một phần Huyền Kim Chi Tinh.Cho vào cột vật phẩm bên dưới.Ta sẽ thu một số ngân lượng,nhớ chuẩn bị trước", "do_up_newgold_to_fantasygold_process", "cancel",1, "do_up_newgold_to_fantasygold_check");
	SetUiGiveItemMsg("Cho vào trang bị muốn chế tạo và nguyên liệu");
end

--新黄金装备升级成玄金装备预览
function newgold_to_fantasygold_preview()
	GiveItemUI("Xem trước thuộc tính", "Cho vào trang bị ngươi muốn chế tạo ta sẽ nói cho ngươi biết thuộc tính trang bị Huyền Kim sau khi thăng cấp thành công ", "do_up_newgold_to_fantasygold_process_preview", "cancel",1, "do_up_newgold_to_fantasygold_preview_check");
	SetUiGiveItemMsg("Cho vào trang bị muốn xem trước");
end

function do_up_newgold_to_fantasygold_preview_check(nItemCount)
	local tbItemIdx = {};
	for i = 1, nItemCount do
		tinsert(tbItemIdx, GetGiveItemUnit(i));
	end
	do_up_newgold_to_fantasygold_process_check(tbItemIdx, 1);
end

function do_up_newgold_to_fantasygold_check(nItemCount)
	local tbItemIdx = {};
	for i = 1, nItemCount do
		tinsert(tbItemIdx, GetGiveItemUnit(i));
	end
	do_up_newgold_to_fantasygold_process_check(tbItemIdx, 0);
end

function do_up_newgold_to_fantasygold_process(nItemCount)
	do_up_newgold_to_fantasygold_process_p(nItemCount);
end

function do_up_newgold_to_fantasygold_process_preview(nItemCount)
	do_up_newgold_to_fantasygold_process_p(nItemCount, 1);
end

UPNEWGOLDTOFANTASYGOLD_OK = 0;
UPNEWGOLDTOFANTASYGOLD_ITEM_NUM_ERROR = 1;--放入物品数量错误
UPNEWGOLDTOFANTASYGOLD_UNKNOWN_ERROR = 2;--未知错误
UPNEWGOLDTOFANTASYGOLD_EQU_ERROR = 3;--放入的装备符合条件
UPNEWGOLDTOFANTASYGOLD_EQU_PREVIEW_OK = 4;--可以预览
UPNEWGOLDTOFANTASYGOLD_FANTASYGOLD_ERROR = 5;--玄金之精错误
UPNEWGOLDTOFANTASYGOLD_NOMONEY = 6;--钱不够

function do_up_newgold_to_fantasygold_process_check(tbItemIdx, bPreview)
	local tbResult = {};
	tbResult.nRetValue = UPNEWGOLDTOFANTASYGOLD_UNKNOWN_ERROR;
	tbResult.nEquIdx = 0;
	tbResult.nFantasyGoldEssenceIdx = 0;
	tbResult.nFantasyGoldEssenceLevel = 0;
	tbResult.nEquFlag = 0;
	tbResult.nFantasyGoldEssenceFlag = 0;
	tbResult.nNeedMoney = 0;
	tbResult.nItemBindState = 0;
	tbResult.nOtherFlag = 0;
	tbResult.nAddBindDay = 0;
	tbResult.szErrorMsg = "Vật phẩm ngươi bỏ vào không phù hợp với điều kiện chế tạo";

	--先检查装备是否合条件
	for i = 1, getn(tbItemIdx) do
		local nCurItemQuality = GetItemQuality(tbItemIdx[i]);
		if nCurItemQuality == 1 then--如果物品是黄金装备
			tbResult.nEquFlag = tbResult.nEquFlag + 1;
			tbResult.nEquIdx = tbItemIdx[i];
		end
	end
	if tbResult.nEquFlag > 1 then
		tbResult.nRetValue = UPNEWGOLDTOFANTASYGOLD_EQU_ERROR;
		tbResult.szErrorMsg = "Chỉ có thể cho vào một cái trang bị Hoàng Kim";
		ShowNotice(2, tbResult.szErrorMsg);
		return tbResult;
	end

	local tbEquipProp = pack(GetItemProp(tbResult.nEquIdx));
	local nEquipExpiredTime = ITEM_GetExpiredTime(tbResult.nEquIdx);

	--不是装备或损坏的装备
	if tbEquipProp[1] ~= 0 then
		tbResult.nRetValue = UPNEWGOLDTOFANTASYGOLD_EQU_ERROR;
		tbResult.szErrorMsg = "Ta không thể chế tạo trang bị này";
		ShowNotice(2, tbResult.szErrorMsg);
		return tbResult;
	end
	-- 有保质期的装备
	if nEquipExpiredTime > 0 then 
		tbResult.nRetValue = UPNEWGOLDTOFANTASYGOLD_EQU_ERROR;
		tbResult.szErrorMsg = "Trang bị đang bị khóa không thể chế tạo";
		ShowNotice(2, tbResult.szErrorMsg);
		return tbResult;
	end

	local nNeedFantasyGoldEssenceLevel = 0;
	local nAddBindDay = 0;
	local nCurGoldId = GetGlodEqIndex(tbResult.nEquIdx);
	for i, v in TB_GOLD_EQUIP_TO_UP_ID_INTERVAL do
		if nCurGoldId >= v[1] and nCurGoldId <= v[2] then
			nNeedFantasyGoldEssenceLevel = v[3];
			tbResult.nAddBindDay = v[4];
			break;
		end
	end

	if nNeedFantasyGoldEssenceLevel <= 0 then
		tbResult.nRetValue = UPNEWGOLDTOFANTASYGOLD_EQU_ERROR;
		tbResult.szErrorMsg = "Ta không thể chế tạo trang bị này";
		ShowNotice(2, tbResult.szErrorMsg);
		return tbResult;
	end

	if bPreview == 1 then
		tbResult.nRetValue = UPNEWGOLDTOFANTASYGOLD_EQU_PREVIEW_OK;
		ShowNotice(2, "Nhấp vào\"xác nhận\"xem trước thuộc tính");
		return tbResult;
	end


	--再检查玄金之精
	for i = 1, getn(tbItemIdx) do
		local tbCurItemProp = pack(GetItemProp(tbItemIdx[i]));
		if tbCurItemProp[1] == TB_FANTASYESSENCE[1] and tbCurItemProp[2] == TB_FANTASYESSENCE[2] and tbCurItemProp[3] == TB_FANTASYESSENCE[3] then
			tbResult.nFantasyGoldEssenceFlag = tbResult.nFantasyGoldEssenceFlag + 1;
			tbResult.nFantasyGoldEssenceIdx = tbItemIdx[i];
			tbResult.nFantasyGoldEssenceLevel = tbCurItemProp[4];
		end
	end

	if tbResult.nFantasyGoldEssenceFlag > 1 then
		tbResult.nRetValue = UPNEWGOLDTOFANTASYGOLD_FANTASYGOLD_ERROR;
		tbResult.szErrorMsg = "Chỉ cho phép bỏ một cái Huyền Kim Chi Tinh";
		ShowNotice(2, tbResult.szErrorMsg);
            	return tbResult;
	end

	--如果叠加数多于1个
	if GetItemStackCount(tbResult.nFantasyGoldEssenceIdx) > 1 then
		tbResult.nRetValue = UPNEWGOLDTOFANTASYGOLD_FANTASYGOLD_ERROR;
		tbResult.szErrorMsg = "Chỉ cần một cái Huyền Kim Chi Tinh,đại hiệp bỏ nhiều là lãng phí";
		ShowNotice(2, tbResult.szErrorMsg);
            	return tbResult;
	end

	--检查玄金之精等级
	if tbResult.nFantasyGoldEssenceLevel ~= nNeedFantasyGoldEssenceLevel then
		tbResult.nRetValue = UPNEWGOLDTOFANTASYGOLD_FANTASYGOLD_ERROR;
		tbResult.szErrorMsg = format("Chế tạo trang bị này cần 1 cái %d cấp Huyền Kim Chi Tinh", nNeedFantasyGoldEssenceLevel);
		ShowNotice(2, tbResult.szErrorMsg);
            	return tbResult;
	end

	tbResult.nNeedMoney = GetUpToFantasyGoldEquipNeedMoney(nNeedFantasyGoldEssenceLevel);
	if GetCash() < tbResult.nNeedMoney then
		tbResult.nRetValue = UPNEWGOLDTOFANTASYGOLD_NOMONEY;
		tbResult.szErrorMsg = format("Chế tạo trang bị này cần %d của ngân lượng", tbResult.nNeedMoney);
		ShowNotice(2, tbResult.szErrorMsg);
            	return tbResult;
	end

	tbResult.nItemBindState = GetItemBindState(tbResult.nEquIdx)	--获取绑定状态

	-----------------检测是否放了其它无关物品-----------------------------------------
	if getn(tbItemIdx) ~= 2 then
		tbResult.nRetValue = UPNEWGOLDTOFANTASYGOLD_ITEM_NUM_ERROR;
		tbResult.szErrorMsg = format("Chế tạo trang bị này chỉ cho phép bỏ [trang bị]#[Huyền Kim Chi Tinh].Ngươi cho đồ khác vào rồi", tbResult.nNeedMoney);
		ShowNotice(2, tbResult.szErrorMsg);
            	return tbResult;
	end

	tbResult.nRetValue = UPNEWGOLDTOFANTASYGOLD_OK;
	ShowNotice(2, "Nhấp vào\"xác nhận\"tiến hành chế tạo");
	return tbResult;
end

--升级玄金装备
function do_up_newgold_to_fantasygold_process_p(nItemCount, bPreview)
	local tbItemIdx = {};
	for i = 1, nItemCount do
		tinsert(tbItemIdx, GetGiveItemUnit(i));
	end
	local tbResult = do_up_newgold_to_fantasygold_process_check(tbItemIdx, bPreview); 

	--如果是预览属性
	if bPreview == 1 then
		if tbResult.nRetValue ~= UPNEWGOLDTOFANTASYGOLD_EQU_PREVIEW_OK then
			ShowNotice(1, tbResult.szErrorMsg);
			return
		end
		local szItemDesc = g_szNpcName .. "Với kinh nghiệm của ta,thuộc tính của trang bị Huyền Kim này là:<enter>";
		local tbNextPlatinaMagicAttrib = pack(PreviewPlatinaFromGold(tbResult.nEquIdx));	
		local tbCurPlatinaMagicAttrib = getItemAllMagicList(tbResult.nEquIdx);
		for i = 1, getn(tbNextPlatinaMagicAttrib) do
			if (tbCurPlatinaMagicAttrib[i][1] == tbNextPlatinaMagicAttrib[i][1] and tbCurPlatinaMagicAttrib[i][2] ~= tbNextPlatinaMagicAttrib[i][2]) then
				local szD = (tbNextPlatinaMagicAttrib[i][2]-tbCurPlatinaMagicAttrib[i][2]);
				if (szD > 0) then
					szD = "(+"..szD..")";
				else
					szD = "("..szD..")";
				end
				szItemDesc = szItemDesc.."<color=yellow>"..GetItemMagicDesc(unpack(tbNextPlatinaMagicAttrib[i])).."<color><color=red>"..szD.."<color><enter>";
			else
				szItemDesc = szItemDesc.."<color=green>"..GetItemMagicDesc(unpack(tbNextPlatinaMagicAttrib[i])).."<color><enter>";
			end
		end
		szItemDesc = szItemDesc .. format("Thời gian khóa (+%d) tiếng", tbResult.nAddBindDay * 24);
		CreateTaskSay({"<dec>"..szItemDesc, 
			"Ta muốn xem trước một cái thuộc tính của trang bị khác sau khi chế tạo/newgold_to_fantasygold_preview",
			"Xin giúp ta chế tạo trang bị này thành trang bị Huyền Kim/newgold_to_fantasygold",
			"Thật ngại quá, ta sẽ quay lại sau./cancel"}
		);

		return
	end

	
	if tbResult.nRetValue ~= UPNEWGOLDTOFANTASYGOLD_OK then
		ShowNotice(1, tbResult.szErrorMsg);
		return
	end

	----------------------检查玄金之精是否符合条件-----------------------

	--扣钱
	Pay(tbResult.nNeedMoney);
	--删除物品
	if RemoveItemByIndex(tbResult.nFantasyGoldEssenceIdx) ~= 1 then
		--如果删除物品失败则写日志
		WriteLog(format("[Chế tạo trang bị Huyền Kim]\ttài khoản?%s\tnhân vật?%s\txóa vật phẩm[%s]thất bại?chế tạo thất bại?", GetAccount(), GetName(), GetItemName(tbResult.nFantasyGoldEssenceIdx)));
		Talk(1, "", g_szNpcName .. format("Chế tạo thất bại!Trừ đi<color=red>%d<color><color=yellow>ngân lượng<color>#<color=red>%d<color>cái<color=yellow>Hỗn Nguyên Linh Lộ<color>#<color=red>1<color>cái<color=yellow>Huyền Kim<color>.", tbResult.nNeedMoney));
		return
	end

	--升级
	local nSuccess = UpgradePlatinaFromGoldItem(tbResult.nEquIdx);

	if nSuccess > 0 then
		--设置新生成的装备的绑定状态
		local nNewItemBindState = calc_equip_binditem(tbResult.nItemBindState, tbResult.nAddBindDay * 24);
		SetItemBindState(tbResult.nEquIdx, nNewItemBindState);
		Talk(1, "", g_szNpcName .. "Chế tạo thành công,ngươi nhận được một trang bị Huyền Kim");

		WriteLog(format("[Chế tạo trang bị Huyền Kim]\ttài khoản?%s\tnhân vật?%s\tchế tạo trang bị Huyền Kim[%s]thành công", GetAccount(), GetName(), GetItemName(tbResult.nEquIdx)));
	else
		--写生成失败日志
		WriteLog(format("[Chế tạo trang bị Huyền Kim]\ttài khoản?%s\tnhân vật?%s\tchế tạo trang bị Huyền Kim[%s]thất bại", GetAccount(), GetName(), GetItemName(tbResult.nEquIdx)));
	end

end

------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------

function fantasygoldequip_upgrade_preview()
	GiveItemUI("Xem trước thuộc tính sau khi nâng cấp", "Cho vào trang bị mà ngươi muốn nâng cấp,ta sẽ nói cho ngươi biết thuộc tính trang bị Huyền Kim sau khi nâng cấp thành công", "do_update_fantasygoldequip_process_preview", "cancel",1,"fantasygoldequip_upgrade_preview_check");
	SetUiGiveItemMsg("Cho vào trang bị muốn xem trước");
end


function fantasygoldequip_upgrade()
	GiveItemUI("Nâng cấp trang bị Huyền Kim", "Nâng cấp cần Hỗn Nguyên Linh Lộ,ngân lượng và Huyền Kim.Chế tạo thất bại ngoài tổn thất trang bị ra còn có những thứ khác", "do_update_fantasygoldequip_process", "cancel",1, "fantasygoldequip_upgrade_check");
	SetUiGiveItemMsg("Cho vào trang bị muốn nâng cấp cùng với nguyên liệu");
end

function do_update_fantasygoldequip_process(nItemCount)
	do_update_fantasygoldequip_process_p(nItemCount, 0)
end

function do_update_fantasygoldequip_process_preview(nItemCount)
	do_update_fantasygoldequip_process_p(nItemCount, 1)
end

function fantasygoldequip_upgrade_preview_check(nItemCount)
	local tbItemIdx = {};
	for i = 1, nItemCount do
		tinsert(tbItemIdx, GetGiveItemUnit(i));
	end
	do_upgrade_fantasygoldequip_check(tbItemIdx, 1);
end

function fantasygoldequip_upgrade_check(nItemCount)
	local tbItemIdx = {};
	for i = 1, nItemCount do
		tinsert(tbItemIdx, GetGiveItemUnit(i));
	end
	do_upgrade_fantasygoldequip_check(tbItemIdx, 0);
end


--放入的物品符合条件
FANTASY_GOLD_EQUIP_OK = 0;
--没有放入可以升级的玄金装备
FANTASY_GOLD_EQUIP_NOEQU = 1;
--放入玄金装备太多
FANTASY_GOLD_EQUIP_TOOMUCH = 2;
--放入的玄金装备的等级已经最高
FANTASY_GOLD_EQUIP_LEVELFULL = 3;
--混元灵露数量不对
REFININGSTONE_NUM_ERROR = 4;
--放入的玄金数量太多
REFININGSTONE_TOOMUCH = 5;
--放入了无关物品
FANTASY_GOLD_EQUIP_NOUSE = 6;
--未知错误
FANTASY_GOLD_EQUIP_UNKNOWN_ERROR = 7;
--可以预览
FANTASY_GOLD_EQUIP_CAN_PREVIEW = 8;
--装备有保质期，不能升者
FANTASY_GOLD_EQUIP_HAS_EXPIRETIME = 9;
--装备有锁魂且主人不是要升级者
FANTASY_GOLD_EQUIP_LOCK_ERROR = 10;
--钱不够
FANTASY_GOLD_EQUIP_MONEY_NOT_ENOUGH = 11;

function do_upgrade_fantasygoldequip_check(tbItemIdx, bPreview)
	local tbResult = {};
	tbResult.nEquFlag = 0;--装备标记
	tbResult.nRefiningStoneFlag = 0;--混元灵露标记
	tbResult.nFantasyGoldFlag = 0;--玄金标记
	tbResult.nOtherFlag = 0;--其它物品标记
	tbResult.nNeedRefiningStoneCount = 0;--需要的混元灵露数量
	tbResult.nFantasyGoldValue = 0;--放入的玄金的总价值量
	tbResult.nFantasyGoldEquipIdx = 0;--找到并且唯一的玄金装备的索引
	tbResult.nRetValue = FANTASY_GOLD_EQUIP_UNKNOWN_ERROR;
	tbResult.nEquipType = 0;--当前装备是哪一类，青驹、云鹿...
	tbResult.nEquipLevel = 0;--这件装备的等级
	tbResult.nSuccessRate = 0;--成功率
	tbResult.nNeedMoney = 0;--需要的金钱
	tbResult.nBindState = 0;--装备的绑定状态
	tbResult.nAddBindHour = 0;--装备需要增加的绑定时间
	tbResult.szErrorMsg = "";--错误返回信息

	local bCheckOrCommit = 2;
	
	-----------------检测装备合法性-----------------------------------------
	--先找出要升级的装备
	for i = 1, getn(tbItemIdx) do
		local nCurEquipId = GetPlatinaEquipIndex(tbItemIdx[i]);
		for index, v in TB_FANSTAY_GOLD_EQUIP_TO_UP_ID_INTERVAL do
			if nCurEquipId >= v[1] and nCurEquipId <= v[2] then
				tbResult.nEquFlag = tbResult.nEquFlag + 1;
				tbResult.nFantasyGoldEquipIdx = tbItemIdx[i];
				tbResult.nEquipType = index;
			end
		end
	end
	if tbResult.nEquFlag <= 0 then
		tbResult.nRetValue = FANTASY_GOLD_EQUIP_NOEQU;--没有放入可以升级的玄金装备
		tbResult.szErrorMsg = "Ngươi vẫn chưa cho  trang bị có thể nâng cấp vào";
		ShowNotice(bCheckOrCommit, tbResult.szErrorMsg);
		return tbResult;
	end
	if tbResult.nEquFlag > 1 then
		tbResult.nRetValue = FANTASY_GOLD_EQUIP_TOOMUCH;--放入玄金装备太多
		tbResult.szErrorMsg = "Cùng lúc ta chỉ có thể chế tạo một trang bị";
		ShowNotice(bCheckOrCommit, tbResult.szErrorMsg);
		return tbResult;
	end
	local tbFantasyGoldEquipProp = pack(GetItemProp(tbResult.nFantasyGoldEquipIdx));
	if tbFantasyGoldEquipProp[1] ~= 0 then--不是装备
		tbResult.nRetValue = FANTASY_GOLD_EQUIP_NOEQU;
		tbResult.szErrorMsg = "Ngươi vẫn chưa cho  trang bị có thể nâng cấp vào";
		ShowNotice(bCheckOrCommit, tbResult.szErrorMsg);
		return tbResult;
	end

	tbResult.nEquipLevel = GetPlatinaLevel(tbResult.nFantasyGoldEquipIdx);
	if tbResult.nEquipLevel >= 10 then
		tbResult.nRetValue = FANTASY_GOLD_EQUIP_LEVELFULL;
		tbResult.szErrorMsg = "Trang bị ngươi cho vào đã là cấp mười rồi,không thể nâng cấp nữa";
		ShowNotice(bCheckOrCommit, tbResult.szErrorMsg);
		return tbResult;
	end

	local nEquipQuality = GetItemQuality(tbResult.nFantasyGoldEquipIdx);
	if nEquipQuality ~= 4 then--不是白金装备
		tbResult.nRetValue = FANTASY_GOLD_EQUIP_NOEQU;
		tbResult.szErrorMsg = "Ngươi vẫn chưa cho  trang bị có thể nâng cấp vào";
		ShowNotice(bCheckOrCommit, tbResult.szErrorMsg);
		return tbResult;
	end

	local nEquipExpiredTime = ITEM_GetExpiredTime(tbResult.nFantasyGoldEquipIdx);
	local tbEquipProp = pack(GetItemProp(nEquIdx));

	-- 有保质期的装备
	if nEquipExpiredTime > 0 then 
		tbResult.nRetValue = FANTASY_GOLD_EQUIP_HAS_EXPIRETIME;
		tbResult.szErrorMsg = "Trang bị đang bị khóa không thể nâng cấp";
		ShowNotice(bCheckOrCommit, tbResult.szErrorMsg);
		return tbResult;
	end


	--获取绑定状态
	tbResult.nBindState = GetItemBindState(tbResult.nFantasyGoldEquipIdx)	--获取绑定状态
	tbResult.nAddBindHour = TB_FANSTAY_GOLD_EQUIP_TO_UP_ID_INTERVAL[tbResult.nEquipType][4] * 24;

	--如果是预览，不需要检查材料
	if bPreview and bPreview == 1 then
		tbResult.nRetValue = FANTASY_GOLD_EQUIP_CAN_PREVIEW;
		ShowNotice(bCheckOrCommit, "Nhấp vào\"xác nhận\"xem trước thuộc tính");
		return tbResult;
	end

	-----------------检测混元灵露合法性-----------------------------------------
	tbResult.nNeedRefiningStoneCount = tbResult.nEquipLevel + 1;--需要的混元灵露数量为要升级的装备等级+1
	for i = 1, getn(tbItemIdx) do
		local tItemProp = pack(GetItemProp(tbItemIdx[i]));
		if tItemProp[1] == TB_REFININGSTONE[1] and tItemProp[2] == TB_REFININGSTONE[2] and tItemProp[3] == TB_REFININGSTONE[3] then--如果此物品是混元灵露
			--取叠加数量
			local nStackCount = GetItemStackCount(tbItemIdx[i]);
			tbResult.nRefiningStoneFlag = tbResult.nRefiningStoneFlag + nStackCount;
		end
	end

	if tbResult.nRefiningStoneFlag <= 0 or (tbResult.nNeedRefiningStoneCount ~= tbResult.nRefiningStoneFlag) then
		tbResult.nRetValue = REFININGSTONE_NUM_ERROR;--放入的混元灵露数量不对
		tbResult.szErrorMsg = format("Ngươi phải bỏ vào %d Hỗn Nguyên Linh Lộ mới có thể nâng cấp", tbResult.nNeedRefiningStoneCount);
		ShowNotice(bCheckOrCommit, tbResult.szErrorMsg);
		return tbResult;
	end

	-----------------检测玄金合法性-----------------------------------------
	for i = 1, getn(tbItemIdx) do
		local tItemProp = pack(GetItemProp(tbItemIdx[i]));
		if tItemProp[1] == TB_FANTASYGOLD[1] and tItemProp[2] == TB_FANTASYGOLD[2] and tItemProp[3] == TB_FANTASYGOLD[3] then--如果此物品是玄金
			--取叠加数量
			local nStackCount = GetItemStackCount(tbItemIdx[i]);
			tbResult.nFantasyGoldFlag = tbResult.nFantasyGoldFlag + nStackCount;

			tbResult.nFantasyGoldValue = tbResult.nFantasyGoldValue + nStackCount * CalcFantasyGoldValueByLevel(tItemProp[4]);
		end
	end

	--放入的玄金不能超过6个
	if tbResult.nFantasyGoldFlag > 6 then
		tbResult.szErrorMsg = format("Số lượng Huyền Kim bỏ vào không được vượt quá sáu mảnh");
		ShowNotice(bCheckOrCommit, tbResult.szErrorMsg);
		tbResult.nRetValue = REFININGSTONE_TOOMUCH;
		return tbResult;
	end

	-----------------检测是否放了其它无关物品-----------------------------------------
	for i = 1, getn(tbItemIdx) do
		local nIsRequireItem = nil
		local tItemProp = pack(GetItemProp(tbItemIdx[i]));
		if (tItemProp[1]==TB_REFININGSTONE[1]) and (tItemProp[2]==TB_REFININGSTONE[2]) and (tItemProp[3]==TB_REFININGSTONE[3]) then
			nIsRequireItem = 1; --玄金
		end
		
		if tItemProp[1] == TB_FANTASYGOLD[1] or tItemProp[2] == TB_FANTASYGOLD[2] or tItemProp[3] == TB_FANTASYGOLD[3] then
			nIsRequireItem = 1; --混元灵露
		end
		
		local nCurEquipId = GetPlatinaEquipIndex(tbItemIdx[i]);	
		for nSuite = 1, getn(TB_FANSTAY_GOLD_EQUIP_TO_UP_ID_INTERVAL) do
			if nCurEquipId >= TB_FANSTAY_GOLD_EQUIP_TO_UP_ID_INTERVAL[nSuite][1] and nCurEquipId <= TB_FANSTAY_GOLD_EQUIP_TO_UP_ID_INTERVAL[nSuite][2] then--是可以升级的白金装备
				nIsRequireItem = 1
				break;
			end
		end
		
		if not nIsRequireItem then
			tbResult.nOtherFlag = 1;
			break;
		end
	end
	
	if tbResult.nOtherFlag == 1 then--如果放了无关物品
		tbResult.szErrorMsg = "Nâng cấp trang bị này chỉ cho bỏ [trang bị]#[Hỗn Nguyên Linh Lộ]#[Huyền Kim].Ngươi bỏ cái khác rồi";
		ShowNotice(bCheckOrCommit, tbResult.szErrorMsg);
		tbResult.nRetValue = FANTASY_GOLD_EQUIP_NOUSE;
		return tbResult;
	end


	--计算成功率（这里得到的是概率*100）
	tbResult.nSuccessRate = floor(tbResult.nFantasyGoldValue * 100 / TB_FANSTAY_GOLD_EQUIP_TO_UP_ID_INTERVAL[tbResult.nEquipType][3][tbResult.nEquipLevel + 1]);
	if tbResult.nSuccessRate > 100 then
		tbResult.nSuccessRate = 100;
	end
	tbResult.nNeedMoney = TB_FANSTAY_GOLD_EQUIP_TO_UP_ID_INTERVAL[tbResult.nEquipType][3][tbResult.nEquipLevel + 1] * 1000;

	--判断金钱
	if GetCash() < tbResult.nNeedMoney then
		tbResult.szErrorMsg = format("Nâng cấp trang bị này cần %d ngân lượng,tiền của đại hiệp không đủ", tbResult.nNeedMoney);
		ShowNotice(bCheckOrCommit, tbResult.szErrorMsg);
		tbResult.nRetValue = FANTASY_GOLD_EQUIP_MONEY_NOT_ENOUGH;
		return tbResult;
	end

	if bPreview == 0 then
		tbResult.szErrorMsg = format("Tỉ lệ nâng cấp thành công trang bị này là: %d%%", tbResult.nSuccessRate);
		ShowNotice(bCheckOrCommit, tbResult.szErrorMsg);
	end
	
	tbResult.nRetValue = FANTASY_GOLD_EQUIP_OK;
	return tbResult;
end

function do_update_fantasygoldequip_process_p(nItemCount, bPreview)
	local tbItemIdx = {};
	for i = 1, nItemCount do
		tinsert(tbItemIdx, GetGiveItemUnit(i));
	end

	local tbResult = do_upgrade_fantasygoldequip_check(tbItemIdx, bPreview);
	if bPreview == 1 then--如果是预览
		if tbResult.nRetValue ~= FANTASY_GOLD_EQUIP_CAN_PREVIEW then
			ShowNotice(1, tbResult.szErrorMsg);
			return
		end
		local szItemDesc = g_szNpcName .. "Thuộc tính của trang bị Huyền Kim này sau khi nâng cấp là: <enter>";
		local tbNextPlatinaMagicAttrib = pack(PreviewPlatinaUpgrade(tbResult.nFantasyGoldEquipIdx));
		local tbCurPlatinaMagicAttrib = getItemAllMagicList(tbResult.nFantasyGoldEquipIdx);
		for i = 1, getn(tbNextPlatinaMagicAttrib) do
			if (tbCurPlatinaMagicAttrib[i][1] == tbNextPlatinaMagicAttrib[i][1] and tbCurPlatinaMagicAttrib[i][2] ~= tbNextPlatinaMagicAttrib[i][2]) then
				local szD = (tbNextPlatinaMagicAttrib[i][2]-tbCurPlatinaMagicAttrib[i][2]);
				if (szD > 0) then
					szD = "(+"..szD..")";
				else
					szD = "("..szD..")";
				end
				szItemDesc = szItemDesc.."<color=yellow>"..GetItemMagicDesc(unpack(tbNextPlatinaMagicAttrib[i])).."<color><color=red>"..szD.."<color><enter>";
			else
				szItemDesc = szItemDesc.."<color=green>"..GetItemMagicDesc(unpack(tbNextPlatinaMagicAttrib[i])).."<color><enter>";
			end
		end
		szItemDesc = szItemDesc .. format("Thời gian khóa (+%d) tiếng", tbResult.nAddBindHour);
		CreateTaskSay({"<dec>"..szItemDesc, 
			"Xem trước thuộc tính của trang bị khác sau khi nâng cấp/fantasygoldequip_upgrade_preview",
			"Xin giúp ta nâng cấp trang bị này/fantasygoldequip_upgrade",
			"Thật ngại quá, ta sẽ quay lại sau./cancel"}
		);
		--Talk(1, "", szItemDesc);
		--Talk(1, "", g_szNpcName .. format("你想要升级的玄金装备需要<color=red>%d<color>个<color=yellow>混元灵露<color>，<color=red>%d<color>两<color=yellow>银子<color>，成功率为<color=red>%d%%<color>", tbResult.nNeedRefiningStoneCount, tbResult.nNeedMoney, tbResult.nSuccessRate));
		return
	end

	if tbResult.nRetValue ~= FANTASY_GOLD_EQUIP_OK then
		ShowNotice(1, tbResult.szErrorMsg);
		return
	end


	--扣钱和删除物品（这些是不管成功失败都要删除的）
	Pay(tbResult.nNeedMoney);
	for i = 1, getn(tbItemIdx) do
		if tbItemIdx[i] ~= tbResult.nFantasyGoldEquipIdx then--装备先不删除
			if RemoveItemByIndex(tbItemIdx[i]) ~= 1 then
			--如果删除物品失败则写日志
			WriteLog(format("[Nâng cấp trang bị Huyền Kim]\ttài khoản?%s\tnhân vật?%s\txóa vật phẩm[%s]thất bại?chế tạo thất bại?", GetAccount(), GetName(), GetItemName(tbItemIdx[i])));
			end
		end
	end

	--随机
	local nRandom = random(1, 100);
	if nRandom <= tbResult.nSuccessRate then--升级成功
		if UpgradePlatinaItem(tbResult.nFantasyGoldEquipIdx) > 0 then
			Talk(1, "", g_szNpcName .. "Chúc mừng đại hiệp nâng cấp thành công!Ngươi nhận được một trang bị cao cấp");
			--设置新生成的装备的绑定状态
			local nNewItemBindState = calc_equip_binditem(tbResult.nBindState, tbResult.nAddBindHour);
			SetItemBindState(tbResult.nFantasyGoldEquipIdx, nNewItemBindState);
			WriteLog(format("[Nâng cấp trang bị Huyền Kim]\ttài khoản?%s\tnhân vật?%s\tnâng cấp[%d]cấp[%s]thành công\ttiêu hao tiền%dhai\tHỗn Nguyên Linh Lộ%dcái\tHuyền Kim%dcái", GetAccount(), GetName(), tbResult.nEquipLevel + 1, GetItemName(tbResult.nFantasyGoldEquipIdx), tbResult.nNeedMoney, tbResult.nNeedRefiningStoneCount, tbResult.nFantasyGoldFlag));
		else
			Talk(1, "", g_szNpcName .. format("Nâng cấp thất bại!Trừ<color=red>%d<color><color=yellow>ngân lượng<color>#<color=red>%d<color>cái<color=yellow>Hỗn Nguyên Linh Lộ<color>#<color=red>%d<color>cái<color=yellow>Huyền Kim<color>.", tbResult.nNeedMoney, tbResult.nNeedRefiningStoneCount, tbResult.nFantasyGoldFlag));
			WriteLog(format("[Nâng cấp trang bị Huyền Kim]\ttài khoản?%s\tnhân vật?%s\tnâng cấp[%d]##[%s]thất bại\t#tiền tiêu hao%d\tHỗn Nguyên Linh Lộ%dcái\tHuyền Kim%dcái", GetAccount(), GetName(), tbResult.nEquipLevel + 1, GetItemName(tbResult.nFantasyGoldEquipIdx), tbResult.nNeedMoney, tbResult.nNeedRefiningStoneCount, tbResult.nFantasyGoldFlag));

		end

	else--升级失败
		Talk(1, "", g_szNpcName .. format("Nâng cấp thất bại!Trừ<color=red>%d<color><color=yellow>ngân lượng<color>#<color=red>%d<color>cái<color=yellow>Hỗn Nguyên Linh Lộ<color>#<color=red>%d<color>cái<color=yellow>Huyền Kim<color>.", tbResult.nNeedMoney, tbResult.nNeedRefiningStoneCount, tbResult.nFantasyGoldFlag));
		WriteLog(format("[Nâng cấp trang bị Huyền Kim]\ttài khoản?%s\tnhân vật?%s\tnâng cấp[%d]##[%s]thất bại\t#tiền tiêu hao%d\tHỗn Nguyên Linh Lộ%dcái\tHuyền Kim%dcái", GetAccount(), GetName(), tbResult.nEquipLevel + 1, GetItemName(tbResult.nFantasyGoldEquipIdx), tbResult.nNeedMoney, tbResult.nNeedRefiningStoneCount, tbResult.nFantasyGoldFlag));
	end

end


function ShowNotice(nType, szNotice)
	if nType == 1 then
		Talk(1, "", g_szNpcName .. szNotice);
	elseif nType == 2 then
		SetUiGiveItemMsg(szNotice);
	end
end

function getItemAllMagicList(nItemIdx)
	local tb_magic = {};
	for i = 1, 6 do
		tb_magic[getn(tb_magic) + 1] = pack(GetItemMagicAttrib(nItemIdx, i));
	end;
	return tb_magic;
end;

function cancel()
end

--拆解玄金装备
function split_fantasygoldequip_configm()
--若第五个参数不为0则允许绑定物品放入
	GiveItemUI("Tháo trang bị Huyền Kim", "Ngươi sẽ nhận được +0 thuộc tính trang bị Huyền Kim và tổng số lượng tiêu hao nâng cấp 88% nguyên liệu ", "do_split_fantasygoldequip_process", "cancel",1, "do_split_fantasygoldequip_check");
	SetUiGiveItemMsg("Cho vào trang bị Huyền Kim muốn tháo");
end


function do_split_fantasygoldequip_process(nItemCount)
	local tbResult = do_split_fantasygoldequip_check(nItemCount);
	if tbResult.nRetValue == FANTASY_GOLD_EQUIP_UNKNOWN_ERROR then
		ShowNotice(1, tbResult.szErrorMsg);
		return 0;
	end

	if DegradePlatinaItem(tbResult.nFantasyGoldEquipIdx, tbResult.nEquipLevel) > 0 then
		Talk(1, "", g_szNpcName .. "Chúc mừng đại hiệp tháo bỏ thành công!");

		--给玄金
		local szCountLog = "";
		for i, v in tbResult.tbFantasyGoldCount do
			if v ~= 0 then
				PlayerFunLib:GetItem({tbProp={TB_FANTASYGOLD[1], TB_FANTASYGOLD[2], TB_FANTASYGOLD[3], i},nBindState=-2,},v,"Trang bị Huyền Kim tháo bỏ")
				szCountLog = szCountLog .. format("%dcấp Huyền Kim%dcái,", i, v);
			end
		end
		--设置新生成的装备的绑定状态
		--local nNewItemBindState = calc_equip_binditem(tbResult.nBindState, tbResult.nAddBindHour);
		--if nNewItemBindState > 0 then
		--	SetItemBindState(tbResult.nFantasyGoldEquipIdx, nNewItemBindState);
		--end

		if tbResult.nBindState > 0 then
			local nNewBindTime = tbResult.nBindState - (floor((GetCurServerTime() - 946656000) / 3600) - 7 * 24) + tbResult.nAddBindHour;
			if nNewBindTime <= 0 then
				SetItemBindState(tbResult.nFantasyGoldEquipIdx, 0)
			else
				SetItemBindState(tbResult.nFantasyGoldEquipIdx, tbResult.nBindState + tbResult.nAddBindHour)
			end
		else
			SetItemBindState(tbResult.nFantasyGoldEquipIdx, tbResult.nBindState);
		end

		--日志
		WriteLog(format("[Tháo bỏ trang bị Huyền Kim]\ttài khoản?%s\tnhân vật?%s\ttháo[%d]cấp[%s]thành công\tnhận được%s", GetAccount(), GetName(), tbResult.nEquipLevel, GetItemName(tbResult.nFantasyGoldEquipIdx), szCountLog));
	else
		Talk(1, "", g_szNpcName .. "Tháo bỏ thất bại");
		WriteLog(format("[Tháo bỏ trang bị Huyền Kim]\ttài khoản?%s\tnhân vật?%s\ttháo[%d]cấp[%s]thất bại", GetAccount(), GetName(), tbResult.nEquipLevel, GetItemName(tbResult.nFantasyGoldEquipIdx)));

	end


end

function do_split_fantasygoldequip_check(nItemCount)
	local tbResult = {};
	tbResult.nFantasyGoldEquipIdx = 0;--找到并且唯一的玄金装备的索引
	tbResult.nRetValue = FANTASY_GOLD_EQUIP_UNKNOWN_ERROR;
	tbResult.nEquipType = 0;--当前装备是哪一类，青驹、云鹿...
	tbResult.nEquipLevel = 0;--这件装备的等级
	tbResult.tbFantasyGoldCount = 0;--拆解成玄金的数量
	tbResult.nBindState = 0;--装备的绑定状态
	tbResult.nAddBindHour = 0;--装备需要增加的绑定时间
	tbResult.szErrorMsg = "";--错误返回信息

	if GetBoxLockState() == 1 then
		tbResult.szErrorMsg = "Ngươi đang trong trạng thái rương chứa đồ bị khóa, hãy mở khóa trước!";
		ShowNotice(2, tbResult.szErrorMsg);
		return tbResult;
	end

	if nItemCount > 1 or nItemCount <= 0 then
		tbResult.szErrorMsg = "Đại hiệp chỉ có thể cho vào một trang bị muốn tháo bỏ";
		ShowNotice(2, tbResult.szErrorMsg);
		return tbResult;
	end

	local nItemIdx = GetGiveItemUnit(1);

	-----------------检测装备合法性-----------------------------------------
	local nEquipRecordIdx = GetPlatinaEquipIndex(nItemIdx);
	for index, v in TB_FANSTAY_GOLD_EQUIP_TO_UP_ID_INTERVAL do
		if nEquipRecordIdx >= v[1] and nEquipRecordIdx <= v[2] then
			tbResult.nFantasyGoldEquipIdx = nItemIdx;
			tbResult.nEquipType = index;
		end
	end
	if tbResult.nFantasyGoldEquipIdx <= 0 then
		tbResult.szErrorMsg = "Đại hiệp phải cho trang bị Huyền Kim vào";
		ShowNotice(2, tbResult.szErrorMsg);
		return tbResult;
	end
	local tbFantasyGoldEquipProp = pack(GetItemProp(tbResult.nFantasyGoldEquipIdx));
	if tbFantasyGoldEquipProp[1] ~= 0 then--不是装备
		tbResult.szErrorMsg = "Đại hiệp phải cho trang bị Huyền Kim vào";
		ShowNotice(2, tbResult.szErrorMsg);
		return tbResult;
	end

	tbResult.nEquipLevel = GetPlatinaLevel(tbResult.nFantasyGoldEquipIdx);
	if tbResult.nEquipLevel <= 0 then
		tbResult.szErrorMsg = "Trang bị Huyền Kim cấp 0 không thể tháo bỏ";
		ShowNotice(2, tbResult.szErrorMsg);
		return tbResult;
	end

	local nEquipQuality = GetItemQuality(tbResult.nFantasyGoldEquipIdx);
	if nEquipQuality ~= 4 then--不是白金装备
		tbResult.szErrorMsg = "Đại hiệp phải cho trang bị Huyền Kim vào";
		ShowNotice(2, tbResult.szErrorMsg);
		return tbResult;
	end
	
	local nEquipExpiredTime = ITEM_GetExpiredTime(tbResult.nFantasyGoldEquipIdx);
	local tbEquipProp = pack(GetItemProp(nEquIdx));
	-- 有保质期的装备
	if nEquipExpiredTime > 0 then 
		tbResult.szErrorMsg = "Trang bị đang bị khóa không thể tháo bỏ";
		ShowNotice(2, tbResult.szErrorMsg);
		return tbResult;
	end

	--获取绑定状态
	tbResult.nBindState = GetItemBindState(tbResult.nFantasyGoldEquipIdx)	--获取绑定状态
	tbResult.nAddBindHour = -TB_FANSTAY_GOLD_EQUIP_TO_UP_ID_INTERVAL[tbResult.nEquipType][4] * 24 * (tbResult.nEquipLevel + 1);
	
	--检测背包空间
	if PlayerFunLib:CheckFreeBagCell(10, "") == nil then
		tbResult.szErrorMsg = "Cần ít nhất mười túi đồ";
		ShowNotice(2, tbResult.szErrorMsg);
		return tbResult;
	end
	
	--检测能获得多少玄金	
	local nEquipValue = GetFantasyGoldEquipValueByLevel(tbResult.nEquipType, tbResult.nEquipLevel);
	tbResult.tbFantasyGoldCount = FantasyGoldEquipValueToFantasyGoldCount(floor(nEquipValue * 0.88));

	tbResult.nRetValue = FANTASY_GOLD_EQUIP_OK;
	local szCount = "";
	for i, v in tbResult.tbFantasyGoldCount do
		if v ~= 0 then
			szCount = szCount .. format("%dcấp%dcái ", i, v)
		end
	end
	tbResult.szErrorMsg = format("Nhận được Huyền Kim:%s", szCount);
	ShowNotice(2, tbResult.szErrorMsg);

	return tbResult;
end

--计算某种类某等级的玄金装备的价值量
function GetFantasyGoldEquipValueByLevel(nEquipType, nLevel)
	local nEquipTypeCount = getn(TB_FANSTAY_GOLD_EQUIP_TO_UP_ID_INTERVAL)
	if nEquipType <= 0 or nEquipType > nEquipTypeCount then
		return 0;
	end
	if nLevel <= 0 then
		return 0;
	end

	local tbValueList = TB_FANSTAY_GOLD_EQUIP_TO_UP_ID_INTERVAL[nEquipType][3];
	local nRetValue = 0;
	for i = 1, nLevel do
		nRetValue = nRetValue + tbValueList[i];
	end
	return nRetValue;
end

--计算某价值量可以兑换成多少玄金（分等级）返回table
function FantasyGoldEquipValueToFantasyGoldCount(nEquipValue)
	local nTotalValue = nEquipValue;
	local nMaxLevel = 10
	local tbRetCount = {};
	local nCurCount = 0;
	for i = nMaxLevel, 1, -1 do
		local nFantasyGoldValue = CalcFantasyGoldValueByLevel(i);
		nCount = floor(nTotalValue / nFantasyGoldValue);
		
		nCurCount = nCurCount + nCount;
		if nCurCount >= 30 then
			nCount = nCount - (nCurCount - 30)
		end

		tbRetCount[i] = nCount;

		nTotalValue = nTotalValue - nCount * nFantasyGoldValue;

		if nCurCount >= 30 then
			break;
		end
	end
	return tbRetCount;
end

