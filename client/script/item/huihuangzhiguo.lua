--huihuangzhiguo_level
MX_LANTERN_COUNT = 5
function main(ItemIndex)
	if (GetLevel() < 90 and huihuangzhiguo_level > 1) then
		Say("<#> Độ rèn luyện của ngươi chưa đủ để ăn quả này.", 0)
		return 1
	elseif (GetLevel() >= 90 and GetLevel() < 120 and huihuangzhiguo_level > 2) then
		Say("<#> Độ rèn luyện của ngươi chưa đủ để ăn quả này.", 0)
		return 1
	end
	local nDate = tonumber(date("%m%d"))
	if ( GetTask(2312) ~= nDate ) then
		SetTask(2312, nDate)
		SetTask(2313, 0)
	end
	
	if (huihuang_checkdate(ItemIndex) == -1) then
		Say("<#> Quả Huy Hoàng này đã để hơn một tuần, hình như hư rồi đó!", 0)
		Msg2Player("Quả Huy Hoàng để quá 7 ngày, không thể sử dụng.")
		return
	end
	
	if ( GetTask(2313) >= MX_LANTERN_COUNT ) then
		Say("<#> Hôm nay bạn đã dùng"..MX_LANTERN_COUNT.."Quả Huy Hoàng, công lực gia tăng nhanh quá có khả năng phản tác dụng, mai thử lại đi!", 0)
		return 1
	end
	
	local award_exp = 0
	if (huihuangzhiguo_level == 1) then
		award_exp = 500000
	elseif (huihuangzhiguo_level == 2) then
		award_exp = 2000000
	elseif (huihuangzhiguo_level == 3) then
		award_exp = 3000000
	end
	AddOwnExp(award_exp)
	SetTask(2313, GetTask(2313) + 1)
end

function huihuang_checkdate(ItemIndex)
	local nItemdate = GetItemParam(ItemIndex, 1)
	local nItemYear = floor(nItemdate / 10000)
	local nItemMonth = mod(floor(nItemdate / 100), 100)
	local nItemDay = mod(nItemdate, 100)

	local nRoledate = tonumber(date("%y%m%d"))
	local nRoleYear = floor(nRoledate / 10000)
	local nRoleMonth = mod(floor(nRoledate / 100), 100)
	local nRoleDay = mod(nRoledate, 100)
	
	local offtime = 0
	if (nItemMonth == 2) then
		offtime = (nRoleYear - nItemYear) * 356 + (nRoleMonth - nItemMonth) * 28 + (nRoleDay - nItemDay)
	elseif (nItemMonth == 1 or nItemMonth == 3 or nItemMonth == 5 or nItemMonth == 7 or nItemMonth == 8 or nItemMonth == 10 or nItemMonth == 12)then
		offtime = (nRoleYear - nItemYear) * 356 + (nRoleMonth - nItemMonth) * 31 + (nRoleDay - nItemDay)
	elseif (nItemMonth == 4 or nItemMonth == 6 or nItemMonth == 9 or nItemMonth == 11) then
		offtime = (nRoleYear - nItemYear) * 356 + (nRoleMonth - nItemMonth) * 30 + (nRoleDay - nItemDay)
	end
	
	if (offtime >= 7) then
		return -1
	else
		return 1
	end
end

function GetDesc(nItem)
	nEndTime = GetItemParam(nItem, 1);
	nEndYear = floor( nEndTime / 10000 );
	nEndMonth = mod( floor( nEndTime / 100 ), 100 );
	nEndDay = mod( nEndTime, 100 );
	
	nEndDay = nEndDay + 7
	if (nEndMonth == 1 or nEndMonth == 3 or nEndMonth == 5 or nEndMonth == 7 or nEndMonth == 8 or nEndMonth == 10) then
		if (nEndDay > 31) then
			nEndDay = nEndDay - 31
			nEndMonth = nEndMonth + 1
		end
	elseif (nEndMonth == 4 or nEndMonth == 6 or nEndMonth == 9 or nEndMonth ==11) then
		if (nEndDay > 30) then
			nEndDay = nEndDay - 30
			nEndMonth = nEndMonth + 1
		end
	elseif (nEndMonth == 2) then
		if (nEndDay > 28) then
			nEndDay = nEndDay - 28
			nEndMonth = nEndMonth + 1
		end
	elseif (nEndMonth == 12) then
		if (nEndDay > 31) then
			nEndDay = nEndDay - 31
			nEndMonth = 1
			nEndYear = nEndYear + 1
		end
	end
	return "\nSử dụng được tới ngày:200"..nEndYear.."năm"..nEndMonth.."nguyệt "..nEndDay.."nhật ";
end