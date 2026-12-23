-- IB帮会地图管理

IncludeLib("TONG");
Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\tong\\tong_header.lua");
Include("\\script\\tong\\addtongnpc.lua");


TONGMAP_PRICE_ITEM		=	{ 4, 1290, 1, -1, "Thanh đồng đỉnh" };
TONGMAP_CREATE_PRICE	=	4;
TONGMAP_CHANGE_PRICE	=	10;
TONGMAP_RECHARGE_PRICE	=	1;

TONGMAP_CREATE_WEEK		=	2;

DAY_SECOND_SUM			=	60 * 60 * 24;						-- 1天的秒数
WEEK_SECOND_SUM			=	DAY_SECOND_SUM * 7;					-- 1周的秒数


-- 帮会地图管理
function tongmap_management()
	local _, nTongID = GetTongName();
	if (nTongID == 0 or TONGM_GetFigure(nTongID, GetTongMemberID()) ~= TONG_MASTER) then
		CreateTaskSay({"<dec><npc>Chỉ có bang chủ mới có thể xây dựng khu vực cho bang", "Được!/cancel"});
		return
	end
	local aryTalk  = {};
	if (TONG_GetTongMap(nTongID) == 0) then
		tinsert(aryTalk, "<dec><npc>Bất kỳ bang hội nào đều có thể xây dựng khu vực riêng. Xây dựng khu vực riêng cần có <color=yellow>4 Thanh Đồng Đỉnh<color>, thời gian sử dụng là <color=yellow>2 tuần<color>. Thanh Đồng Đỉnh có thể kéo dài thời gian sử dụng khu vực bang hội, mỗi Thanh Đồng Đỉnh có tác dụng kéo dài thời gian sử dụng 1 tuần.");
		tinsert(aryTalk, "Vào xem thử/tongmap_preview_1");
		tinsert(aryTalk, "Xây dựng khu vực bang hội/tongmap_create_1");
	else
		tinsert(aryTalk, "<dec><npc>Khu vực bang hội của bạn có thời hạn sử dụng là <color=yellow>"..tongmap_get_expire_date(nTongID).."<color>");
--		tinsert(aryTalk, "迁移帮会地图/tongmap_change_1");
		tinsert(aryTalk, "Kéo dài thời gian sử dụng khu vực bang hội./tongmap_recharge_1");
	end
	tinsert(aryTalk, "Hủy bỏ /cancel");
	CreateTaskSay(aryTalk);
end
		
-- 预览帮会地图
function tongmap_preview_1()
	local aryTalk  =
	{
		"<dec><npc>Lựa chọn khu vực muốn xem",
	};
	for nMapCopyId, szMapCopyName in aDynMapCopyName do
		tinsert(aryTalk, szMapCopyName.."/#tongmap_preview_2("..nMapCopyId..")");
	end
	tinsert(aryTalk, "Hủy bỏ /cancel");
	CreateTaskSay(aryTalk);
end
function tongmap_preview_2(nMapCopyId)
	local pos = GetMapEnterPos(nMapCopyId);
	NewWorld(nMapCopyId, pos.x, pos.y);
end

-- 创建帮会地图
function tongmap_create_1()
	local aryTalk  =
	{
		"<dec><npc>Hãy lựa chọn khu vực muốn xây dựng<enter>Xây dựng khu vực bang hội cần có"..TONGMAP_CREATE_PRICE.."cái"..TONGMAP_PRICE_ITEM[5]..", có thể sử dụng trong 2 tuần. :",
	};
	for nMapCopyId, szMapCopyName in aDynMapCopyName do
		tinsert(aryTalk, szMapCopyName.."/#tongmap_create_2("..nMapCopyId..")");
	end
	tinsert(aryTalk, "Hủy bỏ /cancel");
	CreateTaskSay(aryTalk);
end
function tongmap_create_2(nMapCopyId)
	local aryTalk  = 
	{
		"<dec><npc>Ngươi xác định muốn xây dựng  "..aDynMapCopyName[nMapCopyId].." Chọn khu vực này? <enter>Xây dựng khu vực bang hội cần có"..TONGMAP_CREATE_PRICE.."cái"..TONGMAP_PRICE_ITEM[5].." có thể sử dụng trong  2 tuần.",
		"Xác nhận/#tongmap_create_3("..nMapCopyId..")",
		"Hủy bỏ /cancel",
	};
	CreateTaskSay(aryTalk);
