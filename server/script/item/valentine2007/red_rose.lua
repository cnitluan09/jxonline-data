--2007年情人节--玫瑰花
--完美的红玫瑰	6,1,1362,1,0,0
--普通的红玫瑰	6,1,1363,1,0,0
--红玫瑰花蕾	6,1,1364,1,0,0

Include("\\script\\event\\valentine2007\\head.lua");

function main(nItemIdx)
	if (checkValentine2007Date(20070306) ~= 1) then
		Say("Hoa hồng này để đã lâu, bây giờ đã khô héo", 0);
		return 0;
	end;
	
	if (checkValentine2007Limit() ~= 1) then
		Say("Thật ngại quá, chỉ có người chơi cấp trên 80 <color=yellow>đã nạp thẻ<color> mới có thể sử dụng hoa hồng.", 0);
		return 1;
	end;
	
	local ng, nd, np = GetItemProp(nItemIdx);
	local nexp = 1;
	if (np == 1362) then
		nexp = 1500000;
	elseif (np == 1363) then
		nexp = 1000000;
	elseif (np == 1364) then
		nexp = 500000;
	else
		print("Error!! It's not Rose for Valentine 2007!!");
		return 1;
	end;
	
	local ncurexp = GetTask(TSK_VALENTINE_ROSE_ADDEXP);
	if (ncurexp >= 100000000) then
		Say("Bạn đã sử dụng quá nhiều hoa hồng, không thể sử dụng tiếp tục!", 0);
		Msg2Player("Mỗi người sử dụng hoa hồng chỉ nhận được tối đa là 100 triệu điểm kinh nghiệm.");
		return 1;
	elseif ((ncurexp + nexp) > 100000000) then
		nexp = 100000000 - ncurexp
	end;
	
	AddOwnExp(nexp);
	SetTask(TSK_VALENTINE_ROSE_ADDEXP, ncurexp + nexp)
	Msg2Player(format("Bạn nhận được %d điểm kinh nghiệm", nexp));
	local szlog = format("[Lễ tình nhân 2007]\t%s\tName:%s\tAccount:%s\t sử dụng %s nhận được %d điểm kinh nghiệm",
				GetLocalDate("%Y-%m-%d %H:%M:%S"),GetName(),GetAccount(),GetItemName(nItemIdx),nexp);
	WriteLog(szlog);
end;