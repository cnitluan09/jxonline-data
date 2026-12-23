Include([[\script\missions\springfestival\head.lua]]);
Include([[\script\missions\libfestival\signin.lua]]);

SZFILE = [[\settings\maps\]]..CO_MAPPOINTFLORDER..[[\player.txt]];

function signin_add()
	--进行计数
	if (GetTask(TK_CO_PLAYTIMES) >= CO_MAXPLAYTIMES) then
		Say(CO_SIGNNPCNAME.."Hôm nay ngươi đã tham gia <color=yellow>"..CO_MAXPLAYTIMES.." lần<color> rồi, có lẽ ngươi cũng mệt rồi, nên đi nghỉ đi!", 0);
		return 0;
	end;

	if (GetTask(TK_CO_TOTAL) >= 50) then
		Say(CO_SIGNNPCNAME.."Ngươi đã tham gia hoạt động Tết <color=yellow>50 lần<color> rồi, xem ra cũng đã mệt, cần phải nghỉ ngơi!", 0);
		return 0;
	end;
	
	if (GetLevel() < CO_LEVELLIMIT) then
		Say(CO_SIGNNPCNAME.."Đẳng cấp của ngươi quá thấp, ta không muốn ngươi mạo hiểm, khi nào đạt đến cấp <color=yellow>"..CO_LEVELLIMIT.."<color> hãy đến tìm ta.", 0);
		return 0;
	end;
	
	if (IsCharged() == 0) then
		Say(CO_SIGNNPCNAME.."Chỉ có người chơi nạp thẻ mới có thể tham gia các hoạt động Tết.", 0);
		return 0;
	end;
		
	if (gb_GetTask(FESTIVAL_SHREWMOUSE, 1) ~= 1) then
		local nNowTime = tonumber(GetLocalDate("%H"));
		local bOn = 0;
		if ((nNowTime >= 12 and nNowTime < 14) or 
          (nNowTime >= 19 and nNowTime < 23) or 
          (nNowTime >= 1 and nNowTime < 3)) then
			    bOn = 1;
		end;
		if (bOn == 0) then
			Talk(1, "", CO_SIGNNPCNAME.."Hoạt động Ông ba mươi sẽ diễn ra mỗi ngày, trong khoảng thời gian <color=yellow>12: 00 đến 14: 00 trưa, 19: 00 đến 23: 00 tối và 1: 00 đến 3: 00 sáng<color>. Mọi người hãy mau chóng tham gia.");
			return 0;
		else
			Talk(1, "", CO_SIGNNPCNAME.."Ngươi cũng muốn tham gia hoạt động 'Đuổi ông ba mươi' sao? Chỉ tiếc hiện tại người dẫn đường đã đi mất. Hắn sẽ quay về vào thời điểm phút thứ 0, phút thứ 15, phút thứ 30 và phút thứ 45 mỗi giờ.");
			return 0;
		end;
	end;
	return 1;
end;

--	玩家离开的附加设置
function playerleave_add()
	SetCurCamp(GetCamp());
	tab_Itemlist = {981, 984, 1035, 1036, 1037, 1038, 1039, 1040, 1041, 1042, 1043, 1044, 1045, 1046, 1047, 1048, 978, 979, 980, 981, 982, 983, 984, 985, 986, 987, 988, 989, 990, 991, 992, 993, 994};
	
	for i = 1, getn(tab_Itemlist) do
        ConsumeItem( -1, 1000, 6, 1, tab_Itemlist[i], 1 );
    end;
end;

-- 	玩家进入准备场的附加设置
function playergetinprepare_add()
end;

--	玩家进入游戏场的附加设置
function playergetingame_add()
	SetTask(TK_CO_PLAYTIMES, GetTask(TK_CO_PLAYTIMES) + 1);
	SetTask(TK_CO_TOTAL, GetTask(TK_CO_TOTAL) + 1);
	SetCurCamp(1);	--设置临时阵营
end;