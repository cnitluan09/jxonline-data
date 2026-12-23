--传家之书
Include("\\script\\event\\teacher_day_200711\\head.lua");

-- 每个角色只能通过家传之书道具获得5亿经验值得上限 。
--

function main()
	local nDate = tonumber(GetLocalDate("%y%m%d%H"));
	local nExpLimit = GetTask(TSK_TeacherDay200711_UseExpLimit); 
	if ( nExpLimit >= TeacherDay200711_UseExpLimit) then
		Say("Sử dụng bí kíp gia truyền đã đạt giới hạn điểm kinh nghiệm, không thể sử dụng nữa.",0)
		return 1;
	end
	if (GetLevel() < 50) then
		Say("Thật đáng tiếc, chỉ có người chơi <color=yellow>cấp trên 50<color> mới có thể sử dụng bí kíp này.",0)
		return 1;
	end
	if (nDate < TeacherDay200711_START_TIME or nDate > TeacherDay200711_UseLimitTime) then
		Say("Hoạt động đã kết thúc, không thể sử dụng!",0);
		return 0;
	end
	--2.000.000 经验值
	--1,5% 概率获得1颗猩红宝石
	AddOwnExp(2000000);
	SetTask(TSK_TeacherDay200711_UseExpLimit,nExpLimit+2000000);
	if (random(1,10000) <= 150) then
		AddItem(4,353,1,1,0,0)
		Msg2Player(format("Nhận được %d %s",1,"Tinh Hồng Bảo Thạch"))
		WriteLog(format("[%s]\t%s\tName:%s\tAccount:%s\tGetItem %d %s.","Hoạt động Nhà giáo Việt Nam 2007",GetLocalDate("%Y-%m-%d %H:%M"),GetName(), GetAccount(),1,"Tinh Hồng Bảo Thạch"));			
	end
	return 0;
end