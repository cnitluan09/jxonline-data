
function OnTongJoin() 
OpenMission(13); 
OnTongJoin1(); 
end; 

function OnTongJoin1() 
tname = GetTong() 
if (tname ~= "") then 
if (GetMissionS(1) == "") then 
SetMissionS(1,tname) 
elseif (GetMissionS(1) ~= tname) and (GetMissionS(2) == "") then 
SetMissionS(2,tname) 
end; 
end; 

if (tname == GetMissionS(1)) and (GetTask(626) > 0) then 
if (GetJoinTongTime() >= 1440) then 
JoinTongCamp(3); 
else 
Say("Ngài gia nhập bang hội thời gian quá ngắn , không thể tham gia chiến đấu #", 0); 
end; 
elseif (tname == GetMissionS(2)) and (GetTask(626) > 0) then 
if (GetJoinTongTime() >= 1440) then 
JoinTongCamp(2); 
else 
Say("Ngài gia nhập bang hội thời gian quá ngắn , không thể tham gia chiến đấu #", 0); 
end; 
else 
Say("Ngươi không phải là tranh tài song phương thành viên , không thể vào tràng . ",0) 
end; 

end; 

function OnTongFighting() 
Say("Trước mắt song phương tranh tài đang tiến hành trong , không thể vào tràng . ",0) 
end; 

function JoinTongCamp(Camp) 

SetFightState(0); 
LeaveTeam(); 
if (GetMSPlayerCount(13, Camp) >= 16) then 
Say("Trước mắt nên phương nhân số của đã đầy , không cách nào lại thêm vào #",0) 
return 
end; 

AddMSPlayer(13, Camp); 
SetTaskTemp(242, 1); 
SetCurCamp(Camp); 

-- script viet hoa By http://tranhba.com  thiết trí cùng bang hội có liên quan thay đổi lượng , không cho phép ở chiến trường trung sửa đổi một bang hội trận doanh đích thao tác 
SetTaskTemp(200, 1); 

-- script viet hoa By http://tranhba.com  nhà chơi thối lui ra lúc , bảo tồn RV cũng , tại hạ lần chờ vào lúc dùng RV( thành phố sống lại điểm , không phải là thối lui ra điểm ) 
SetLogoutRV(1); 

-- script viet hoa By http://tranhba.com  vô tử vong trừng phạt 
SetPunish(0); 

-- script viet hoa By http://tranhba.com  tắt họp thành đội chức năng 
SetCreateTeam(0); 

-- script viet hoa By http://tranhba.com  mở ra PK chốt mở 
SetPKFlag(1) 
ForbidChangePK(1); 

-- script viet hoa By http://tranhba.com  thiết trí sống lại điểm , một loại là lựa chọn tiến vào nên khu đích thành phố 
SetRevPos(176, 67); 

-- script viet hoa By http://tranhba.com  thiết trí trước mặt nhà chơi đích tử vong chân vốn 
	SetDeathScript("\\script\\missions\\olympic\\tong\\death.lua");

x = GetTask(300); 
y = GetTask(301); 
z = GetTask(302); 
SetTempRevPos(x, y * 32, z * 32); 
if (Camp == 3) then 
str = GetName().."<#> gia nhập "..GetMissionS(1).."<#> nhất phương , trước mắt tổng nhân số vì "..GetMSPlayerCount(13,3); 
SetPos(CampPos1[1], CampPos1[2]) 
elseif (Camp == 2) then 
str = GetName().."<#> gia nhập "..GetMissionS(2).."<#> nhất phương , trước mắt tổng nhân số vì "..GetMSPlayerCount(13,2); 
SetPos(CampPos2[1], CampPos2[2]) 
else 
return 
end; 

Msg2MSAll(13, str); 
end; 
