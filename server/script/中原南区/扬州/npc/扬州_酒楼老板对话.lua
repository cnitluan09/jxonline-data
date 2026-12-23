--中原南区 扬州府 酒楼老板对话（丐帮10级任务、丐帮90技能任务、拳倾天下任务）
-- byÊºDan_Deng(2003-07-28)

function main()
	UTask_gb = GetTask(8)
	if (UTask_gb == 10*256+10) then		--10级任务中
		SetTask(8,10*256+20)
		Talk(4,"L10_buy","Ông chủ! Ta muốn mua rượu!","Thứ khác thì ta không có, chỉ có rượu là nhiều khách quan muốn mua rượu gì?","Huệ Tuyền Tửu, Kim Lăng Xuân, Bách Hoa Nhưỡng, Kinh Hoa Lộ và Song Câu Đại Khúc.","ái da, không may Huệ Tuyền Tửu đã bán hết rồi, còn một bình cuối cùng tên ma men Túy Bán Tiên nổi tiếng trong thành mua đi mất. Chắc giờ này hắn đang vui vẻ say men rượu. Còn lại 4 loại rượu đều có, nhưng bởi đều là rượu danh tiếng, vì vậy không thể bán rẻ được!")
	elseif (UTask_gb >= 10*256+20) and (UTask_gb < 20*256) then		--　道具丢失处理
		if (HaveItem(77) == 0) then
			Say("Kim Lăng Xuân vừa thơm vừa ngây ngất, chỉ cần 400 lượng, mời nhanh chân vào mua!",2,"Mua/L10_buy_yes1","Không mua/L10_buy_no")
		elseif (HaveItem(78) == 0) then
			Say("Bách Hoa Nhưỡng vị ngọt thơm nồng, chỉ cần 400 lượng, mời nhanh chân vào mua!",2,"Mua/L10_buy_yes2","Không mua/L10_buy_no")
		elseif (HaveItem(79) == 0) then
			Say("Kinh Hoa Lộ ngọt thơm nứt mũi, chỉ cần 400 lượng, mời nhanh chân vào mua!",2,"Mua/L10_buy_yes3","Không mua/L10_buy_no")
		elseif (HaveItem(80) == 0) then
			Say("Song Câu Đại Khúc đậm nồng, chỉ cần 400 lượng, mời nhanh chân vào mua!",2,"Mua/L10_buy_yes4","Không mua/L10_buy_no")
		else
			Talk(1,"","Các loại mỹ tửu thơm ngây ngất! Hương bay trăm dặm, ngất ngây lòng người!")
		end
	elseif (GetTask(128) == 10) and (HaveItem(76) == 0) then			-- 丐帮90技能任务
		Say("Huệ Tuyền Tửu thơm ngây ngất! chỉ cần 1000 lượng, mời nhanh chân vào mua!",2,"Mua/U128_10","Không mua/L10_buy_no")
	elseif (GetTask(75) == 10) and (GetTask(55) == 10) and (HaveItem(77) == 0) then			-- 拳倾天下任务
		Say("Kim Lăng Xuân vừa thơm vừa ngây ngất, chỉ cần 800 lượng, mời nhanh chân vào mua!",2,"Mua/U75_10","Không mua/L10_buy_no")
	else
		Talk(1,"","Đến đất Dương Châu cảnh đẹp, lại lắm mỹ nữ, sao có thể thiếu rượu ngon? Khách quan! Uống chút rượu ngon chứ!")
	end
end;

function U75_10()
	if (GetCash() >= 800) then
		Pay(800)
		AddEventItem(77)
		Msg2Player("Có Kim Lăng Xuân ")
	else
		L10_buy_noMoney()
	end
end

function U128_10()
	if (GetCash() >= 1000) then
		Pay(1000)
		AddEventItem(76)
		Msg2Player("Có rượu Huệ tuyền ")
	else
		L10_buy_noMoney()
	end
end

function L10_buy()
	Say("Ngoài 4 loại rượu, tính khách quan 1200 lượng! Muốn mua không?",2,"Mua/L10_buy_yes","Không mua/L10_buy_no")
end;

function L10_buy_yes()
	if (GetCash() >= 1200) then
		Pay(1200)
		AddEventItem(77)
		AddEventItem(78)
		AddEventItem(79)
		AddEventItem(80)
		AddNote("Có 4 loại mĩ tửu Kim Lăng Xuân, Bách Hoa Xuân, Kinh Hoa Lộ, Song Câu Đại Khúc ")
		Msg2Player("Có 4 loại mĩ tửu Kim Lăng Xuân, Bách Hoa Xuân, Kinh Hoa Lộ, Song Câu Đại Khúc ")
	else
		L10_buy_noMoney()
	end
end;

function L10_buy_no()
	Talk(1,"","Đùa à! Cướp người ta hay sao? Không mua, quyết không mua!")
end;

function L10_buy_yes1()
	if (GetCash() >= 400) then
		Pay(400)
		AddEventItem(77)
		Msg2Player("Có Kim Lăng Xuân ")
	else
		L10_buy_noMoney()
	end
end;

function L10_buy_yes2()
	if (GetCash() >= 400) then
		Pay(400)
		AddEventItem(78)
		Msg2Player("Có Bách Hoa Xuân ")
	else
		L10_buy_noMoney()
	end
end;

function L10_buy_yes3()
	if (GetCash() >= 400) then
		Pay(400)
		AddEventItem(79)
		Msg2Player("Có Kinh Hoa Lộ ")
	else
		L10_buy_noMoney()
	end
end;

function L10_buy_yes4()
	if (GetCash() >= 400) then
		Pay(400)
		AddEventItem(80)
		Msg2Player("Có Song Câu Đại Khúc ")
	else
		L10_buy_noMoney()
	end
end;

function L10_buy_noMoney()
	Talk(1,"","Không có tiền? Vậy không được rồi!")
end;
