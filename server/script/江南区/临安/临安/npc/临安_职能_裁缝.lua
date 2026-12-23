-- 临安的裁缝，可以买婚礼吉服
-- By: Dan_Deng(2003-12-29)
-- GetTask(67): 第24字位为婚否标记，第1字位为是否已买吉服

function main(sel)
	Uworld67 = GetTask(67)
	if (GetBit(Uworld67,24) == 1) then			-- 已婚
		if (GetBit(Uworld67,1) == 0) then		-- 尚未买过，可以买婚礼服
			if (GetSex() == 0) then					-- 男对话，买男装
				Talk(1,"buy_sale","Ông chủ! Nghe vợ ta nói lễ phục đám cưới nhà ông trứ danh thiên hạ, bây giờ có bán không? ")
			else
				Talk(1,"buy_sale","Ông chủ! Váy cưới nhà ông cực kỳ đẹp,lần này có hàng không vậy? ")
			end
		else
			Talk(1,"","Quần áo lần trước mua ở bổn tiệm mặc vẫn vừa vặn chứ! Nhớ nói với bạn bè thân thích của ngươi nhé!")
		end
	else
		Talk(1,"","Không phải ta nói quá đâu, các loại lễ phục của nhà ta là tốt nhất trên thế gian, lúc nào cần nhớ ghé đến nhé! ")
	end
end

function buy_sale()
	Say("ở đây ta chuyên may quần áo lễ phục, đương nhiên loại nào cũng có, chỉ là giá tiền hơi đắt một chút, cần 88888 lượng. ",2,"Ngày đại hỷ, đương nhiên Ta muốn mua một bộ. /buy_yes","Không cần đâu, ta chưa làm đám cưới /no")
end

function buy_yes()
	if (GetCash() >= 88888) then
		Pay(88888)
		if (GetSex() == 0) then
			AddItem(0,2,28,1,random(0,4),0,0)
		else
			AddItem(0,2,28,4,random(0,4),0,0)
		end
		Uworld67 = GetTask(67)
		Uworld67 = SetBit(Uworld67,1,1)
		SetTask(67,Uworld67)
		Talk(1,"","Không thành vấn đề, sẽ gói lại cho khác quan ngay, nhân thể chúc khách quan trăm năm hạnh phúc!")
	else
		Talk(1,"","Không phải là người giàu có, thì đừng đòi hỏi mấy thứ lễ nghi này. Muốn gì, kiếm đủ tiền đã rồi hẵng đến mua!")
	end
end

function no()
end
