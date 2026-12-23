
Include("\\script\\task\\task_addplayerexp.lua");

function main(nItemIdx)
	--疲劳状态
	local nDate = (GetItemParam(nItemIdx, 2)+2000) * 10000 + GetItemParam(nItemIdx, 3);
	local nCurDate = tonumber(GetLocalDate("%Y%m%d"));
	if (nCurDate > nDate) then
		Say("Vật phẩm này đã quá hạn sử dụng!", 0);
		return 0;
	else
		if (GetTiredDegree() == 2) then
			Say("Đang ở trạng thái mệt mỏi, không thể sử dụng vật phẩm này.", 0);
			return 1;
		else
			local nExp= GetItemParam(nItemIdx, 1) * 1000;
			tl_addPlayerExp(nExp);
			Msg2Player(format("Bạn nhận được %d điểm kinh nghiệm", nExp));
			WriteLog(format("[Tích lũy Dã Tẩu]\t%s\tName:%s\tAccount:%s\t nhận được %d điểm kinh nghiệm.",
					GetLocalDate("%Y%m%d %X"),
					GetName(),
					GetAccount(),
					nExp));
			return 0;
		end;
	end;
	return 1;
end;

function GetDesc(nItemIdx)
	local nExp= GetItemParam(nItemIdx, 1) * 1000;
	local nYear = (GetItemParam(nItemIdx, 2)+2000)
	local nMMDD = GetItemParam(nItemIdx, 3)
	local nMonth = floor(nMMDD / 100);
	local nDate = mod(nMMDD , 100);
	
	return format("Điểm kinh nghiệm: %d<enter>Thời hạn sử dụng: %d-%d-%d", nExp, nYear, nMonth,nDate);
end;