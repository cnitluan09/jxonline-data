--huihuangzhiguo_level
MX_LANTERN_COUNT = 1;
GOLDFRUIT_MX_COUNT = 30;
TASKIDDAY = 2321;
TASKMAXEAT = 2314;
TASKEATCOUNT = 2322;

function main(ItemIndex)
	if (GetLevel() < 120) then
		Say("<#> Độ rèn luyện của ngươi chưa đủ để ăn quả này.", 0)
		return 1
	end
	local nDate = tonumber(date("%m%d"))
	if ( GetTask(TASKIDDAY) ~= nDate ) then
		SetTask(TASKIDDAY, nDate)
		SetTask(TASKEATCOUNT, 0);
	end
	
	if (huihuang_checkdate(ItemIndex) == -1) then
		Say("<#> Quả Hoàng Kim này đã để hơn 1 tuần, hình như đã hư mất rồi!!", 0)
		Msg2Player("Quả Hoàng Kim này đã để quá 7 ngày, không thể ăn nữa.")
		return 0
	end
	
	if ( GetTask(TASKIDDAY) == nDate and 1 <= GetTask(TASKEATCOUNT)) then
		Say("<#> Hôm nay bạn đã dùng"..MX_LANTERN_COUNT.."Quả Hoàng Kim, công lực gia tăng quá nhanh có thể dẫn tới phản tác dụng, mai quay lại đi!", 0)
		Msg2Player("Quả Hoàng Kim mỗi ngày chỉ sử dụng được một quả, mai quay lại đi!")
		return 1
	end
	
	if ( GetTask(TASKMAXEAT) >= GOLDFRUIT_MX_COUNT ) then --如果超过了30个，就不能再吃了；
		Say("<#> Bạn đã ăn qua"..GOLDFRUIT_MX_COUNT.."Quả Hoàng Kim, sử dụng nhiều sẽ phản tác dụng đấy!", 0)
		Msg2Player("Bạn đã ăn qua "..GOLDFRUIT_MX_COUNT.."Quả Hoàng Kim, không thể ăn được nữa!")
		return 1
	end	
	
	SetTask(TASKMAXEAT, GetTask(TASKMAXEAT) + 1)	--如何保证从1开始计数呢？？
	SetTask(TASKEATCOUNT, 1)
	local award_exp = 30000000
	AddOwnExp(award_exp)
	return 0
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