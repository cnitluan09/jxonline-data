IncludeLib("SETTING")

TSK_Lingyao_Date	= 2640

function main()
	if ((GetLevel() < 50 or GetExtPoint(0) == 0)and ST_IsTransLife() ~= 1) then
		Say("Cấp 50 trở lên và đã nộp thẻ mới sử dụng được", 0);
		return 1
	end
	
	ndate = tonumber(GetLocalDate("%y%m%d"));
	if (ndate ~= GetTask(TSK_Lingyao_Date)) then
		SetTask(TSK_Lingyao_Date, ndate);
		AddOwnExp(1000000);
	else
		Say("Một ngày chỉ có thể sử dụng được 1 Thiên Niên Linh Dược", 0);
		return 1
	end
	local nLastTime = FormatTime2Number(GetCurServerTime());
	Msg2Player(nLastTime)
end
