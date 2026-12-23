Include("\\script\\lib\\awardtemplet.lua")
--Include("\\script\\EventThangLong1000\\head.lua")
tbTTLDai= 
{
	{szName = "Thăng Thiên Lệnh(đại)", tbProp = {6,1, 30051,1,0,0}, nExpiredTime = 20101025, nCount = 2},
}

function main(nItemIndex)
	local nItemData	= tonumber(FormatTime2String("%Y%m%d%H%M",ITEM_GetExpiredTime(nItemIndex)));
	local nDate = tonumber(GetLocalDate("%Y%m%d%H%M"))
	if nDate > nItemData then
		Msg2Player("Vật phẩm quá hạn sử dụng, tự động mất đi.")
		return 0;
	end

	if CalcFreeItemCellCount() < 5 then
			Talk(1, "", "Hành trang không đủ 5 ô trống.");
			return 1
	end
	tbAwardTemplet:GiveAwardByList(tbTTLDai, "Event 1000 Năm Thăng Long, Use Thăng Long Lệnh");
	Msg2Player("Đại hiệp nhận 2 Thăng Thiên Lệnh (đại)")
	WriteLog(date("%Y%m%d %H%M%S").."\t".."Event 1000 Năm Thăng Long"..GetAccount().."\t"..GetName().."\t".."Sử dụng thành công Thiên Long Lệnh ")
end
