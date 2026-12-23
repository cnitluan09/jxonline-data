-- script viet hoa By http://tranhba.com  thối lui ra trò chơi sau đích sống lại điểm ID, cũng chính là ghi danh đích chỗ đó đi 
CS_RevId = 176 
CS_RevData = 67; 

-- script viet hoa By http://tranhba.com  gia nhập song phương trận doanh lúc đích vị trí 
CampPos1 = {1536 , 3223 }; -- script viet hoa By http://tranhba.com  màu vàng 
CampPos2 = {1563 , 3195 }; -- script viet hoa By http://tranhba.com  màu tím 

FRAME2TIME = 18; 
-- script viet hoa By http://tranhba.com  trò chơi lớn nhất nhân số 
MAX_MEMBER_COUNT = 16; 
MS_STATE = 1; 
V_ID = 2; -- script viet hoa By http://tranhba.com  thắng lợi trận doanh 
MS_TONG1ID = 1;-- script viet hoa By http://tranhba.com  hai bang hội đích bang hội ID 
MS_TONG2ID = 2; 

MS_TOTALPK = 250;-- script viet hoa By http://tranhba.com  ghi chép nhà chơi đánh chết kỳ tha nhà chơi đích tổng số lần 

MS_ARENAID = 15; 

TIME_NO3 = 25; -- script viet hoa By http://tranhba.com  bang hội định lúc xúc phát khí 

TIMER_1 = 20 * FRAME2TIME; -- script viet hoa By http://tranhba.com 20 giây công bố một cái chiến huống 
GO_TIME = 6 ; -- script viet hoa By http://tranhba.com  vào tràng thời gian là 2 phút 
END_TIME = 9 ; -- script viet hoa By http://tranhba.com  tranh tài thời gian 3 phút 

MS_NEWSVALUE = 9; -- script viet hoa By http://tranhba.com  nhiệm vụ trung cất giữ tin tức thay đổi lượng đích địa phương 
JOINSTATE = 242; 
MISSIONID = 13; 

TONGSCORE = 625; -- script viet hoa By http://tranhba.com  nhiệm vụ thay đổi lượng 

function GetLeavePos() 
return GetTask(300), GetTask(301), GetTask(302); 
end; 

-- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com - 
-- script viet hoa By http://tranhba.com  nhà chơi yêu cầu rời đi trò chơi 
function LeaveGame() 
camp = GetCamp();-- script viet hoa By http://tranhba.com  khôi phục nguyên thủy trận doanh 
SetRevPos(CS_RevId, CS_RevData) 
SetPunish(1)-- script viet hoa By http://tranhba.com  thiết trí PK trừng phạt 
SetPKFlag(0)-- script viet hoa By http://tranhba.com  tắt PK chốt mở 
SetTaskTemp(JOINSTATE, 0); 
ForbidChangePK(0); 
ForbitTrade(0); 
SetFightState(0); 

SetCurCamp(camp); 
SetLogoutRV(0);-- script viet hoa By http://tranhba.com  thiết trí sống lại điểm 
SetCreateTeam(1); 
SetDeathScript("");-- script viet hoa By http://tranhba.com  thiết trí tử vong chân vốn vì vô ích 
NewWorld(GetLeavePos()) 
end; 

function GameOver() 
PTab = {}; 
for i = 1, 500 do 
idx , pidx = GetNextPlayer(MISSIONID, idx, 0); 
if (idx == 0 ) then 
break 
end 
PTab[i] = pidx; 
end 

PCount = getn(PTab); 
OldPlayer = PlayerIndex; 
for i = 1, PCount do 
PlayerIndex = PTab[i] 
if (GetCurCamp() == GetMissionV(V_ID)) then 
SetTask(TONGSCORE,1) 
end; 
LeaveGame() 
end; 
PlayerIndex = OldPlayer; 
end; 
-- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com - 
