-- script viet hoa By http://tranhba.com  văn kiện tên ##matchmaker.lua 
-- script viet hoa By http://tranhba.com  người khai sáng ##zhongchaolong 
-- script viet hoa By http://tranhba.com  khai sáng thời gian #2008-01-22 15:11:22 
-- script viet hoa By http://tranhba.com 每日限制n低字位9位记录计数，高位记录日期， 计数可以直接n=n+1
Include("\\script\\event\\valentine2008\\head.lua")
Include("\\script\\event\\valentine2008\\lib\\addaward.lua")
Include("\\script\\lib\\pay.lua")
function IsPickable( nItemIndex, nPlayerIndex ) 
-- script viet hoa By http://tranhba.com  thời gian 
if not valentine2008_isGetItemPeriod() then 
Msg2Player(format("Hoạt động <color=yellow>%s<color> đã kết thúc , không thể được cái gì đồ . ",valentine2008_szActName)) 
return 0; 
end 
if check_valentine2008_team() ~= 1 then 
Msg2Player("Chỉ có thể là một nam một nữ họp thành đội mới có thể cùng hắn đối thoại . ") 
return 0; 
end 
local nTeamSize = GetTeamSize() 
local i 
for i=1, nTeamSize do 
if valentine2008_PlayerDo(GetTeamMember(i), valentine2008_PlayerLimit) == 0 then 
Msg2Team("Đội ngũ có người điều kiện không phù hợp không thể lấy được ánh trăng bảo hộp . ") 
return 0; 
end 
end 
return 1; 
end 

function PickUp( nItemIndex, nPlayerIndex ) 
if( IsMyItem( nItemIndex ) ) then 
local i 
local nCollectExpLimit = GetTask(TSK_valentine2008_CollectExpLimit) 
-- script viet hoa By http://tranhba.com  thập lấy người lấy được 
local tbExp = 
{ 
{nExp = 10000, nRate = 30}, 
{nExp = 40000, nRate = 40}, 
{nExp = 70000, nRate = 30}, 
} 
if nCollectExpLimit < TSKV_valentine2008_CollectExpLimit then 
local nCurSelect = valentine2008_lib_AddAwardByRate(tbExp, valentine2008_szActName) 
			nCollectExpLimit = nCollectExpLimit + tbExp[nCurSelect].nExp
SetTask(TSK_valentine2008_CollectExpLimit, nCollectExpLimit) 
else 
Msg2Player(format("Ngươi đạt được ánh trăng bảo hộp lấy được kinh nghiệm đạt %d , đến lần này hoạt động thượng hạn . ", nCollectExpLimit)) 
end 
-- script viet hoa By http://tranhba.com  tập thể lấy được 
local nTeamSize = GetTeamSize() 
for i=1, nTeamSize do 
valentine2008_PlayerDo(GetTeamMember(i), valentine2008_GetYueGuangBaoHe); 
end 
return 0; -- script viet hoa By http://tranhba.com  thủ tiêu vật phẩm 
end 
end 

-- script viet hoa By http://tranhba.com  người kia thi hành một hàm số 
function valentine2008_PlayerDo(nPlayerIdx,fun,...) 
local nOldPlayer = PlayerIndex; 
PlayerIndex = nPlayerIdx 
local re = call(fun, arg); 
PlayerIndex = nOldPlayer; 
return re 
end 

-- script viet hoa By http://tranhba.com  kiểm tra có hay không 2 người nam nữ đội ngũ 

function check_valentine2008_team() 
if (GetTeamSize() == 2) then -- script viet hoa By http://tranhba.com  họp thành đội # nhân số vì 2# 
Player1_ID = GetTeamMember(1) 
Player2_ID = GetTeamMember(2) 
		if ( (valentine2008_PlayerDo(Player1_ID,GetSex) + valentine2008_PlayerDo(Player2_ID,GetSex) ) ~= 1) then -- script viet hoa By http://tranhba.com 男女情况11 10 00 相加为1说明是异性队伍
return 0 
end 
return 1 
end 
return 0 
end 
-- script viet hoa By http://tranhba.com  nhân vật có liên quan hạn chế điều kiện 
function valentine2008_PlayerLimit() 
local nDate = tonumber(GetLocalDate("%y%m%d")); 
local nMaxCount = GetTask(TSK_valentine2008_CollectMaxLimit) 
local nCollectLimit = GetTask(TSK_valentine2008_CollectLimit) 
-- script viet hoa By http://tranhba.com  cấp bậc 
if (IsCharged() == 0 or GetLevel() < 100) then 

Msg2Team(format("%s không phải là 100 cấp trở lên sung trị giá nhà chơi . ", GetName())) 
return 0; 
end 

-- script viet hoa By http://tranhba.com  lớn nhất thập lấy cá đếm 
if(nMaxCount >= TSKV_valentine2008_CollectMaxLimit) then 
Msg2Team(format("%s đạt được ánh trăng bảo hộp đạt %d cá , đã tới lần này hoạt động thượng hạn liễu . ", GetName(), nMaxCount)); 
return 0; 
end 
-- script viet hoa By http://tranhba.com  mỗi ngày thập lấy cá đếm 

if( nDate ~= floor(nCollectLimit/512) ) then 
nCollectLimit = nDate * 512 
SetTask(TSK_valentine2008_CollectLimit, nCollectLimit) 
end 
if(mod(nCollectLimit, 512) >= TSKV_valentine2008_CollectDayLimit) then 
Msg2Team(format("%s hôm nay đạt được ánh trăng bảo hộp đạt %d cá , đã tới thượng hạn liễu , xin/mời ngày mai tiếp tục đi . ", GetName(), TSKV_valentine2008_CollectDayLimit)); 
return 0; 
end 
return 1 
end 
-- script viet hoa By http://tranhba.com  lấy được ánh trăng bảo hộp , nhiệm vụ thay đổi lượng thiết trí 
function valentine2008_GetYueGuangBaoHe() 
local nMaxCount = GetTask(TSK_valentine2008_CollectMaxLimit) 
local nCollectLimit = GetTask(TSK_valentine2008_CollectLimit) 
local nStackCount = 10 
local tbItemList = 
{ 
{szName=" con bướm trâm ", tbProp={6, 1, 1667, 1, 0, 0}}, 
{szName=" uyên ương mạt ", tbProp={6, 1, 1666, 1, 0, 0}}, 
} 

	SetTask(TSK_valentine2008_CollectLimit, nCollectLimit+1);-- script viet hoa By http://tranhba.com 今天最大个数+1
	nMaxCount = nMaxCount + 1
	SetTask(TSK_valentine2008_CollectMaxLimit, nMaxCount);-- script viet hoa By http://tranhba.com 最大个数+1
Msg2Player(format("Tổng cộng lấy được %d tháng quang bảo hộp . ", nMaxCount)) 
if mod(nMaxCount, nStackCount) == 0 then 
AddSkillState(703, 1, 1, 18*60*10) 
if GetSex() == 0 then -- script viet hoa By http://tranhba.com  nam 
valentine2008_lib_AddAward(tbItemList[2], valentine2008_szActName) 
else 
valentine2008_lib_AddAward(tbItemList[1], valentine2008_szActName) 
end 
end 
end 
