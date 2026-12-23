IncludeLib("SETTING"); 

-- script viet hoa By http://tranhba.com  thối lui ra trò chơi sau đích sống lại điểm ID, cũng chính là ghi danh đích chỗ đó đi 
CS_RevId = 176; 
CS_RevData = 67; 

FACTIONTAB = {"Thiếu Lâm ","Thiên vương ","Đường môn ","Năm độc ","Nga Mi ","Thúy khói ","Cái Bang ","Ngày nhẫn ","Võ Đương ","Côn Lôn "} 

MapTab = 335; 

FRAME2TIME = 18; 
-- script viet hoa By http://tranhba.com  trò chơi lớn nhất nhân số 
MAX_MEMBER_COUNT = 200; 
FIGHTS = 3; -- script viet hoa By http://tranhba.com  tranh tài bàn về đếm 
JOINTONGTIME = 1; -- script viet hoa By http://tranhba.com  vào giúp thời gian hạn chế 


MS_STATE = 1; 
MS_LUN = 2; -- script viet hoa By http://tranhba.com  thứ bao nhiêu đổi phiên đích tranh tài 
TOTALNUMBER = 3 -- script viet hoa By http://tranhba.com  dự thi nhân viên tổng số 
FACTIONS = 4; -- script viet hoa By http://tranhba.com  môn phái ID 
FIGHT_MODE = 5; -- script viet hoa By http://tranhba.com  0 tích phân mô thức , 1 đào thải mô thức 
TOTALNUMBER1 = 6; 

OL_KEY = 7; -- script viet hoa By http://tranhba.com  0-100000000 đích ngẫu nhiên đếm 
MS_NEWSVALUE = 9; -- script viet hoa By http://tranhba.com  nhiệm vụ trung cất giữ tin tức thay đổi lượng đích địa phương 

TIME_NO1 = 23; -- script viet hoa By http://tranhba.com  định lúc xúc phát khí 
TIME_NO2 = 24; -- script viet hoa By http://tranhba.com  bang hội định lúc xúc phát khí 

TIMER_1 = 60 * FRAME2TIME; -- script viet hoa By http://tranhba.com  1 phút đề kỳ một lần ghi danh 
TIMER_2 = 20 * FRAME2TIME; -- script viet hoa By http://tranhba.com  20 giây đề kỳ một lần tranh tài thời gian 
TIMER_3 = 20 * FRAME2TIME; -- script viet hoa By http://tranhba.com  20 giây đề kỳ một lần vào tràng 
TIMER_4 = 60 * FRAME2TIME; -- script viet hoa By http://tranhba.com  1 phút chờ đợi thời gian 
TIMER_5 = 60 * FRAME2TIME; -- script viet hoa By http://tranhba.com  1 phút đề kỳ một lần bang hội ghi danh thời gian 


END_TIME = 1 ; -- script viet hoa By http://tranhba.com  ghi danh thời gian là 1 phút 
GO_TIME = 6 ; -- script viet hoa By http://tranhba.com  vào tràng thời gian 2 phút 
FIGHT_TIME = 6; -- script viet hoa By http://tranhba.com  tranh tài thời gian 2 phút 
END_TONG_TIME = 1; -- script viet hoa By http://tranhba.com  bang hội ghi danh thời gian 1 phút 

JOINSTATE = 242; 
MISSIONID = 12; 

TASKFLAG = 623; -- script viet hoa By http://tranhba.com  nhiệm vụ thay đổi lượng , bày tỏ đã ghi danh 
SCORE = 624; -- script viet hoa By http://tranhba.com  cất giữ thành tích 
TONGSCORE = 625; -- script viet hoa By http://tranhba.com  cất giữ bang hội kết quả của cuộc so tài 
AREAID = 626; -- script viet hoa By http://tranhba.com  vào cuộc so tài tràng đích dấu hiệu 
OLYMPICFLAG = 630; -- script viet hoa By http://tranhba.com  tư cách dự thi 


function GetLeavePos() 
return GetTask(300), GetTask(301), GetTask(302); 
end; 


-- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com - 
-- script viet hoa By http://tranhba.com  nhà chơi yêu cầu rời đi trò chơi 
function LeaveGame(leavetype) 
-- script viet hoa By http://tranhba.com leavetype = 0 bày tỏ , đem vị trí thiết trên đất đồ đích bên ngoài sân khu vực # không phải là chiến đấu khu vực # 
-- script viet hoa By http://tranhba.com leavetype = 1 bày tỏ , đem vị trí thiết ở một chỗ khác đồ , tức hoàn toàn rời đi chiến trường 
camp = GetCamp();-- script viet hoa By http://tranhba.com  khôi phục nguyên thủy trận doanh 
SetRevPos(CS_RevId, CS_RevData); 

