Include("\\script\\item\\shengdan_jieri\\200811\\head.lua");

function main()
	christmas_resettask();
	SetTask(christmas_bingjing_taskid, 300000);
	Say("Đại hiệp có thể thu được kinh nghiệm cao nhất là 3 tỷ.", 0);
end