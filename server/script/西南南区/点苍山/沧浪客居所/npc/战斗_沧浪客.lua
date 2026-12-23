function OnDeath(sel)
	Uworld42 = GetTask(42)
	if (Uworld42 == 70) then
		Talk(8,"U42_prise","Ha ha! Hảo Tiểu tử, không ngờ ngươi cũng khá quá.","Tiền bối quá khen!","Đời người như giấc mộng, nên tỉnh lại thôi. Mấy đứa trẻ này không có lỗi gì với ta, ngươi dẫn chúng đi đi!","Đa tạ Tiền bối!","Tiểu tử! Hãy nhớ phải trân trọng những gì mình có, mất rồi có hối cũng không kịp, ta si mê luyện võ đến khi cả nhà gặp nạn, đạt đến tuyệt đỉnh thì sao chứ? Chi bằng bình đạm sống qua ngày vui cùng con cháu.","Tại hạ xin ghi nhớ.","Những đứa trẻ cần được dạy dỗ. Ta bình sinh đã học nhiều rồi, ngươi cũng nên học đi, làm nhiều việc thiện, xem như thay lão phu tích mấy phần công đức.","Đa tạ Tiền bối!")
		Msg2Player("Đánh bại Thương Lãng khách ")
		NewWorld(167,1400,2974)
	end
end;

function U42_prise()
	SetTask(42,255)
	AddProp(2)
	Ubonus86 = GetTask(86) + 1					-- 记录任务奖励了2点潜能(第一字节+1)
	if (GetByte(Ubonus86,1) >= 250) then		-- 容错：上限为250点
		Ubonus86 = 250
	end
	SetTask(86,Ubonus86)
	
	i = random(30,35)
	AddRepute(i)
	Msg2Player("Lĩnh ngộ Bôn Lôi, tiềm năng của bạn tăng thêm 2 điểm")
	Msg2Player("<#> Nhiệm vụ đứa bé mất tích: cứu đứa bé mất tích, hoàn thành nhiệm vụ. Danh vọng của bạn tăng thêm "..i.."<#> điểm.")
	AddNote("Nhiệm vụ đứa bé mất tích: tìm được đứa bé, hoàn thành nhiệm vụ. Danh vọng của bạn tăng thêm")
end
