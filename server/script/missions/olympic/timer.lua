IncludeLib("SETTING"); 
Include("\\script\\missions\\olympic\\head.lua");

function OnTimer() 
timestate = GetMissionV(MS_STATE); 
	V = GetMissionV(MS_NEWSVALUE) + 1;
SetMissionV(MS_NEWSVALUE, V); 


-- script viet hoa By http://tranhba.com  ghi danh giai đoạn 
if (timestate == 1) then 
ReportMemberState(V); 
elseif (timestate == 2) then -- script viet hoa By http://tranhba.com  vào tràng liễu 
ReportEntry(V); 
elseif (timestate == 3) then -- script viet hoa By http://tranhba.com  vòng chiến 
ReportBattle(V); 
elseif (timestate == 4) then 
WaitTime(V); -- script viet hoa By http://tranhba.com  chiến đấu kết thúc , chờ đợi một vòng 
else 
StopMissionTimer(MISSIONID, TIME_NO1); 
end; 
end; 

function WaitTime(V) 
str1 = GetMissionS(FACTIONS); 
		n = GetMissionV(MS_LUN) + 1;
SetMissionV(MS_LUN,n); 
		n = n+1;
str = str1.." đứng hàng vị cuộc so tài bây giờ bắt đầu tiến vào thứ "..n.." đổi phiên đích tranh tài vào tràng , xin/mời người dự thi mau sớm vào tràng . "; 
AddGlobalNews(str); 
-- script viet hoa By http://tranhba.com  RandomCamp() 
SetMissionV(MS_STATE,2); 
StopMissionTimer(MISSIONID, TIME_NO1); 
StartMissionTimer(MISSIONID, TIME_NO1, TIMER_3); -- script viet hoa By http://tranhba.com  bắt đầu vào tràng tính giờ 
SetMissionV(MS_NEWSVALUE, 0); 
end; 

function ReportMemberState(V) 
-- script viet hoa By http://tranhba.com  ở ghi danh trong lúc , hệ thống định kỳ thông báo nhà chơi trước mặt đích ghi danh tình huống 

str1 = GetMissionS(FACTIONS); 
if (V == END_TIME) then 
maxn = TableSDD_Search("olympictab",""); 
if (maxn < 3) then 
str = str1.." đứng hàng vị cuộc so tài ghi danh đã đến giờ , bởi vì ghi danh nhân số không đủ tranh tài yêu cầu , vì vậy tranh tài hủy bỏ . "; 
AddGlobalCountNews(str); 
CloseMission(MISSIONID); 
else 
SetMissionV(TOTALNUMBER,maxn-1); 
str = str1.." đứng hàng vị cuộc so tài ghi danh đã đến giờ , bây giờ bắt đầu tiến vào thứ 1 đổi phiên đích tranh tài vào tràng , xin/mời người dự thi mau sớm vào tràng . "; 
AddGlobalNews(str); 
RandomCamp(); 
SetMissionV(MS_STATE,2); 
StopMissionTimer(MISSIONID, TIME_NO1); 
StartMissionTimer(MISSIONID, TIME_NO1, TIMER_3); -- script viet hoa By http://tranhba.com  bắt đầu vào tràng tính giờ 
SetMissionV(MS_NEWSVALUE, 0); 
end; 
else 
RestMin = END_TIME - V; 
str =str1.." đứng hàng vị cuộc so tài ghi danh thời gian còn có "..RestMin.." phút , xin/mời 81 cấp trở lên "..str1.." nhân sĩ mau sớm đến trước khi an cửa hoàng cung ghi danh . "; 
AddGlobalCountNews(str); 
end; 
end; 

function ReportEntry(V) -- script viet hoa By http://tranhba.com  vào tràng thời gian 
str1 = GetMissionS(FACTIONS); 
	n = GetMissionV(MS_LUN) + 1;
if (V == GO_TIME) then 
str = " thứ "..n.." đổi phiên "..str1.." đứng hàng vị cuộc so tài vào tràng thời gian đã chặn chỉ , tranh tài chính thức bắt đầu !"; 
AddGlobalCountNews(str); 
Msg2MSAll(MISSIONID,str); 
RunMission(MISSIONID); 
StopMissionTimer(MISSIONID, TIME_NO1); 
StartMissionTimer(MISSIONID, TIME_NO1, TIMER_2); -- script viet hoa By http://tranhba.com  bắt đầu tranh tài tính giờ 
SetMissionV(MS_NEWSVALUE, 0); 
else 
RestMin = floor((GO_TIME - V) / 3); 
RestSec = mod((GO_TIME - V),3) * 20; 

-- script viet hoa By http://tranhba.com  str = " thứ "..n.." đổi phiên "..str1.." đứng hàng vị cuộc so tài vào tràng thời gian còn có "..RestMin.." phút , xin/mời không/chưa vào tràng người mau sớm vào tràng . "; 
-- script viet hoa By http://tranhba.com  AddGlobalCountNews(str); 

