Include("\\script\\item\\shengdan_jieri\\200811\\head.lua");

function main()
	christmas_resettask();
	if (GetTask(christmas_bingjing_taskid) == 300000) then
		Say("Đại hiệp đã sử dụng Đại Băng Tinh rồi, không thể tiếp tục sử dụng nữa.", 0);
		return 1;
	end
	SetTask(christmas_bingjing_taskid, 200000);
	Say("Hiện tại đại hiệp có thể thu được kinh nghiệm cao nhất là 2 tỷ.", 0);
end