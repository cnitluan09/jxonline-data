IncludeLib("SETTING"); 
Include("\\script\\missions\\olympic\\head.lua");

function main() 

-- script viet hoa By http://tranhba.com  thiết trí trở về điểm 
x,y,z = GetWorldPos(); 
SetTask(300, x); 
SetTask(301, y); 
SetTask(302, z); 

idx = SubWorldID2Idx(MapTab); 
if (idx == -1) then 
ErrorMsg(3) 
return 
end; 

OldSubWorld = SubWorld; 
SubWorld = idx; 
ms_state = GetMissionV(MS_STATE); 
fs = GetMissionS(FACTIONS); 

if (ms_state == 0) then 
Say("Thống lĩnh cấm vệ # bây giờ không có bất kỳ tranh tài , ngươi cần khởi động tranh tài sao ? ", 4,"Khởi động tranh tài một mình đấu đứng hàng vị cuộc so tài /StartReady","Khởi động bang hội tư cách cuộc so tài /StartTong","Tra xét thượng cấp một đoạn đích tranh tài kết quả /Result","Không cần /OnCancel"); 
elseif (ms_state == 1) then 
Say("Thống lĩnh cấm vệ # nơi này là đồng môn phái cao thủ đứng hàng vị cuộc so tài đích cuộc so tài tràng , bây giờ đang cử hành "..fs.." đứng hàng vị tranh tài , các hạ là hay không có hứng thú tham gia ? ", 3,"Hảo nha , ta tham gia /OnRegister","Đứng hàng vị cuộc so tài đích quy tắc là cái gì ? /OnHelp","Ta nữa chuẩn bị một chút /OnCancel"); 
elseif (ms_state == 2) then 
OnReady(); -- script viet hoa By http://tranhba.com  chuẩn bị vào tràng 
elseif (ms_state == 3) then 
ErrorMsg(1) 
elseif (ms_state == 4) then 
Result() 
elseif (ms_state == 5) then 
Say("Thống lĩnh cấm vệ # nơi này đang cử hành áo vận dự chọn cuộc so tài chi bang hội tư cách cuộc so tài , đắt giúp có hay không có hứng thú tham gia ? ", 4,"Hảo nha , ta tham gia /OnRegister1","So tài quy tắc là cái gì ? /OnHelp1","Tuần tra một cái có những bang phái báo danh /LookRegister","Ta nữa chuẩn bị một chút /OnCancel"); 
elseif (ms_state == 6) then 
OnEntry() -- script viet hoa By http://tranhba.com  bang hội vào tràng 
elseif (ms_state == 7) then 
ErrorMsg(1) -- script viet hoa By http://tranhba.com  bang hội vòng chiến 
elseif (ms_state == 8) then 
TongWait() -- script viet hoa By http://tranhba.com  bang hội bang hội vòng kế tiếp 
elseif (ms_state == 9) then 
EndTong() -- script viet hoa By http://tranhba.com  bang hội kết thúc 
else 
ErrorMsg(3) 
end; 
SubWorld = OldSubWorld; 
end; 

function LookRegister() 
str = " bang hội tư cách cuộc so tài đã ghi danh đích danh sách như sau #<enter><enter>"; 
maxn = TableSDD_Search("olympictab","") - 1; 
for i = 1,maxn do 
qname,qx,qy = TableSDD_GetValue("olympictab",i); 
str = str.." "..qname 
end; 
Say(str,0); 
end; 

function EndTong() 
qname,qx,qy = TableSDD_GetValue("olympictab",1); 
if (GetTong() == qname) and (GetName() == GetTongMaster()) then 
SetTask(OLYMPICFLAG,30); 
Say("Ngươi đã lấy được lĩnh đội đích tư cách , cần nhận lấy những đội viên khác đích vào tràng khoán sao ? ",0); 
CloseMission(MISSIONID); 
else 
Say("Bang hội "..qname.." đã lấy được lĩnh đội đích tư cách . ",0) 
end; 
end; 

function StartTong() 
OldSubWorld = SubWorld; 
idx = SubWorldID2Idx(MapTab); 
SubWorld = idx; 
ms_state = GetMissionV(MS_STATE); 

