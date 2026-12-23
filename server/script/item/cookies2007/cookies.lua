--2007三月初三--烧饼
--完美的烧饼	6,1,1395,1,0,0
--普通的烧饼	6,1,1396,1,0,0
--未熟的烧饼	6,1,1397,1,0,0

Include("\\script\\event\\cookies2007\\head.lua");

function main(nItemIdx)
	if (checkcookies2007Date(20070506) ~= 1) then
		Say("Bánh này đã quá hạn sử dụng, hãy nhanh chóng vứt bỏ.", 0);
		return 0;
	end;
	
	if (checkcookies2007Limit() ~= 1) then
		Say("Thật ngại quá, chỉ có người chơi <color=yellow>cấp trên 50 đã nạp thẻ<color> mới có thể ăn bánh.", 0);
		return 1;
	end;
	
	local ng, nd, np = GetItemProp(nItemIdx);
	local nexp = 1;
	if (np == 1395) then
		nexp = 800000;
	elseif (np == 1396) then
		nexp = 500000;
	elseif (np == 1397) then
		nexp = 300000;
	else
		print("Error!! It's not Rose for Valentine 2007!!");
		return 1;
	end;
	
	local ncurexp = GetTask(TSK_33_COOKIES_ADDEXP);
	if (ncurexp >= 300000000) then
		Say("Bạn đã ăn quá nhiều bánh, không thể ăn được nữa.", 0);
		Msg2Player("Mỗi người chỉ nhận được tối đa 300 triệu điểm kinh nghiệm khi ăn bánh.");
		return 1;
	elseif ((ncurexp + nexp) > 300000000) then
		nexp = 300000000 - ncurexp
	end;
	
	AddOwnExp(nexp);
	SetTask(TSK_33_COOKIES_ADDEXP, ncurexp + nexp)
	Msg2Player(format("Bạn nhận được %d điểm kinh nghiệm", nexp));
	local szlog = format("[2007Mùng 3 tháng 3]\t%s\tName:%s\tAccount:%s\t Sử dụng %s nhận được %d điểm kinh nghiệm",
				GetLocalDate("%Y-%m-%d %H:%M:%S"),GetName(),GetAccount(),GetItemName(nItemIdx),nexp);
	WriteLog(szlog);
end;