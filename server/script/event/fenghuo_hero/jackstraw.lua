IncludeLib("TONG")
Include("\\script\\tong\\tong_header.lua")

function main()
	local _, nTongID = GetTongName();
	if (nTongID == 0) then
		Msg2Player("Đây hình như là người rơm (chưa gia nhập bang không thể tham gia hoạt động Phong Hỏa Anh Hùng Lệnh)");
	else
		if (TONG_GetTaskValue(nTongID, TONGTSK_HEROLING) < 120) then
			Msg2Player("Phong Hỏa Anh Hùng Lệnh của bang hội tích lũy không đủ 120 cái, không thể kiểm tra người rơm.");
		else
			Msg2Player("Kiểm tra xong người rơm, cần khoảng 5 phút");
		end;
	end;
end;