if (ms_state == 0) then 
OpenMission(MISSIONID); 

str = " bây giờ áo vận dự chọn cuộc so tài bang hội tư cách cuộc so tài bắt đầu ghi danh , hoan nghênh tất cả bang hội đích bang chủ tới trước trước khi an cửa hoàng cung ghi danh dự thi , tiền ghi danh 100 vạn . "; 
AddGlobalNews(str); 
SetMissionV(MS_STATE,5); 
StartMissionTimer(MISSIONID, TIME_NO2, TIMER_5); -- script viet hoa By http://tranhba.com  bắt đầu ghi danh tính giờ 
end; 

SubWorld = OldSubWorld; 
end; 

function TongWait() 
str = " bang hội tư cách cuộc so tài tiến vào vòng kế tiếp tranh tài danh sách như sau #<enter><enter>"; 
maxn = TableSDD_Search("olympictab","") - 1; 
for i = 1,maxn do 
qname,qx,qy = TableSDD_GetValue("olympictab",i); 
if (qy == 0) then 
str = str.." "..qname.."# đổi phiên vô ích <enter>" 
elseif (mod(qy,2) == 0) then 
str = str.." "..qname.." VS" 
else 
str = str.." "..qname.."<enter>" 
end; 
end; 
Say(str,0); 
end; 

function Result() 
if (GetMissionV(FIGHT_MODE) == 0) then 
maxn = TableSDD_Search("olympictab",""); 
maxn = maxn - 1; 
if (maxn > 16) then 
maxn = 16 
end; 
str = " hiện giai đoạn đứng hàng vị cuộc so tài trước "..maxn.." tên tích phân như sau #<enter><enter>"; 
else 
str = " hiện giai đoạn cuộc thi vòng loại tiến vào hạ đổi phiên tranh tài danh sách cùng tích phân như sau #<enter><enter>"; 
maxn = GetMissionV(TOTALNUMBER1); 
end; 
if (maxn < 2) then 
str = " bây giờ còn không có bất kỳ so tài tích phân . " 
else 
-- script viet hoa By http://tranhba.com  Msg2Player("maxn="..maxn); 

for i = 1,maxn do 
qname,qx,qy = TableSDD_GetValue("olympictab",i); 
px = floor(qx / 256); 
px = mod(px,256); 
if (qy == 0) then 
px = px - FIGHTS * 3 
str = str.." thứ "..i.." tên #"..qname.."#"..px.." phân , đổi phiên vô ích <enter>" 
else 
str = str.." thứ "..i.." tên #"..qname.."#"..px.." phân <enter>" 
end; 
end; 
m = TableSDD_Search("olympictab","") - 1; 
if (GetMissionV(FIGHT_MODE) ~= 0) and (maxn < m) then 
			for i = maxn+1,m do
qname,qx,qy = TableSDD_GetValue("olympictab",i); 
px = floor(qx / 256); 
px = mod(px,256); 
str = str.." thứ "..i.." tên #"..qname.."#"..px.." phân , kết thúc <enter>" 
end; 
end; 
end; 
Say(str,0); 
end; 