SetFightState(0); 
SetPunish(1); -- script viet hoa By http://tranhba.com  thiết trí PK trừng phạt 
SetPKFlag(0); -- script viet hoa By http://tranhba.com  tắt PK chốt mở 
-- script viet hoa By http://tranhba.com  SetTaskTemp(JOINSTATE, 0); 
ForbidChangePK(0); 
ForbitTrade(0); 
SetCurCamp(camp); 
SetLogoutRV(0);-- script viet hoa By http://tranhba.com  thiết trí sống lại điểm 
SetCreateTeam(1); 
SetDeathScript("");-- script viet hoa By http://tranhba.com  thiết trí tử vong chân vốn vì vô ích 
NewWorld(GetLeavePos()); 
end; 

function CalcScore() 
OldPlayer = PlayerIndex; 
	maxn = floor((GetMissionV(TOTALNUMBER) + 1) / 2);
for i = 1,maxn do 
j = i*2 
idx , pidx = GetNextPlayer(MISSIONID, 0, j-1); 
idy , pidy = GetNextPlayer(MISSIONID, 0, j); 

if (pidx > 0) and (pidy > 0) then 
if (GetMissionV(FIGHT_MODE) == 0) then 
PlayerIndex = pidx; 
AddScore(1); 
PlayerIndex = pidy; 
AddScore(1); 
else 
PlayerIndex = pidx; 
lv1 = GetLevel(); 
PlayerIndex = pidy; 
lv2 = GetLevel(); 
if (lv2 > lv1) then 
AddScore(3); 
else 
PlayerIndex = pidx; 
AddScore(3); 
end 
end 
elseif (pidx > 0) then 
PlayerIndex = pidx; 
AddScore(3); 
elseif (pidy > 0) then 
PlayerIndex = pidy; 
AddScore(3); 
end; 
end; 
SortScore(); 
end; 

-- script viet hoa By http://tranhba.com  theo như thành tích sắp xếp thứ tự 

function SortScore() 
-- script viet hoa By http://tranhba.com  maxn = GetMissionV(TOTALNUMBER) - 1; 
maxn = TableSDD_Search("olympictab","") - 1; 
for i = 1,maxn do 
pname,px,py = TableSDD_GetValue("olympictab",i); 
		for j = i+1,maxn+1 do
qname,qx,qy = TableSDD_GetValue("olympictab",j); 
if (px < qx) then 
TableSDD_SetValue("olympictab",i,qname,qx,qy); 
TableSDD_SetValue("olympictab",j,pname,px,py); 
px = qx; 
end; 
end; 
end; 
PlayerIndex = OldPlayer; 
end; 

function AddScore(pscore) 
if (GetMissionV(FIGHT_MODE) ~= 0) then 
pscore = FIGHTS * pscore 
end; 
k = GetTask(SCORE); 
	SetTask(SCORE,k+pscore);
pname = GetName(); 
Msg2Player("Ngươi ở đây vốn đổi phiên tranh tài trung phải phân "..pscore.." phân , bây giờ mệt mỏi kế tổng phân "..GetTask(SCORE).." phân . ") 
pn = TableSDD_Search("olympictab",pname); 
pname,px,py = TableSDD_GetValue("olympictab",pn); 
	px = pscore * 256 + px
TableSDD_SetValue("olympictab",pn,pname,px,py); 
LeaveGame(1); 
end; 

-- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com - 

function JoinCamp(Camp) 

LeaveTeam() 

AddMSPlayer(MISSIONID, Camp); 
-- script viet hoa By http://tranhba.com  SetTaskTemp(JOINSTATE, 1); 

Camp1 = Camp - 1; 
	Camp1 = mod(Camp1,2) + 2;
SetCurCamp(Camp1); 

-- script viet hoa By http://tranhba.com  thiết trí cùng bang hội có liên quan thay đổi lượng , không cho phép ở sân đấu chiến sửa đổi một bang hội trận doanh đích thao tác 
SetTaskTemp(200,1); 

-- script viet hoa By http://tranhba.com  thiết trí trạng thái chiến đấu 
SetFightState(0); 

-- script viet hoa By http://tranhba.com  nhà chơi thối lui ra lúc , bảo tồn RV cũng , tại hạ lần chờ vào lúc dùng RV( thành phố sống lại điểm , không phải là thối lui ra điểm ) 
SetLogoutRV(1); 

-- script viet hoa By http://tranhba.com  vô tử vong trừng phạt 
SetPunish(0); 

-- script viet hoa By http://tranhba.com  tắt họp thành đội chức năng 
SetCreateTeam(0); 

-- script viet hoa By http://tranhba.com  mở ra PK chốt mở không cho phép giao dịch 
SetPKFlag(1) 
ForbidChangePK(1); 

