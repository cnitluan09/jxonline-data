-- 玩ZingPlay获得奖品
-- ZingPlay红包

-- COMMON 常量 --
ZingPlay_Start_Date	= 20081018;		-- 活动起始时间
ZingPlay_End_Date	= 20081107;		-- 红包使用限期


-- TSK 任务变量 --
TSK_ZINGPLAY_VERSION	= 2563;		-- 记录活动起始时间
TSK_ZINGPLAY_MAXEXP		= 2564;		-- 记录获得的经验值

function main()
	local n_date = tonumber(GetLocalDate("%Y%m%d"));
	
	
	local n_cur_date = GetTask(TSK_ZINGPLAY_VERSION);
	
	if (n_cur_date ~= ZingPlay_Start_Date) then
		SetTask(TSK_ZINGPLAY_VERSION, ZingPlay_Start_Date);
		SetTask(TSK_ZINGPLAY_MAXEXP, 0);
	end
	
	local n_max_exp = 200000000;
	local n_one_exp = 20000000;
	
	
	if (n_date >= ZingPlay_Start_Date and n_date <= ZingPlay_End_Date) then
		local n_cur_exp = GetTask(TSK_ZINGPLAY_MAXEXP);
		
		if (n_cur_exp >= n_max_exp) then
			Say(format("Đại hiệp đã nhận được %d kinh nghiệm từ hoạt động ZingPlay, vì vậy không thể tiếp tục sử dụng bao lì xì ZingPlay nữa.", n_max_exp), 0);
			return 1;
		end
		
		SetTask(TSK_ZINGPLAY_MAXEXP, n_cur_exp + n_one_exp);
		AddOwnExp(n_one_exp);
		
		local sz_msg = format("Sử dụng bao lì xì ZingPlay thu được %d kinh nghiệm", n_one_exp);
		
		Msg2Player(sz_msg);
		
		WriteLog(format("%s\tName:%s\tAccount:%s\t%s",
				GetLocalDate("%Y-%m-%d_%X"),
				GetName(),
				GetAccount(),
				sz_msg	));
	else
		
		Say("Hoạt động đã kết thúc, không thể sử dụng vật phẩm này nữa.");
		return 0;
	end
end