function OnHelp1() 
Talk(7, "","Thống lĩnh cấm vệ # áo vận dự chọn cuộc so tài bang hội tư cách cuộc so tài là vì tham gia toàn khu toàn dùng/uống sở cử hành đích đại hình tranh tài mà vào được dự chọn cuộc so tài , dự chọn cuộc so tài thông qua bang hội đích hình thức thống nhất tham gia . ","Thống lĩnh cấm vệ # muốn tham gia dự chọn cuộc so tài , đầu tiên tại ta bên này tiến hành ghi danh , tiền ghi danh vì 100 vạn . ghi danh hạn ngạch vì nhiều nhất 16 cá bang hội , ghi danh chặn chỉ đã đến giờ buổi trưa 12 điểm kết thúc . ","Thống lĩnh cấm vệ # mỗi bang hội cho phép có 16 người tham gia tranh tài , nhưng là vào giúp thời gian nhất định phải mãn 1 ngày trở lên . ","Thống lĩnh cấm vệ # ghi danh sau khi kết thúc , tức bắt đầu tranh tài vào tràng thời gian , vào tràng thời gian là 5 phút , đợi vào tràng chuẩn bị thời gian sau khi kết thúc , tranh tài liền chính thức bắt đầu . " ,"Thống lĩnh cấm vệ # tranh tài thời gian là 10 phút , áp dụng đào thải chế , tranh tài thời gian sau khi kết thúc nhìn song phương còn dư lại nhân số bao nhiêu phán định thắng bại . thắng phương tiến vào vòng kế tiếp tranh tài . ","Thống lĩnh cấm vệ # khác , nếu như tranh tài giai đoạn trung bất kỳ thời khắc một phương rơi tuyến hoặc là trở về thành tức xử vì tử vong #","Thống lĩnh cấm vệ # tranh tài cuối cùng thủ thắng bang hội bang chủ đem làm lĩnh đội khác nữa chọn lựa 29 tên những khác bất kỳ đội viên mang thập đại cao thủ cập kỳ hắn đan hạng tranh tài trước 4 tên đại biểu vốn dùng/uống tham gia toàn khu toàn dùng/uống đích áo vận hội . "); 
end; 

function OnHelp() 
Talk(6, "","Thống lĩnh cấm vệ # đứng hàng vị cuộc so tài là vì tất cả 81 cấp trở lên đồng môn phái đích võ lâm nhân sĩ cử hành đại hình một mình đấu so tài địa phương , đứng hàng vị cuộc so tài tổng cộng cử hành 10 đổi phiên , ở mỗi một vòng trung hệ thống đem ngẫu nhiên phân phối đối thủ . ","Thống lĩnh cấm vệ # muốn tiến hành đứng hàng vị cuộc so tài , đầu tiên tại ta bên này tiến hành ghi danh , tiền ghi danh vì 100 vạn . ghi danh chặn chỉ đã đến giờ buổi trưa 12 điểm kết thúc . ","Thống lĩnh cấm vệ # ghi danh sau khi kết thúc , tức bắt đầu tranh tài vào tràng thời gian , vào tràng thời gian là 5 phút , đợi vào tràng chuẩn bị thời gian sau khi kết thúc , tranh tài liền chính thức bắt đầu . " ,"Thống lĩnh cấm vệ # so tài thời gian là 10 phút , nếu như ở 10 phút bên trong song phương chưa phân thắng bại , là xử vì ngang tay . ","Thống lĩnh cấm vệ # khác , nếu như tranh tài giai đoạn trung bất kỳ thời khắc một phương rơi tuyến hoặc là trở về thành tức xử vì thất bại #","Thống lĩnh cấm vệ # tranh tài kế phân quy tắc # thắng phương đắc 3 phân , bị/cha/chịu phương đắc 0 phân , bình cục các phải 1 phân . đợi 10 đổi phiên tranh tài toàn bộ sau khi kết thúc đem cho ra tổng đứng hàng . "); 
end; 


function StartReady() 
OldSubWorld = SubWorld; 
idx = SubWorldID2Idx(MapTab); 
SubWorld = idx; 
ms_state = GetMissionV(MS_STATE); 

if (GetLevel() > 80) and (GetLastFactionNumber() ~= -1) and (ms_state == 0) then 
OpenMission(MISSIONID); 
n = GetLastFactionNumber(); 
		str1 = FACTIONTAB[n+1];
SetMissionV(FACTIONS,n); 
SetMissionS(FACTIONS,str1); 

str = " bây giờ "..str1.." đứng hàng vị cuộc so tài bắt đầu ghi danh , hoan nghênh tất cả 81 cấp trở lên "..str1.." cao thủ tới trước trước khi an cửa hoàng cung ghi danh dự thi , tiền ghi danh 100 vạn . "; 
AddGlobalNews(str); 
end; 

SubWorld = OldSubWorld; 
end; 

function OnRegister() 

OldSubWorld = SubWorld; 
SubWorld = SubWorldID2Idx(MapTab); 
factionx = GetMissionV(FACTIONS); 
r = GetMissionV(OL_KEY); 
SubWorld = OldSubWorld; 

