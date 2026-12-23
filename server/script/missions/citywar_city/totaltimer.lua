Include("\\script\\missions\\citywar_city\\head.lua");
Include("\\script\\missions\\citywar_city\\ctc3tru.lua");

function OnTimer()
	local Ctc3tru_GameCity = Ctc3tru_GetNameCityWarWithnCan1to7(GetWarOfCity());
	WriteLog(GetLoop().."Đến giờ thi đấu. ");
	timestate = GetMissionV(MS_STATE);
	str = format("thành <color=yellow>%s<color> kết thúc thời gian tranh đoạt!! Hiện tại <color=green>%d<color> Long trụ đã hồi phục thuộc tính", Ctc3tru_GameCity, MS_SYMBOLCOUNT);
	for i = 1, MS_SYMBOLCOUNT do 
		if (GetMissionV(MS_SYMBOLBEGIN + i - 1)  == 1) then
			str = str .. "<color=green>Phe Phòng Thủ. "	;
		else 	
			str = str .. "<color=green>Phe Tấn Công. ";
		end;
	end;
	
	if (timestate == 2) then --开战中
		nCount = CheckWin();
		if (nCount > MS_SYMBOLCOUNT / 2) then 
			str = format("Phe tấn công cuối cùng %s: %s giành thắng lợi hoàn toàn! Nhận được quyền thống trị %s?",str,GetGamerName(2),Ctc3tru_GameCity);
			AddGlobalNews(str);
			GameWin(2)
			return
		else
			str = format("Phe phòng thủ cuối cùng %s: %s thắng lợi hoàn toàn! Tiếp tục giữ quyền thống trị %s?",str,GetGamerName(2),Ctc3tru_GameCity);
			AddGlobalNews(str);
			GameWin(1)
			return
		end;
	end;

	CloseMission(MISSIONID);
end;
