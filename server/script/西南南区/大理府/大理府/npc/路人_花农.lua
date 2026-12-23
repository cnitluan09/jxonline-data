-- 大理　路人　花农
-- byÊºDan_Deng(2003-09-16)
-- Update: Dan_Deng(2004-05-24) 拳倾天下任务

function main(sel)
	Uworld75 = GetTask(75)
	U75_sub2 = GetTask(53)
	if (Uworld75 == 10) and (U75_sub2 < 10) then		-- 任务中，接取子任务
		if (HaveItem(384) == 1) then
			SetTask(53,10)
			AddNote("Nhiệm vụ quyền khuynh thiên hạ: Đi Dược Vương Cốc hái ba đóa hoa Cẩm Mục Túc dùm Hoa Nông. ")
			Msg2Player("Nhiệm vụ quyền khuynh thiên hạ: Đi Dược Vương Cốc hái ba đóa hoa Cẩm Mục Túc dùm Hoa Nông. ")
			Talk(1,"","Lạc sư huynh muốn trắc nghiệm lại ngươi? Tốt quá! Đại Lý bốn mùa hoa thơm, còn thiếu Tử Mục Túc kỳ phẩm của Dược vương Cốc. Ngươi hãy giúp ta hái 3 đoá về!")
		else
		 	Talk(1,"","Một bức thư cũng không có, không chứng không cứ kêu ta làm sao tin ngươi?")
		end
	elseif (Uworld75 == 10) and (U75_sub2 == 10) then		-- 子任务完成判断
		if (GetItemCount(112) >= 3) then
			DelItem(112)
			DelItem(112)
			DelItem(112)
			SetTask(53,20)
			AddNote("Nhiệm vụ quyền khuynh thiên hạ: Hoàn thành nhiệm vụ hái Cẩm Mục Túc. ")
			Msg2Player("Nhiệm vụ quyền khuynh thiên hạ: Hoàn thành nhiệm vụ hái Cẩm Mục Túc. ")
			Talk(1,"","Thật là tuyệt vời, đúng là nhất phẩm! Ta sẽ phái người đi thông báo Lạc sư huynh rằng ta đồng ý rồi.")
		else
			Talk(1,"","Vẫn chưa tìm được à?")
		end
	else
		i = random(0,99)
		if (i < 25) then
			Talk(1,"","Vân Nam trà hoa nhất thiên hạ, Đại lý trà hoa nhất Vân Nam, hoa trà trong mắt người Đại Lý chúng ta là hoa đẹp nhất thiên hạ, ngay cả Mẫu Đơn cũng không sánh bằng.")
		elseif (i < 50) then
			Talk(1,"","Nhà nhà ở Đại Lý đều trồng hoa trà, mỗi năm đều tổ chức triển lãm hội hoa.")
		elseif (i < 75) then
			Talk(1,"","Hoa trà đẹp nhất toàn Đại Lý là do ông lão họ Đoàn trồng, ông ấy sống ở một ngôi nhà nhỏ bên bờ Nhĩ Hải. Hoa trà của lão hán họ Đoàn mỗi năm đến mùa hội hoa luôn đựoc chọn là hoa đẹp nhất.")
		else
			Talk(1,""," Ông lão họ Đoàn này cả đời yêu hoa như thành cái bệnh, hoa trà mà ông ấy trồng chỉ bán cho người có duyên với ông ấy, còn người khác thì dù cho có đem núi vàng núi bạc ông ấy cũng không bán.")
		end
	end
end;