end
function tongmap_create_3(nMapCopyId)
	local _, nTongID = GetTongName();
	if (nTongID == 0 or TONGM_GetFigure(nTongID, GetTongMemberID()) ~= TONG_MASTER) then
		return
	end
	if (TONG_GetTongMap(nTongID) ~= 0) then
		CreateTaskSay({"<dec><npc>Quý bang đã có khu vực bang hội rồi.", "Được!/cancel"});
		return
	end
	if (CalcEquiproomItemCount(TONGMAP_PRICE_ITEM[1], TONGMAP_PRICE_ITEM[2], TONGMAP_PRICE_ITEM[3], TONGMAP_PRICE_ITEM[4]) < TONGMAP_CREATE_PRICE) then
		CreateTaskSay({"<dec><npc>Xây dựng khu vực bang hội cần 4 Thanh Đồng Đỉnh!", "Được!/cancel"});
		return
	end
	-- 扣钱
	if (ConsumeEquiproomItem(TONGMAP_CREATE_PRICE, TONGMAP_PRICE_ITEM[1], TONGMAP_PRICE_ITEM[2], TONGMAP_PRICE_ITEM[3], TONGMAP_PRICE_ITEM[4]) ~= 1) then
		WriteLog("[ERR] Lỗi xảy ra khi trừ chi phí xây dựng bang hội!\t"..GetAccount().."("..GetName()..")");
		return
	end
	-- 创建地图
	TONG_ApplyCreatMap(nTongID, nMapCopyId);
	-- 设置有效日期
	local szExpireDate = tongmap_add_expire_date(nTongID, TONGMAP_CREATE_WEEK);
	CreateTaskSay({"<dec><npc>Xây dựng thành công khu vực bang hội, có hiệu lực đến <color=yellow>"..szExpireDate.."<color>", "Tiếp túc gia hạn/tongmap_recharge_1", "Rời khỏi/cancel"});
end

---- 迁移帮会地图
--function tongmap_change_1()
--	local aryTalk  =
--	{
--		"<dec><npc>请选择要迁移到哪个地图（价格 "..TONGMAP_CHANGE_PRICE.."个"..TONGMAP_PRICE_ITEM[5].."）：",
--	};
--	for nMapCopyId, szMapCopyName in aDynMapCopyName do
--		tinsert(aryTalk, szMapCopyName.."/#tongmap_change_2("..nMapCopyId..")");
--	end
--	tinsert(aryTalk, "取消/cancel");
--	CreateTaskSay(aryTalk);
--end
--function tongmap_change_2(nMapCopyId)
--	local aryTalk  = 
--	{
--		"<dec><npc>你确定要迁移到 "..aDynMapCopyName[nMapCopyId].." 这个地图（价格 "..TONGMAP_CHANGE_PRICE.."个"..TONGMAP_PRICE_ITEM[5].."）？",
--		"确定/#tongmap_change_3("..nMapCopyId..")",
--		"取消/cancel",
--	};
--	CreateTaskSay(aryTalk);
--end
--function tongmap_change_3(nMapCopyId)
--	local _, nTongID = GetTongName();
--	if (nTongID == 0 or TONGM_GetFigure(nTongID, GetTongMemberID()) ~= TONG_MASTER) then
--		return
--	end
--	if (TONG_GetTongMap(nTongID) == 0) then
--		CreateTaskSay({"<dec><npc>贵帮还没有帮会地图！", "好的/cancel"});
--		return
--	end
--	if (CalcEquiproomItemCount(TONGMAP_PRICE_ITEM[1], TONGMAP_PRICE_ITEM[2], TONGMAP_PRICE_ITEM[3], TONGMAP_PRICE_ITEM[4]) < TONGMAP_CHANGE_PRICE) then
--		CreateTaskSay({"<dec><npc>你不够钱迁移帮会地图阿，同学！", "好的/cancel"});
--		return
--	end
--	-- 扣钱
--	if (ConsumeEquiproomItem(TONGMAP_CHANGE_PRICE, TONGMAP_PRICE_ITEM[1], TONGMAP_PRICE_ITEM[2], TONGMAP_PRICE_ITEM[3], TONGMAP_PRICE_ITEM[4]) ~= 1) then
--		WriteLog("[ERR] 异常！迁移帮会地图扣费失败！\t"..GetAccount().."("..GetName()..")");
--		return
--	end
--	-- 迁移地图
--	TONG_ApplyChangeMap(nTongID, nMapCopyId);
--end

-- 充值帮会地图
function tongmap_recharge_1()
	local _, nTongID = GetTongName();
	if (nTongID == 0 or TONGM_GetFigure(nTongID, GetTongMemberID()) ~= TONG_MASTER) then
		return
	end
	GiveItemUI("Gia hạn khu vực bang hội", "Hãy đưa vào "..TONGMAP_PRICE_ITEM[5]..","..TONGMAP_RECHARGE_PRICE.."cái"..TONGMAP_PRICE_ITEM[5].."Có thể gia hạn sử dụng thêm 1 tuần. \n".."Có thời hạn sử dụng đến "..tongmap_get_expire_date(nTongID), "tongmap_recharge_2", "cancel");
