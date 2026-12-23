Include([[\script\missions\tong\collectgoods\head.lua]]);

function InitMission()
	local i;
	for i = 1, 40 do
		SetMissionV(i, 0);
	end;
	
	for i = 1, 10 do
		SetMissionS(i, "");
	end;
	
	strGlbNews = "Võ lâm minh chủ đang tập trung các nhân sỹ tổ chức đi tìm túi hàng hóa của Tây Hạ thương nhân về, mọi người có thể đến Tổng quản Hoạt động phường để báo danh tham gia."
	AddGlobalNews(strGlbNews);
	SetGlbValue(GLB_COLLG_PHASE, 1);	--可以开始报名了
	gb_SetTask(COLLG_NAME, 1, 1);
	StartMissionTimer(COLLG_PREPAREMISSIONID, COLLG_PREPARETIME, COLLG_RUNINTERVER);
end;

function RunMission()
end;

function EndMission()
	StopMissionTimer(COLLG_PREPAREMISSIONID, COLLG_PREPARETIME);
	SetGlbValue(GLB_COLLG_PHASE, 2); --禁止再进来报名
	gb_SetTask(COLLG_NAME, 1, 2);
	collg_gameover(COLLG_MAPID[1], COLLG_PREPAREMISSIONID);
end;

function OnLeave()
end
