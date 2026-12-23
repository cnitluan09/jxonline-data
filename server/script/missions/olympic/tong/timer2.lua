IncludeLib("SETTING"); 
Include("\\script\\missions\\olympic\\head.lua");

function OnTimer() 
timestate = GetMissionV(MS_STATE); 
	V = GetMissionV(MS_NEWSVALUE) + 1;
SetMissionV(MS_NEWSVALUE, V); 


-- script viet hoa By http://tranhba.com  ghi danh giai đoạn 
if (timestate == 5) then 
ReportMemberState(V); 
elseif (timestate == 6) then -- script viet hoa By http://tranhba.com  vào tràng liễu 
ReportEntry(V); 
elseif (timestate == 7) then -- script viet hoa By http://tranhba.com  vòng chiến 
ReportBattle(V); 
elseif (timestate == 8) then 
WaitTime(V); -- script viet hoa By http://tranhba.com  chiến đấu kết thúc , chờ đợi một vòng 
else 
StopMissionTimer(MISSIONID, TIME_NO2); 
end; 
end; 

function WaitTime(V) 
		n = GetMissionV(MS_LUN) + 1;
SetMissionV(MS_LUN,n); 
		n = n+1;
str = " áo vận dự chọn cuộc so tài bang hội tư cách cuộc so tài bây giờ bắt đầu tiến vào thứ "..n.." đổi phiên đích tranh tài vào tràng , xin/mời người dự thi mau sớm vào tràng . "; 
AddGlobalNews(str); 
-- script viet hoa By http://tranhba.com  SortTong(); 
SetMissionV(MS_STATE,6); 
StopMissionTimer(MISSIONID, TIME_NO2); 
StartMissionTimer(MISSIONID, TIME_NO2, TIMER_3); -- script viet hoa By http://tranhba.com  bắt đầu vào tràng tính giờ 
SetMissionV(MS_NEWSVALUE, 0); 
end; 

function ReportMemberState(V) 
-- script viet hoa By http://tranhba.com  ở ghi danh trong lúc , hệ thống định kỳ thông báo nhà chơi trước mặt đích ghi danh tình huống 

if (V == END_TIME) then 
maxn = TableSDD_Search("olympictab",""); 
if (maxn < 2) then 
str = " áo vận dự chọn cuộc so tài bang hội tư cách cuộc so tài ghi danh đã đến giờ , bởi vì vô bang hội ghi danh cầu xin , vì vậy tranh tài hủy bỏ . "; 
AddGlobalCountNews(str); 
CloseMission(MISSIONID); 
elseif (maxn == 2) then 
qname,qx,qy = TableSDD_GetValue("olympictab",1); 
str = " áo vận dự chọn cuộc so tài bang hội tư cách cuộc so tài ghi danh đã đến giờ , bởi vì chỉ có một bang hội "..qname.." ghi danh , vì vậy trực tiếp đạt được xây dựng đại biểu đội tư cách , xin/mời "..qname.." bang chủ mau sớm đến trước khi an cửa hoàng cung lấy được tư cách chứng . "; 
AddGlobalCountNews(str); 
SetMissionV(MS_STATE,9); 
StopMissionTimer(MISSIONID, TIME_NO2); 
else 
SetMissionV(TOTALNUMBER,maxn-1); 
str = " áo vận dự chọn cuộc so tài bang hội tư cách cuộc so tài ghi danh đã đến giờ , bây giờ bắt đầu tiến vào thứ 1 đổi phiên đích tranh tài vào tràng , xin/mời người dự thi mau sớm vào tràng . "; 
AddGlobalNews(str); 
SortTong(); 
SetMissionV(MS_STATE,6); 
StopMissionTimer(MISSIONID, TIME_NO2); 
StartMissionTimer(MISSIONID, TIME_NO2, TIMER_3); -- script viet hoa By http://tranhba.com  bắt đầu vào tràng tính giờ 
SetMissionV(MS_NEWSVALUE, 0); 
end; 
else 
RestMin = END_TIME - V; 
str =" áo vận dự chọn cuộc so tài bang hội tư cách cuộc so tài ghi danh thời gian còn có "..RestMin.." phút , xin trả không có ghi danh đích bang phái bang chủ mau sớm đến trước khi an cửa hoàng cung ghi danh . "; 
AddGlobalCountNews(str); 
end; 
end; 

function ReportEntry(V) -- script viet hoa By http://tranhba.com  vào tràng thời gian 
	n = GetMissionV(MS_LUN) + 1;
if (V == GO_TIME) then 
str = " thứ "..n.." đổi phiên áo vận dự chọn cuộc so tài bang hội tư cách cuộc so tài vào tràng thời gian đã chặn chỉ , tranh tài lập tức bắt đầu !"; 
AddGlobalCountNews(str); 
SetMissionV(MS_STATE,7); 
StopMissionTimer(MISSIONID, TIME_NO1); 
else 
if ((GO_TIME - V) == 3) then 
str = " thứ "..n.." đổi phiên áo vận dự chọn cuộc so tài bang hội tư cách cuộc so tài vào tràng thời gian còn có cuối cùng 1 phút , xin/mời không/chưa vào tràng người mau sớm vào tràng . "; 
AddGlobalCountNews(str) 
elseif ((GO_TIME - V) == 15) then 
str = " thứ "..n.." đổi phiên áo vận dự chọn cuộc so tài bang hội tư cách cuộc so tài vào tràng thời gian còn dư lại 5 phút , xin/mời không/chưa vào tràng người mau sớm vào tràng . "; 
AddGlobalCountNews(str) 
end; 
end; 
end; 

function ReportBattle(V) 

end; 
