--武神赐福
--wushenbless.lua
--使用后可获得2小时(系统时间)在宋金、信使、闯关、联赛、野叟、辉煌之夜中贡献度双倍状态
--Task2509

function main(nItemIdx)
	local nItemTime = GetItemParam(nItemIdx,1);
	local nCurTime = GetCurServerTime();	--秒
	if (nItemTime < nCurTime) then
		Msg2Player("Vật phẩm này đã quá hạn sử dụng.");
		return 0;
	end;
	local nEndTime = nCurTime + 2*60*60;
	SetTask(2509, nEndTime);
	Msg2Player("Trong vòng 2 giờ bạn sẽ được nhân đôi phần thưởng khi tham gia Tống Kim, nhiệm vụ tín sứ, thách thức thời gian, võ lâm liên đấu, nhiệm vụ Dã Tẩu, Đêm huy hoàng")
end;

function GetDesc(nItemIdx)

	local nYear = GetItemParam(nItemIdx, 2) + 2000;
	local nMonth = GetItemParam(nItemIdx, 3);
	local nDate = GetItemParam(nItemIdx, 4);

	return "Thời hạn sử dụng: <color=blue>"..nYear.."năm"..nMonth.."nguyệt "..nDate.."nhật "
end