if (GetLevel() < 81) or (GetLastFactionNumber() ~= factionx) then 
ErrorMsg(5) 
return 
end; 

if GetTask(TASKFLAG) == r then 
ErrorMsg(4) 
return 
end; 

n = TableSDD_Search("olympictab",""); 
if (n == 0) or (n > MAX_MEMBER_COUNT) then 
ErrorMsg(7) 
return 
end; 

if GetCash() < 1000000 then 
ErrorMsg(2) 
return 
end; 

Pay(1000000); 
SetTask(TASKFLAG,r); 
SetTask(SCORE,0); 
SetTask(OLYMPICFLAG,0); 
x = GetName(); 
TableSDD_SetValue("olympictab",n,x,0,0) 

SubWorld = OldSubWorld; 
Msg2Player("Ngươi đã báo danh tranh tài , xin/mời kiên nhẫn chờ vào tràng thông báo . "); 
Say("Thống lĩnh cấm vệ # ngươi đã báo danh tranh tài , xin/mời kiên nhẫn chờ vào tràng thông báo . ",0); 
end; 



function OnRegister1() -- script viet hoa By http://tranhba.com  bang hội ghi danh 
if (GetName() ~= GetTongMaster()) then 
ErrorMsg(9) 
return 
end 

OldSubWorld = SubWorld; 

-- script viet hoa By http://tranhba.com  if GetTask(TASKFLAG) == r then 
-- script viet hoa By http://tranhba.com  ErrorMsg(4) 
-- script viet hoa By http://tranhba.com  return 
-- script viet hoa By http://tranhba.com  end; 

tname,tt = GetTong(); 
if (TableSDD_Search("olympictab",tname) ~= 0) then 
ErrorMsg(4) 
return 
end; 

n = TableSDD_Search("olympictab",""); 
if (n == 0) or (n > 16) then 
ErrorMsg(7) 
return 
end; 

if GetCash() < 1000000 then 
ErrorMsg(2) 
return 
end; 

Pay(1000000); 
TableSDD_SetValue("olympictab",n,tname,0,0) 

SubWorld = OldSubWorld; 
Msg2Player("Ngươi bang hội đã báo danh tranh tài , xin/mời kiên nhẫn chờ vào tràng thông báo . "); 
Say("Thống lĩnh cấm vệ # ngươi bang hội đã báo danh tranh tài , xin/mời kiên nhẫn chờ vào tràng thông báo . ",0); 
end; 

function OnReady() 

OldSubWorld = SubWorld; 
SubWorld = SubWorldID2Idx(MapTab); 
r = GetMissionV(OL_KEY); 
SubWorld = OldSubWorld 

if GetTask(TASKFLAG) == r then 
OnJoin() 
else 
ErrorMsg(8) 
end; 
end; 

function OnEntry() -- script viet hoa By http://tranhba.com  bang hội vào tràng 

tname,tt = GetTong(); 
n = TableSDD_Search("olympictab",tname) 
if (n == 0) then 
str = " ngươi bang hội không có ghi danh dự thi hoặc là đã bị đào thải , bây giờ bang hội tư cách cuộc so tài dự thi danh sách như sau #<enter><enter>"; 
maxn = TableSDD_Search("olympictab","") - 1; 
for i = 1,maxn do 
qname,qx,qy = TableSDD_GetValue("olympictab",i); 
if (qy == 0) then 
str = str.." "..qname.."# đổi phiên vô ích <enter>" 
elseif (mod(qy,2) == 0) then 
str = str.." "..qname.." VS" 
else 
str = str.." "..qname.."<enter>" 
end; 
end; 
Say(str,0); 
return 
end 

ny,n1,n2 = TableSDD_GetValue("olympictab",n) 
if (n2 == 0) then 
str = " ngươi bang hội vốn đổi phiên tranh tài đổi phiên vô ích , bây giờ bang hội tư cách cuộc so tài dự thi danh sách như sau #<enter><enter>"; 

