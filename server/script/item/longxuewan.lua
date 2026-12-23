Include("\\script\\missions\\challengeoftime\\include.lua")
TSK_Longxuewan_Date = 2641
TSK_Longxuewan_Use	= 2642
function main()
	if (GetLevel() < 90 or GetExtPoint(0) == 0) then
		Say("Người chơi phải cấp 90 trở lên và đã nộp thẻ mới sử dụng được", 0);
		return 1
	end
	
	ndate = tonumber(GetLocalDate("%y%m%d"));
	if (ndate ~= GetTask(TSK_Longxuewan_Date)) then
		SetTask(TSK_Longxuewan_Date, ndate);
		SetTask(TSK_Longxuewan_Use, 0);
		if (ndate ~= GetTask(1551)) then
			SetTask(1551, ndate);
			SetTask(1550, COUNT_LIMIT);
		end
	end
		
	if(GetTask(TSK_Longxuewan_Use) >= 2) then
		Say("Mỗi ngày mỗi người chỉ được sử dung 2 Long Huyết Hoàn", 0);
		return 1
	end
	

	SetTask(1550, GetTask(1550) + 1);
	SetTask(TSK_Longxuewan_Use, GetTask(TSK_Longxuewan_Use) + 1);
	Say("Thu được thêm cơ hội 1 lần tham gia hoạt động <thách đấu thời gian>!", 0);
end