--西南南区 点苍山to沧浪客居所
--Trap ID：沧浪客 1

function main(sel)
	Uworld42 = GetTask(42)
--	Msg2Player("沧浪客居所")
	if (Uworld42 == 60) then
		SetTask(42,70)
		Talk(15,"U42_go","Hi hi! ","Hi hi hi! ","Cháu ngoan! Đến đây ông cõng nào.....Ai cha, nặng quá!","Ông nội! Cháu muốn ăn kẹo.","Con cũng muốn.","Ông nội! Tụi nó có, còn của con thì sao?","Được rồi! Ai cũng có phần.","Xin hỏi có phải Thương Lãng Khách trong phòng?","Kẻ nào bên ngoài?","Vãn bối xin bái kiến!","Ta đang vui vầy với con cháu, không rảnh tiếp ngươi, về đi!","Thật không dám giấu, mẹ của mấy đứa trẻ này cũng rất lo lắng, mất ăn mất ngủ, xin Tiền bối tha cho bọn chúng.","Mấy đứa này đều là cháu của ta, ngươi nói cái gì mẹ bọn chúng chứ? Thằng nhóc này dám đến đây trêu ta à?","Tiền bối! Đừng đùa với ta nữa. Thông cảm giùm đi!","Thông cảm giùm! Tiểu tử to gan, tiếp chiêu!")
	elseif (Uworld42 == 70) then
		Talk(1,"U42_go","Tiểu tử không biết sống chết, còn không chịu đi! ")
	end
end;

function U42_go()
	NewWorld(231,1611,3193)
end
