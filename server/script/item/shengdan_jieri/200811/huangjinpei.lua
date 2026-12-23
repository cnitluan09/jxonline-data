Include("\\script\\item\\shengdan_jieri\\200811\\head.lua");

function main()
	christmas_resettask();
	if (GetLevel() < 50 or GetExtPoint(0) < 1) then
		Say("Người chơi phải có đẳng cấp từ 50 trở lên và đã qua nộp thẻ mới sử dụng được Hoàng Kim Bội.", 0);
	end
	if (GetTask(christmas_yupei_taskid) + 30000000 <= 200000000) then
		SetTask(christmas_yupei_taskid, GetTask(christmas_yupei_taskid) + 30000000);
		AddOwnExp(30000000);
	else
		Say("Đại hiệp đã đạt được kinh nghiệm cao nhất, vì vậy không thể tiếp tục sử dụng hoàng kim bội.", 0);
		return 1;
	end
end