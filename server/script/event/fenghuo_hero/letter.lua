IncludeLib("TONG")
Include("\\script\\tong\\tong_header.lua")

function main()
	local szTongName, nTongID = GetTongName();
	local GREADSEED_SEEDID_TASKID = 2310;
	local GREADSEED_TIME_TASKID = 2311;
	local nTime = GetCurrentTime();
	local nNpcIdx = GetLastDiagNpc();
	
	if (GetNpcParam(nNpcIdx, 4) == 1) then
		return
	end
	
	
	
	if (GetNpcParam(nNpcIdx, 2) == GetTask(GREADSEED_SEEDID_TASKID)) then
		if (nTime >= GetTask(GREADSEED_TIME_TASKID) + 60) then
			SetTask(GREADSEED_TIME_TASKID, 0);
			SetTask(GREADSEED_SEEDID_TASKID, 0);
			SetNpcParam(nNpcIdx, 4, 1)
			DelNpc(nNpcIdx);
			if (nTongID ~= 0 and TONG_GetTaskValue(nTongID, TONGTSK_HEROLING) >= 120) then
				AddEventItem(1121);
				Msg2Player("Nhận được 1 mật thư");
				AddItem(6,1,1257,1,1,1);
				AddItem(6,1,1257,1,1,1);
				Msg2Player("Nhận được 2 tấm lệnh bài vinh dự");
				Msg2SubWorld("<color=white>"..szTongName.."<color> bang hội - "..GetName().."nhận được mật thư.");
			else
				Talk(1, "", "Không tìm thấy!! (phong mật thư cổ quái ấy đột nhiên bốc cháy, trong nháy mắt chỉ còn lại nắm tro tàn.)");
				Msg2Player("Phong Hỏa Anh Hùng Lệnh bang hội tích lũy không đủ 120 cái, không thể tiếp nhận mật thư.");
				Msg2SubWorld("<color=white>"..GetName().."<color>Bang hội không đủ điều kiện tham gia hoạt động mật thư, mật thư bị tiêu hủy.");
			end;
		else	--时间没到60秒钟;
			Msg2Player("Bạn đã chọn bức mật thư này, "..(60 - (nTime - GetTask(GREADSEED_TIME_TASKID))) .." giây sau sẽ nhận được!")
		end;
	else
		Msg2Player("Bạn đã lựa chọn mật thư này! 60 giây sau sẽ nhận được.")
		SetTask(GREADSEED_TIME_TASKID, nTime);
		SetTask(GREADSEED_SEEDID_TASKID, GetNpcParam(nNpcIdx, 2));
	end;
end;