Include("\\script\\lib\\gb_modulefuncs.lua")
IncludeLib("LEAGUE")
MAX_TJL_USE_COUNT = 5
str_endmsg = "Thiên Cơ Lệnh bạn sử dụng đã đạt giới hạn tối đa là "..MAX_TJL_USE_COUNT.." lần, vì thế bị hủy bỏ khỏi hành trang!";

function main(nItem)
	local nUsedCount = GetItemParam(nItem, 1);

	Msg2Player("Bạn đã sử dụng 1 Thiên Cơ Lệnh! Trong vòng 1 giờ, bạn sẽ biết được tin tức nhặt vật phẩm quý ở khu vực mình đang đứng.")
	AddSkillState(707, 1, 1, 18*60*60);

	nUsedCount = nUsedCount + 1
	if (nUsedCount >= MAX_TJL_USE_COUNT) then
		Msg2Player(str_endmsg)
		return 0
	else
		SetItemMagicLevel(nItem, 1, nUsedCount)
	end
	SyncItem(nItem)
	return 1
end

function GetDesc(nItem)
	local nUsedCount = GetItemParam(nItem, 1);
	return "Số lần sử dụng còn lại: " ..(MAX_TJL_USE_COUNT - nUsedCount).." / "..MAX_TJL_USE_COUNT
end