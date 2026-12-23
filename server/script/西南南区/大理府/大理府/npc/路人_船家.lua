-- 洱海 路人NPC 船家（翠烟门30级任务）
-- byÊºDan_Deng(2003-07-26)

function main()
	UTask_cy = GetTask(6)
	if ((UTask_cy == 30*256+40) and (HaveItem(2) == 0)) then		--30级任务进行中
		Talk(5,"L30_pay","Hôm nay thật là bội thu, đánh bắt được nhiều tôm cá quá! ","Người có cá Ngân Tuyết không?","Cá Ngân Tuyết? Hôm nay ta bắt được mấy con.","Người có thể bán cho ta một ít được không?","Ngươi cần thì ta sẽ bán cho một ít, nhiêu đây tính cho ngươi 1000 lượng thôi.")
	else
		Talk(1,"","Thuyền Gia: Đập nước Đại Lý uốn quanh, anh em ngăn sông cách núi, núi sông muôn trùng xa cách, muốn gặp cũng không thể gặp được.")
--		Talk(1,"","船家：出海捕鱼那个把船航啊，丰收归来那个把家返啊！")
	end
end;

function L30_pay()
	if (GetCash() >= 1000) then
		Pay(1000)
		AddEventItem(2)
		AddNote("Mua được cá Ngân Tuyết ")
		Msg2Player("Mua được cá Ngân Tuyết của thuyền gia ở Nhĩ Hải ")
	else
		Talk(1,"","Không có tiền? Vậy sao được chứ?")
	end
end;
