-- 大理城 路人NPC 段花农（翠烟门30级任务）
-- byÊºDan_Deng(2003-07-26)

function main()
	UTask_cy = GetTask(6)
	if (UTask_cy == 30*256+10) then		--30级任务进行中（救孙女启动）
		Talk(6,"","Đoàn đại gia, nghe nói người là một tay trồng trà giỏi, ta đến đây muốn nhờ lão bá chỉ bí quyết trồng cây trà 'Vũ Y Nghê Thường'.","Hu hu hu.....cháu gái đáng thương của ta.....","Đại đại gia! Cháu gái ông thế nào?","Nó bị một tên thổ phỉ ở Điểm Thương sơn bắt đi rồi, bây giờ không biết sống chết ra sao?.....","Đoàn đại gia! Đừng lo lắng! Ta sẽ đi cứu cháu gái của ông.","Nữ hiệp! Ngươi đúng là một người tốt! Chỉ cần cứu được cháu ta, chuyện gì ta cũng hứa! ")
		SetTask(6,30*256+20)
		AddNote("Đến Điểm Thương sơn, tìm thổ phỉ giải cứu cháu gái của người trồng trà ")
		Msg2Player("Đến Điểm Thương sơn, tìm thổ phỉ giải cứu cháu gái của người trồng trà ")
	elseif (UTask_cy == 30*256+30) then		--30级任务进行中（救孙女完成）
		Talk(5,"","Cám ơn ngươi đã cứu cháu ta. Đại ơn đại đức này ta sẽ không quên.","Đoàn đại gia! Ông biết cách trồng ' Vũ Y Nghê Thường' phải không?","Tiểu cô nương! Coi như cô nương hỏi đúng người,bí quyết trồng Vũ Y Nghê Thường chỉ có lão mới biết, từ trước tới nay vốn không truyền cho người ngoài nhưng ngươi đã cứu mạng cháu gái của ta thì ta sẽ truyền lại cho ngươi.","Trồng cây trà Vũ Y Nghê Thường thì phải có đủ 3 loại nguyên liệu: một là Ngân Tuyết Ngư ở Nhĩ Hải. Hai là Bích Thường Phụng Điệp bên suối Hồ Điệp, ba là con giun đỏ ở Vân Nông đình.","Đa tạ Đại Gia! ")
		SetTask(6,30*256+40)
		AddNote("Trồng Vũ Y Nghê Thường nhất định phải có Ngân Tuyết Ngư ở Nhĩ Hải, Bích Thường Phượng Điệp bên suối Hồ Điệp, con giun đỏ ở gần Vân Nông đình ")
		Msg2Player("Trồng Vũ Y Nghê Thường nhất định phải có Ngân Tuyết Ngư ở Nhĩ Hải, Bích Thường Phượng Điệp bên suối Hồ Điệp, con giun đỏ ở gần Vân Nông đình ")
	elseif (UTask_cy == 30*256+20) then
		Talk(1,"","Nữ hiệp! Chỉ cần có thể cứu được cháu gái của ta chuyện gì ta cũng hứa với ngươi! ")
	else
		Talk(1,"","Trồng loại hoa này vừa là một môn học vừa là một môn nghệ thuật.")
	end
end
