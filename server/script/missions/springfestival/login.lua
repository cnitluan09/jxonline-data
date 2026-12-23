Include([[\script\missions\springfestival\head.lua]]);


function springfestival06_login()
	if (sf06_isactive() ~= 0) then
		Msg2Player("Những ngày gần đây, quan phủ đã tổ chức hoạt động <color=yellow>Đuổi Ông Ba Mươi<color>. Trong thời gian <color=yellow>19:00 đến 23:00<color> các nhân sỹ có thể đến Nha môn các thành thị để báo danh tham gia hoạt động.")
	end
end

if login_add then login_add(springfestival06_login, 2) end

