MONEY_ADDLIFETIME = 1000000

function main()
	Say("<color=green>Thẻ cho phòng tán gẫu<color>"..": ".."Bạn vui lòng nhập tên phòng tán gẫu cần thêm giờ".."!", 2,
	"Được thôi! Để ta nhập vào/pay_chatroom_enter",
	"Kết thúc đối thoại./OnCancel");
return 1; end

function pay_chatroom_enter()
	AskClientForString("pay_chatroom_time", "", 1, 20, "Nhập tên phòng:"); 
end

function pay_chatroom_time(roomname)
	-- 聊天室充值不需要交费
	if (ChatRoom_FindRoom(roomname) == 0) then
		Msg2Player("Phòng tán gẫu <color=yellow>"..roomname.."<color> này không tồn tại!")
	else
		ChatRoom_AddTime(roomname)
	end
end


function OnCancel()
end