maxn = TableSDD_Search("olympictab","") - 1; 
for i = 1,maxn do 
qname,qx,qy = TableSDD_GetValue("olympictab",i); 
if (qy == 0) then 
str = str.." "..qname.."# đổi phiên vô ích <enter>" 
elseif (mod(qy,2) == 0) then 
str = str.." "..qname.." VS" 
else 
str = str.." "..qname.."<enter>" 
end; 
end; 
Say(str,0); 
return 
end; 

if (GetJoinTongTime() < JOINTONGTIME) then 
ErrorMsg(12) 
return 
end; 

SetTask(300, 334); 
SetTask(301, 1480); 
SetTask(302, 3048); 
SetTask(AREAID,n2); 
	n3 = floor(n2/2) + 212;
NewWorld(n3,1633,3292); 
end; 


function ErrorMsg(ErrorId) 
-- script viet hoa By http://tranhba.com  Msg2Player("ErrorId="..ErrorID) 
if (ErrorId == 1) then 
Say("Thống lĩnh cấm vệ # bây giờ tranh tài đang tiến hành trung , không thể vào tràng . ",0) 
elseif (ErrorId == 2) then 
Say("Thống lĩnh cấm vệ # trên người ngươi mang ngân lượng không đủ . ",0) 
elseif (ErrorId == 3) then 
Say("Thống lĩnh cấm vệ # ghi danh xảy ra vấn đề , xin/mời cùng quan phương liên lạc #",0); 
elseif (ErrorId == 4) then 
Say("Thống lĩnh cấm vệ # ngươi đã báo danh tranh tài , xin/mời kiên nhẫn chờ vào tràng thông báo . ", 0); 
elseif (ErrorId == 5) then 
Say("Thống lĩnh cấm vệ # môn phái của ngươi không phù hợp yêu cầu hoặc là cấp bậc không đủ 81 cấp . ",0); 
elseif (ErrorId == 6) then 
Say("Thống lĩnh cấm vệ # bây giờ vòng kế tiếp tranh tài lập tức sẽ phải bắt đầu , xin chờ chốc lát . ",0); 
elseif (ErrorId == 7) then 
Say("Thống lĩnh cấm vệ # thật xin lỗi , ghi danh danh ngạch đã đầy . ",0); 
elseif (ErrorId == 8) then 
Say("Thống lĩnh cấm vệ # ngươi không có ghi danh tranh tài , vì vậy không thể vào nơi so tài . ",0); 
elseif (ErrorId == 9) then 
Say("Thống lĩnh cấm vệ # bang hội tranh tài phải là bang chủ mới có thể ghi danh . ",0); 
elseif (ErrorId == 10) then 
Say("Thống lĩnh cấm vệ # ngươi bang hội không có ghi danh tham gia tranh tài . ",0) 
elseif (ErrorId == 11) then 
Say("Thống lĩnh cấm vệ # ngươi bang hội vốn đổi phiên tranh tài đổi phiên vô ích . ",0) 
elseif (ErrorId == 12) then 
Say("Thống lĩnh cấm vệ # ngươi gia nhập bang hội đích thời gian không đủ 1 ngày , không thể tham gia tranh tài . ",0) 
elseif (ErrorId == 13) then 
Say("Thống lĩnh cấm vệ # ngươi vốn đổi phiên tranh tài đổi phiên vô ích hoặc đã bị tranh tài đào thải . ",0) 
else 

end; 
return 
end; 


function OnJoin() 
idx = SubWorldID2Idx(MapTab); 

OldSubWorld = SubWorld; 
SubWorld = idx; 

-- script viet hoa By http://tranhba.com  DisplayMsg(); 

nx = GetName(); 
n = TableSDD_Search("olympictab",nx); 
if n ~= 0 then 
ny,n1,n2 = TableSDD_GetValue("olympictab",n) 
if (n2 == 0) then 
ErrorMsg(13) 
else 
if (n1 > 65536) then 
SetTask(OLYMPICFLAG,1); 
Msg2Player("Chúc mừng ngươi , ngươi đã lấy được tham gia toàn khu toàn dùng/uống áo vận hội so tài tư cách . ",0) 
end 
JoinCamp(n2) 
end 
else 
ErrorMsg(3) 
end; 
SubWorld=OldSubWorld; 
end; 


function OnCancel() 
end; 
