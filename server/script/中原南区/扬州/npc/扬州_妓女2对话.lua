-- 扬州 路人NPC 如意（入门任务）
-- byÊºDan_Deng(2003-07-28)

function main()
	Uworld30 = GetByte(GetTask(30),2)
	if (Uworld30 == 10) and (HaveItem(74) == 0) then		--入门任务中并且没有该物品
		Say("Phải khen thế nào đây?",4,"Tướng mạo /prise_1","Học thức /prise_2","Bạn bè /prise_3","Rời khỏi/prise_exit")
	else					--在普通对话中给一点点任务提示。
		i = random(0,2)
		if (i == 0) then
			Talk(1,"","Đàn ông từ 8 tuổi trở lên, 80 tuổi trở xuống đều quỳ mọp trước sắc đẹp của bổn cô nương!")
		elseif (i == 1) then
			Talk(1,"","Tiểu nữ tuy vô đài nhưng lại có đức")
		else
			Talk(1,"","Vì sao họ luôn ghen ghét sắc đẹp của ta? Lẽ nào đẹp cũng là cái tội hay sao?")
		end
	end
end;

function prise_1()
--	if (GetSex() == 1) then		--若玩家角色是女性，对话应该修改。先留出接口，具体的言词以后再改。
--		Talk(4,"","玩家：这位姑娘眉如翠羽，肌如白雪，腰如束素，齿如含贝。增之一分则太长，减之一分则太短。著粉则太白，施朱则太赤。当真有西施之貌，贵妃之容啊！","女子：你真有眼光，姑娘我号称扬州第一美人，八岁以上，八十岁以下，只要是男人，没有不拜倒在本姑娘的裙下的！","玩家：我真是荣幸，竟能见识到扬州第一美女，不知姑娘能否送我一条手帕，让我见帕如见人，永远记住姑娘的美貌？","女子：这有何难？")
--	else
		Talk(4,"","Vị cô nương này mài như phỉ thúy, da trắng như tuyết, răng trắng như ngọc không thua kém gì Tây Thi, Quý Phi!","Ngươi thật biết nhìn, bổn cô nương hiệu xưng là Dương Châu đệ nhất mỹ nhân. Đàn ông từ 8 tuổi trở lên,80 tuổi trở xuống đều quỳ mọp dưới chân bổn cô nương!","Ta quả thật vinh hạnh, cuối cùng cũng có thể chiêm ngưỡng vẻ đẹp của đệ nhất mỹ nhân Dương Châu. Chẳng hay cô nương có thể tặng ta 1 chiếc khăn tay? Ta muốn nhìn khăn như nhìn thấy người, mãi mãi ghi nhớ nét xinh đẹp mỹ miều của cô nương!","Vậy có gì khó?")
--	end
	AddEventItem(74)
	Msg2Player("Thư Sinh tặng bạn chiếc quạt ")
	AddNote("Được tặng một miếng Thủ Phách. ")
end;

function prise_2()
	Talk(2,"","Vị cô nương này khí chất thanh khiết, chắc là con nhà trâm anh thế kiệt, học vấn uyên thâm! Thật là 1 nữ trung Trạng nguyên.","Tiểu nữ không có tài thì cũng có đức. Chữ nghĩa thì làm được gì? Chỉ giàu sang phú quý là được rồi!")
end;

function prise_3()
	Talk(2,"","Vị cô nương này thật dễ mến! Chắc cô nương có rất nhiều bằng hữu?","Hừ! Bọn họ đố kỵ ta xinh đẹp hơn họ nên ta mới không kết bạn với họ thôi!")
end;

function prise_exit()
end;
