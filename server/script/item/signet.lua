Include("\\script\\tong\\tong_award_head.lua");
Include("\\script\\global\\signet_head.lua")

function main(nItemIndex)
	local nItemTime = GetItemParam(nItemIndex,1);
	
	if (signet_clude_use(nItemIndex) == 0) then
		return 1
	end
	
	if (GetWeeklyOffer() >= MAX_WEEK_CONTRIBUTION)	then
		Say("Điểm cống hiến đã đạt giới hạn tuần, chỉ có thể bổ sung vào ngân sách kiến thiết và ngân sách chiến bị. Có muốn sử dụng đạo cụ này không?", 
		2,
		"Sử dụng /#signet_sure_use("..nItemIndex..")",
		"Hủy bỏ /cancel")
		return 1
	end
	--增加个人贡献度及帮会基金
	tongaward_fenglingdui()
end


function GetDesc(nItemIndex)
	local nYear = GetItemParam(nItemIndex, 2)
	local nMonth = GetItemParam(nItemIndex, 3)
	local nDate = GetItemParam(nItemIndex, 4)

	return "Thời hạn sử dụng: <color=blue>"..nYear.."năm"..nMonth.."nguyệt "..nDate.."nhật "
end

function PickUp( nItemIndex, nPlayerIndex )
	local _, nTongID = GetTongName()
	if (nTongID > 0) then
		TONG_ApplyAddTaskValue(nTongID, TONGTSK_MONEYBOX_DROPMAX, 1)
	end
	return 1
end

function signet_sure_use(nItemIndex)
	if (signet_clude_use(nItemIndex) == 0) then
		return 0
	end
	
	if (RemoveItemByIndex(nItemIndex) == 1) then
		tongaward_fenglingdui()
	else
		print("Thao tác hủy bỏ Sát giả ấn gặp lỗi!")
	end
end

function signet_clude_use(nItemIndex)
	local nParam1 = GetItemParam(nItemIndex, 1)
	local nCurTime = GetCurServerTime()	--/秒
	local szItemName = GetItemName(nItemIndex)
	if (nCurTime >= nParam1) then
		Msg2Player(szItemName.." đã hào mòn, không thể sử dụng!")
		RemoveItemByIndex(nItemIndex)
		return 0
	end
	local _, nTongID = GetTongName()

	if (nTongID == 0) then
		Msg2Player("Không có trong bang hội, không thể sử dụng đạo cụ này.")
		return 0
	end

	if (TONGM_GetFigure(nTongID, GetName()) == TONG_RETIRE) then
		Msg2Player("ẩn sỹ không thể sử dụng đạo cụ này.")
		return 0
	end	
	return 1
end