----------------------------------------------------------------
--FileName:	transer.lua
--Creater:	firefox
--Date:		2005-
--Comment:	周末活动：卫国战争之烽火连城
--			功能：战场内车夫，负责将玩家传送到报名点
-----------------------------------------------------------------
Include("\\script\\missions\\newcitydefence\\head.lua")
--TASKID_FIRE_ADDR
function main()
	Say("Xa phu: Chiến tranh đang kịch liệt! Sớm biết ta đã báo danh đi tiền phương rồi! Đúng rồi! Ngươi có chuyện gì vậy?", 2, "Ta có chuyện quan trọng báo với Tướng quân! Xin mời ông ta về hậu doanh!/sure2leave", "Không có chi! Ta chỉ đến đây chơi./OnCancel" )
end

function sure2leave()
	--bt_getsignpos(camp)
	local mapid = SubWorldIdx2ID( SubWorld )
	if ( mapid == tbDEFENCE_MAPID[1] ) then
		camp = 1;
	else
		camp = 2;
	end
	SetLogoutRV(0);
	SetRevPos(tbDEFENCE_SIGNMAP[camp], random(3))
	NewWorld(bt_getsignpos(camp))
end

function OnCancel()
end