Include("\\script\\missions\\tong\\tong_springfestival\\head.lua");

function InitMission()
	local i;
	for i = 1, 40 do
		SetMissionV(i, 0);
	end;
	
	for i = 1, 10 do
		SetMissionS(i, "");
	end;
	
	strGlbNews = format("Tên quan phủ bù nhìn đang say ngủ, đành phải nhờ các vị nhân sỹ bang hội đi đánh đuổi %s, nhân sỹ nào muốn giúp sức có thể đến Tổng quản Hoạt động phường ở khu vực bang hội mình để báo danh tham gia.",SF_ANIMALNAME);
	AddGlobalNews(strGlbNews);
	SetGlbValue(GLB_SF_PHASE, 1);	--可以开始报名了
	gb_SetTask(FESTIVAL_SHREWMOUSE, 1, 1);
	StartMissionTimer(SF_PREPAREMISSIONID, SF_PREPARETIME, SF_RUNINTERVER); --
end;

function EndMission()
	StopMissionTimer(SF_PREPAREMISSIONID, SF_PREPARETIME);
	festival_gameover(SF_MAPID[1], SF_PREPAREMISSIONID);
end;

function OnLeave()
end
