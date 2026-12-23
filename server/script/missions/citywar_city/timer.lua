Include("\\script\\missions\\citywar_city\\head.lua");
Include("\\script\\missions\\citywar_city\\ctc3tru.lua");

function OnTimer()
	timestate = GetMissionV(MS_STATE);
	V = GetMissionV(MS_NEWSVALUE);
	SetMissionV(MS_NEWSVALUE, V+1);
	if (timestate == 2) then --开战了
		ReportBattle(V);
	end;
end;

function ReportBattle(V)
--战斗进行过程中，系统定期通知石碑的情况
	local Ctc3tru_GameCity = Ctc3tru_GetNameCityWarWithnCan1to7(GetWarOfCity());
	gametime = (floor(GetMSRestTime(MISSIONID,13) / 18));
	RestMin, RestSec = GetMinAndSec(gametime);
	str = format("Hiện tại <color=yellow>%s<color> đang tranh đoạt quyết liệt! Thời gian còn <color=green>%d<color> phút; hiện tại <color=green>%d<color> Long trụ đã hồi phục thuộc tính ", Ctc3tru_GameCity, RestMin, MS_SYMBOLCOUNT);
	for i = 1, MS_SYMBOLCOUNT do 
		if (GetMissionV(MS_SYMBOLBEGIN + i - 1)  == 1) then
			str = str .. "<color=green>Phe Thủ. "	;
		else 	
			str = str .. "<color=yellow>Phe Công. ";
		end;
	end;

	--2004.11.5关闭向全球发送广播的功能
	--if (mod(V, 18) == 0) then 
	--	AddGlobalNews(str)
	--else
		Msg2MSAll(MISSIONID, str)
	--end;
end;
 