end
function tongmap_recharge_2(nItemCount)
	local _, nTongID = GetTongName();
	if (nTongID == 0 or TONGM_GetFigure(nTongID, GetTongMemberID()) ~= TONG_MASTER) then
		return
	end
	local aryTongMapItem = {};
	for i = 1, nItemCount do
		local nItemIdx = GetGiveItemUnit(i);
		local nItemGenre, nItemDetailType, nItemParticular = GetItemProp(nItemIdx);
		if (nItemGenre == TONGMAP_PRICE_ITEM[1] and nItemDetailType == TONGMAP_PRICE_ITEM[2]) then
			tinsert(aryTongMapItem, nItemIdx);
		end
	end
	local nRechargeWeek = floor(getn(aryTongMapItem) / TONGMAP_RECHARGE_PRICE);
	if (nRechargeWeek <= 0) then
		local aryTalk =
		{
			"<dec><npc>Cần phải đưa vào tối thiểu "..TONGMAP_RECHARGE_PRICE.."cái"..TONGMAP_PRICE_ITEM[5]..".",
			"Mở lại/#tongmap_recharge_1()",
			"Không cần/cancel",
		}
		CreateTaskSay(aryTalk);
		return
	end
	-- 扣钱
	for i = 1, nRechargeWeek * TONGMAP_RECHARGE_PRICE do
		if (RemoveItemByIndex(aryTongMapItem[i]) ~= 1) then
			WriteLog("[ERR] Lỗi xảy ra khi khấu trừ chi phí gia hạn khu vực bang hội!\t"..GetAccount().."("..GetName()..")");
			return
		end
	end
	-- 设置有效日期
	local szExpireDate = tongmap_add_expire_date(nTongID, nRechargeWeek);
	CreateTaskSay({"<dec><npc>Gia hạn thành công thêm <color=yellow>"..nRechargeWeek.."<color> tuần, có hiệu lực đến <color=yellow>"..szExpireDate.."<color>", "Tiếp túc gia hạn/tongmap_recharge_1", "Rời khỏi/cancel"});
end

-- 增加帮会地图有效日期（单位为周）
function tongmap_add_expire_date(nTongID, nRechargeWeek)
	local nExpireTime = TONG_GetTaskValue(nTongID, TONGTSK_MAP_EXPIRE_TIME);
	local nExpireFmtDate = tonumber(FormatTime2String("%Y%m%d", nExpireTime));
	local nNowTime = GetCurServerTime();
	local nNowFmtDate = tonumber(FormatTime2String("%Y%m%d", nNowTime));
	if (nExpireFmtDate < nNowFmtDate) then
		nExpireTime = nNowTime + nRechargeWeek * WEEK_SECOND_SUM;
	else
		nExpireTime = nExpireTime + nRechargeWeek * WEEK_SECOND_SUM;
	end
	TONG_ApplySetTaskValue(nTongID, TONGTSK_MAP_EXPIRE_TIME, nExpireTime);
	return FormatTime2String("%Y-%m-%d", nExpireTime - DAY_SECOND_SUM);
end

-- 检查帮会地图是否已过有效日期
function tongmap_check_expire(nTongID)
	local nNowTime = GetCurServerTime();
	local nNowFmtDate = tonumber(FormatTime2String("%Y%m%d", nNowTime));
	local nExpireTime = TONG_GetTaskValue(nTongID, TONGTSK_MAP_EXPIRE_TIME);
	local nExpireFmtDate = tonumber(FormatTime2String("%Y%m%d", nExpireTime));
	if (nNowFmtDate >= nExpireFmtDate) then
		return 2;			-- 已过期
	else
		local nRemindTime = nExpireTime - DAY_SECOND_SUM * 1;			-- 1天内提示即将过期
		local nRemindFmtDate = tonumber(FormatTime2String("%Y%m%d", nRemindTime));
		if (nNowFmtDate >= nRemindFmtDate) then
			return 1;		-- 即将过期
		else
			return 0;		-- 正常
		end
	end
end

-- 获取帮会地图有效日期
function tongmap_get_expire_date(nTongID)
	return FormatTime2String("%Y-%m-%d", TONG_GetTaskValue(nTongID, TONGTSK_MAP_EXPIRE_TIME) - DAY_SECOND_SUM);
end

function cancel()
end