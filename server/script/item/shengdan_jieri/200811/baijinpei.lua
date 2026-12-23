Include("\\script\\item\\shengdan_jieri\\200811\\head.lua");

function main()
	christmas_resettask();
	if (GetLevel() < 50 or GetExtPoint(0) < 1) then
		Say("Người chơi phải qua nạp thẻ và đẳng cấp từ 50 trở lên mới có thể sử dụng Bạch Kim Bội", 0);
	end
	if (GetTask(christmas_yupei_taskid) + 40000000 <= 200000000) then	
		SetTask(christmas_yupei_taskid, GetTask(christmas_yupei_taskid) + 40000000);
		AddOwnExp(40000000);
	else
		Say("Đã đạt đến giới hạn kinh nghiệm cho phép, không thể sử dụng thêm Bạch Kim  Bội.", 0);
		return 1;
	end
end