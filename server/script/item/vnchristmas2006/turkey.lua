Include([[\script\item\vnchristmas2006\xmas_head.lua]])
function main()
	local nDate = tonumber(GetLocalDate("%Y%m%d%H"));
	if (nDate >= 2007013124) then
		Say("Thức ăn đã quá hạn, không dùng được nữa!", 0);
		return 0;
	end;
	if (isAddExp_Xmasgift(1000000) == 1) then
		Msg2Player("Bạn đã ăn một miếng thịt gà");
	else
		Msg2Player("Tổng kinh nghiệm không được quá 300 triệu. Bạn không thể dùng tiếp nữa.");
		return 1;
	end;
end;

function GetDesc(nItemIdx)
	local szDesc = "\nThời hạn sử dụng: <color=blue>0 giờ ngày 31 tháng 1 năm 2007<color>"
	return szDesc;
end