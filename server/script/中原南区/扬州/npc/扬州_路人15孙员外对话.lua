-- 扬州 路人NPC 孙员外（入门任务）
-- byÊºDan_Deng(2003-07-28)

function main()
	Uworld30 = GetByte(GetTask(30),2)
	if ((Uworld30 == 10) and (HaveItem(75) == 0)) then		--入门任务中并且没有该物品
		Say("Phải khen thế nào đây?",4,"Bạn bè /prise_1","Tài phúc /prise_2","Con cháu. /prise_3","Rời khỏi/prise_exit")
	else					--在普通对话中给一点点任务提示。
		if (random(0,1) == 0) then
			Talk(1,"","Bọn cùng khổ đó suốt ngày cứ đến quấy rối! Hừm! Một chút ta cũng không cho!")
		else
			Talk(1,"","Ta năm nay đã gần 50 tuổi rồi, một đứa con trai cũng không có. Sau này bao nhiêu sản nghiệp này ta không biết phải nhường lại cho ai đây!")
		end
	end
end;

function prise_1()
	Talk(2,"","Vị lão gia này, vừa nhìn đã biết ngay là người hào hiệp thương người. Bằng hữu nơi nào cũng có. Thật đúng là Mạnh Thường Quân thứ hai vậy"," Mạnh Thường Quân là cái thá gì? Hắn có được bao nhiêu tiền? Cái đám bần cùng này suốt ngày cứ đến đây để vòi xin! Chắc ngươi cũng vậy thôi! Đi! Đi! Đi!")
end;

function prise_2()
	Talk(2,"","Vị lão gia này giàu có nhất vùng, danh tiếng khắp nơi. Đến Hoàng Thượng cũng khó mà bì được với sự phú quý của ngài! Ta chúc ông tiền vô ngày càng nhiều,phiền phức ngày càng ít!"," Hừm!Cái tên tiểu quỷ này miệng lưỡi của hắn mới ngọt làm sao! Được! Xem như hôm nay ta mở lòng một lần vậy. Miếng 'bản chỉ' này ta tặng cho ngươi!")
	AddEventItem(75)
	Msg2Player("Tôn Viên Ngoại tặng bạn Bản chỉ ")
	AddNote("Tôn Viên Ngoại tặng bạn Bản chỉ ")
end;

function prise_3()
	Talk(2,"","Vị lão gia này thật có phúc tướng. Trong nhà nhất định là có nhiều 'kiều thê mỹ thiếp ' và quý tử đầy nhà phải không?","Hừm! Không nói thì thôi! Nói ra lại còn buồn! Ta năm nay đã gần 50 tuổi, một đứa con trai cũng không có, bao nhiêu sản nghiệp ngày sau khôngbiết để lại cho ai?")
end;

function prise_exit()
end;