if (RestMin > 0) and (RestSec == 0) then 
str = " thứ "..n.." đổi phiên "..str1.." đứng hàng vị cuộc so tài vào tràng thời gian còn có "..RestMin.." phút , xin/mời không/chưa vào tràng người mau sớm vào tràng . "; 
Msg2MSAll(MISSIONID, str); 
if ((GO_TIME - V) == 3) then 
str = " thứ "..n.." đổi phiên "..str1.." đứng hàng vị cuộc so tài vào tràng thời gian còn có cuối cùng 1 phút , xin/mời không/chưa vào tràng người mau sớm vào tràng . "; 
AddGlobalCountNews(str) 
elseif ((GO_TIME - V) == 15) then 
str = " thứ "..n.." đổi phiên "..str1.." đứng hàng vị cuộc so tài vào tràng thời gian còn dư lại 5 phút , xin/mời không/chưa vào tràng người mau sớm vào tràng . "; 
AddGlobalCountNews(str) 
end 
elseif (RestMin == 0) then 
str = " thứ "..n.." đổi phiên "..str1.." đứng hàng vị cuộc so tài vào tràng thời gian còn có "..RestSec.." giây . "; 
Msg2MSAll(MISSIONID, str); 
end; 
end; 
end; 

function ReportBattle(V) -- script viet hoa By http://tranhba.com  chiến đấu tiến hành trong quá trình 

if (V == FIGHT_TIME) then 
CalcScore(); 
EndFight(); 
else 
if ScanFight() == 0 then 
SortScore() 
EndFight() 
else 
RestMin = floor((FIGHT_TIME - V) / 3); 
RestSec = mod((FIGHT_TIME - V),3) * 20; 

if (RestMin == 0) then 
Msg2MSAll(MISSIONID, "<#> chiến đấu giai đoạn , tranh tài còn thừa lại thời gian "..RestSec.."<#> giây . "); 
elseif (RestSec == 0) then 
Msg2MSAll(MISSIONID, "<#> chiến đấu giai đoạn , tranh tài còn thừa lại thời gian "..RestMin.."<#> phút . "); 
else 
Msg2MSAll(MISSIONID, "<#> chiến đấu giai đoạn , tranh tài còn thừa lại thời gian "..RestMin.."<#> phân "..RestSec.."<#> giây . "); 
end; 
end; 
end; 
end; 

function ScanFight() 
OldPlayer = PlayerIndex; 
	maxn = floor((GetMissionV(TOTALNUMBER) + 1) / 2);
kflag = 0; 
for i = 1,maxn do 
j = i*2; 
idx , pidx = GetNextPlayer(MISSIONID, 0, j-1); 
idy , pidy = GetNextPlayer(MISSIONID, 0, j); 

if (pidx > 0) and (pidy == 0) then 
PlayerIndex = pidx; 
AddScore(3); 
elseif (pidy > 0) and (pidx == 0) then 
PlayerIndex = pidy; 
AddScore(3); 
elseif (pidx > 0) and (pidy > 0) then 
kflag = 1; 
end; 
end; 
PlayerIndex = OldPlayer; 
return kflag; 
end; 

function EndFight() 
str1 = GetMissionS(FACTIONS); 
	n = GetMissionV(MS_LUN) + 1;
if (n >= FIGHTS) then 
maxn = GetMissionV(TOTALNUMBER1); 
		SetMissionV(FIGHT_MODE,GetMissionV(FIGHT_MODE) + 1);		

if (maxn < 5) then 
for i = 1,maxn do 
pname,px,py = TableSDD_GetValue("olympictab",i); 
				px = px + 65536;
TableSDD_SetValue("olympictab",i,pname,px,py); 
end; 
end; 

if (maxn == 2) then 
pname,px,py = TableSDD_GetValue("olympictab",1); 
str = str1.." đứng hàng vị cuộc so tài thứ "..n.." đổi phiên tranh tài kết thúc , đến đây tất cả tranh tài đã toàn bộ kết thúc . vô địch là #"..pname; 
AddGlobalNews(str); 
CloseMission(MISSIONID); 
else 
maxn = TableSDD_Search("olympictab","") - 1; 
for i = 1,maxn do 
qname,qx,qy = TableSDD_GetValue("olympictab",i); 
TableSDD_SetValue("olympictab",i,qname,qx,0); 
end; 
str = str1.." đứng hàng vị cuộc so tài thứ "..n.." đổi phiên tranh tài kết thúc , xin/mời người dự thi chuẩn bị một cuộc tranh tài , tranh tài đem ở 5 phút sau vào tràng . "; 
AddGlobalNews(str); 
SetMissionV(MS_STATE,4); 
StopMissionTimer(MISSIONID, TIME_NO1); 
StartMissionTimer(MISSIONID, TIME_NO1, TIMER_4); -- script viet hoa By http://tranhba.com  bắt đầu vào tràng tính giờ 
SetMissionV(MS_NEWSVALUE,0); 
RandomCamp(); 
end; 
else 
str = str1.." đứng hàng vị cuộc so tài thứ "..n.." đổi phiên tranh tài kết thúc , xin/mời người dự thi chuẩn bị một cuộc tranh tài , tranh tài đem ở 5 phút sau vào tràng . "; 
AddGlobalNews(str); 
SetMissionV(MS_STATE,4); 
StopMissionTimer(MISSIONID, TIME_NO1); 
StartMissionTimer(MISSIONID, TIME_NO1, TIMER_4); -- script viet hoa By http://tranhba.com  bắt đầu vào tràng tính giờ 
SetMissionV(MS_NEWSVALUE,0); 
RandomCamp(); 
end; 
end; 
