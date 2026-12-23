Include([[\script\missions\springfestival\festival_head.lua]]);

function main()
	if (0 == itemuseplacecheck(1)) then
		return 1;
	end;
	local i;
	local nGroupId = GetTask(TK_FE_GROUPID);
	nGroupId = festival_getgroupid(nGroupId);
	local OldPlayer = PlayerIndex;
	local tabPlayer = {};
	
	local szName;
	local idx = 0;
	local pidx;
	local j = 1;
	for i = 1, FE_MAXPLAYERCOUNT do
		idx, pidx = GetNextPlayer(FE_MISSIONID, idx, nGroupId);
		if (pidx > 0 and pidx ~= OldPlayer) then	--选择除玩家外的所有对手；
			PlayerIndex = pidx;
			szName = GetName();
			tabPlayer[j] = festival_make_option("useyixing");
			j = j + 1;
		end;
		
		if (0 == idx) then
			break;
		end;
	end;
	
	PlayerIndex = OldPlayer;
	tabPlayer[ getn(tabPlayer) + 1 ] = "Hủy bỏ /giveback_yu"
	Say("Bạn muốn sử dụng đạo cụ <color=0xB5FDD7>Di Hình Hoán ảnh Phù<color> với đối thủ nào?", getn(tabPlayer), tabPlayer);
end;

function useyixing(szName)
	local pidx = festival_check_pl(szName)
	if (not pidx) then
		giveback_yu()
		return
	end
	
	local OldName = GetName()
	local OldPlayer = PlayerIndex;
	PlayerIndex = pidx;
	local w, x, y = GetWorldPos();
	PlayerIndex = OldPlayer;
	local w1, x1, y1 = GetWorldPos();
	SetPos(x, y);
	Msg2Player("<#> Bạn<color=0xB5FDD7>"..szName.."<color>sử dụng 1 tấm <color=0xB5FDD7>Di Hình Hoán ảnh Phù<color> với đối thủ, đổi vị trí với đối thủ.");
	
	PlayerIndex = pidx
	SetPos(x1, y1);
	Msg2Player("<#><color=0xB5FDD7>"..OldName.."<color>Đối thủ sử dụng 1 tấm <color=0xB5FDD7>Di Hình Hoán ảnh Phù<color>, đổi vị trí với bạn.");
	PlayerIndex = OldPlayer;
end;


function giveback_yu()
	AddItem(6,1,986,1,1,1)
end