-- script viet hoa By http://tranhba.com  thiết trí sống lại điểm , một loại là lựa chọn tiến vào nên khu đích thành phố 
SetRevPos(CS_RevId, CS_RevData); 

-- script viet hoa By http://tranhba.com  thiết trí trước mặt nhà chơi đích tử vong chân vốn 
	SetDeathScript("\\script\\missions\\olympic\\death.lua");

-- script viet hoa By http://tranhba.com  thiết trí lần sau tử vong sống lại điểm 

x = GetTask(300); 
y = GetTask(301); 
z = GetTask(302); 
SetTempRevPos(x, y * 32, z * 32); 

-- script viet hoa By http://tranhba.com  vào tràng 
Camp1 = floor((Camp - 1) / 2); 
	nx = floor(Camp1 / 10) + 1;
	ny = mod(Camp1,10) + 1;
GotoMap(nx,ny); 

str = GetName().."<#> đã tiến vào tranh tài cuộc so tài tràng . "; 
Msg2MSAll(MISSIONID, str); 
end; 


-- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com - 

function GotoMap(nx,ny) 
	nnx = (nx + ny) * 43 + 1187;
	nny = (ny - nx) * 44 + 3465;
NewWorld(MapTab,nnx,nny); 
end; 

function RandomCamp() 
Ptab = {}; 
maxn = GetMissionV(TOTALNUMBER); 
if (GetMissionV(FIGHT_MODE) == 1) then 
if (maxn > 16) then 
maxn = 16 
k1 = 0 
elseif (maxn > 8) then 
k1 = 16 - maxn 
elseif (maxn > 4) then 
k1 = 8 - maxn 
elseif (maxn > 2) then 
k1 = 4 - maxn 
else 
k1 = 0 
end; 

for i = 1,k1 do 
qname,qx,qy = TableSDD_GetValue("olympictab",i); 
			qx = qx + FIGHTS * 256 * 3;
TableSDD_SetValue("olympictab",i,qname,qx,0); 
end; 
n = maxn - k1; 

elseif (GetMissionV(FIGHT_MODE) > 1) then 
k1 = 0; 
if (GetMissionV(TOTALNUMBER) == GetMissionV(TOTALNUMBER1)) then 
maxn = maxn / 2; 
end; 
n = maxn; 
else 
n = maxn; 
k1 = 0; 
end; 

SetMissionV(TOTALNUMBER1,maxn); 
if (n == maxn) then 
SetMissionV(TOTALNUMBER,n); 
else 
SetMissionV(TOTALNUMBER,maxn - n / 2); 
end; 

for i = 1,n do 
Ptab[i] = i 
end; 

for i = 1,n do 
		x = random(n-i+1);
m = Ptab[x]; 
		Ptab[x] = Ptab[n-i+1];
		qname,qx,qy = TableSDD_GetValue("olympictab",k1+i);
		TableSDD_SetValue("olympictab",k1+i,qname,qx,m);
end; 
end; 

function DisplayMsg() 
for i = 1,16 do 
qname,qx,qy = TableSDD_GetValue("olympictab",i); 
Msg2Player(qname..","..qx..","..qy); 
end; 
end; 

function SortTong() 
qname,qx,qy = TableSDD_GetValue("olympictab",2); 
if (qname == "") then 
qname,qx,qy = TableSDD_GetValue("olympictab",1); 
str = " áo vận dự chọn cuộc so tài bang hội tư cách cuộc so tài tranh tài đến đây đã toàn bộ kết thúc , bang hội "..qname.." cuối cùng đạt được xây dựng đại biểu đội tư cách , xin/mời "..qname.." bang chủ mau sớm đến trước khi an cửa hoàng cung lấy được tư cách chứng . "; 
AddGlobalNews(str); 
SetMissionV(MS_STATE,9); 
StopMissionTimer(MISSIONID, TIME_NO2); 
-- script viet hoa By http://tranhba.com  CloseMission(MISSIONID); 
else 
maxn = TableSDD_Search("olympictab","") - 1; 
if (maxn > 8) then 
k1 = 16 - maxn 
elseif (maxn > 4) then 
k1 = 8 - maxn 
elseif (maxn > 2) then 
k1 = 4 - maxn 
else 
k1 = 0 
end 
if (k1 > 0) then 
for i = 1,k1 do 
qname,qx,qy = TableSDD_GetValue("olympictab",i); 
TableSDD_SetValue("olympictab",i,qname,1,0); 
end 
end 
-- script viet hoa By http://tranhba.com  k2 = maxn - 1; 
j = 2; 
		for i = k1+1,maxn do
qname,qx,qy = TableSDD_GetValue("olympictab",i); 
TableSDD_SetValue("olympictab",i,qname,0,j); 
			j = j + 1;
end; 
end; 
end; 
