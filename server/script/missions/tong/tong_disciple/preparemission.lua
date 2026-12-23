Include([[\script\missions\tong\tong_disciple\head.lua]]);

function InitMission()
	local i;
	for i = 1, 40 do
		SetMissionV(i, 0);
	end;
	
	for i = 1, 10 do
		SetMissionS(i, "");
	end;
	
	strGlbNews = "Các bang hội đang tổ chức các nhân sỹ đi chiêu mộ đệ tử, làm lực lượng hậu bị lâu dài, Tổng quản Hoạt động phường đang chờ đợi mọi người đến giúp một tay."
	AddGlobalNews(strGlbNews);
	SetGlbValue(GLB_DIS_PHASE, 1);	--可以开始报名了
	gb_SetTask(CHRISMAS_SHREWMOUSE, 1, 1);
	StartMissionTimer(DIS_PREPAREMISSIONID, DIS_PREPARETIME, DIS_RUNINTERVER); --
end;

function RunMission()
end;

function EndMission()
	StopMissionTimer(DIS_PREPAREMISSIONID, DIS_PREPARETIME);
	gameover(DIS_MAPID[1], DIS_PREPAREMISSIONID);
end;

function OnLeave()
end
