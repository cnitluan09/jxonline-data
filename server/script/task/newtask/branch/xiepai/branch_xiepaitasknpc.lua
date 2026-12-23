-- 正派支线任务脚本
-- by xiaoyang(2005\1\4)

Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\branch\\branch_head.lua")
Include("\\script\\task\\newtask\\branch\\branch_prize.lua")
Include("\\script\\task\\newtask\\branch\\branch_problem.lua")
----------------------------------------------------------------------邹长久-----------------------------------------------------------------------
function branch_zouchangjiu()
	Uworld1058 = nt_getTask(1058)
	local name = GetName()  
	if ( Uworld1058 == 40) or ( Uworld1058 == 50 ) then
		if ( GetLevel() >= 20 ) and ( GetLevel() <  30 ) then
			nt_setTask(1058,50)
			Describe(name.."<#>:Các hạ là Trâu Trường Cửu?<enter>"
			..DescLink_ZouChangJiu.."<#>:Đúng! Tìm ta có việc gì?<enter>"
			..name.."<#>:Huynh xem đây là gì! <enter>Lệnh bài của Thác Bạt Hoài Xuyên bị mất.<enter>Ngươi... Ngươi là người được Thác Bạt Hoài Xuyên phái tới. Tốt! Đến đúng lúc lắm!<enter>"
			..name.."<#>:Thứ gì mà quan trọng thế. <enter>Trâu Trường Cửu: Cái này ngươi khỏi lo, cầm những quyển mật tịch da dê này có thể lập tức ra khỏi thành, nếu không sẽ không đi được đâu. Nếu có thể thoát thân được, cầm những quyển mật tịch này đi Dương Châu tìm Thẩm Phong. Nhìn thấy vật này, hắn tự nhiên sẽ hiểu.enter>",
			1,"Kết thúc đối thoại/branch_zouchangjiu1")	
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	else
		Describe(DescLink_ZouChangJiu.."<#>: Đời người có nhiều chuyện không ngờ! Có những chuyện ta không muốn thì nó vẫn cứ đến!",1,"Kết thúc đối thoại/no")
	end
end
---------------------------------------------------------------------沈风-----------------------------------------------------------------------
function branch_shenfeng()
	Uworld1058 = nt_getTask(1058)
	local name = GetName()  
	if ( Uworld1058 == 60) or ( Uworld1058 == 70 ) then
		if ( GetLevel() >= 20 ) and ( GetLevel() <  30 ) then
			nt_setTask(1058,70)
			Describe(name.."<#>:Thẩm Phong?<enter>"
			..DescLink_ShenFeng.."<#>: Chính ta.<enter>"
			..name.."<#>: Ngươi xem đây!<enter>Gì thế? <enter>Bạn mở Mật tịch da dê cho Thẩm Phong xem.<enter>"
			..name.."<#>: Có người ở Thành Đô nhờ ta đến tìm huynh <enter>Cẩu tặc! Gia gia không phải Thẩm Phong, ngươi mắc lừa rồi! Này Kim cẩu, hôm nay có muốn toàn mạng sống?<enter>",
			1,"Kết thúc đối thoại/branch_shenfeng1")	
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	else
		Describe(DescLink_ShenFeng.."<#>:Chính ta!",1,"Kết thúc đối thoại/no")
	end
end

--------------------------------------------------------------------刘蕴古-----------------------------------------------------------------
function branch_liuyungu()
	Uworld1059 = nt_getTask(1059)
	Uworld1060 = nt_getTask(1060)
	Uworld1013 = nt_getTask(1013)
	local name = GetName()  
	if ( Uworld1060 == 20) or ( Uworld1060 == 30 ) then
		if ( GetLevel() >= 40 ) and ( GetLevel() <  50 ) then
			nt_setTask(1060,30)
			Describe(
			name.."<#>:Lưu huynh! Nghe nói Tống Triều đang mở hội lôi đài, khuyến khích quần hùng trong thiên hạ luyện võ.<enter>"
			..DescLink_LiuYunGu.."<#>: Nam Tống mở trận lôi đài tỷ võ cho nhân sĩ võ lâm, mục đích tuyên dương phong trào luyện võ nhưng có thể thấy Nam triều đang mưu tính đẩy mạnh biên phòng, bổ sung quân lực để chống lại Đại Kim ta.<enter>"
			..name.."<#>: Huynh có mưu kế gì chăng?<enter>Không! Chỉ có người tham dự trận lôi đài mới có thể gia nhập vào sàn đấu, đây là chuyện mà ta vắt óc mãi không ra. Nếu ngươi.<enter>"
			..name.."<#>: Ta hiểu. Ta sẽ đích thân đi Diễn Võ Trường tham gia một trận thi đấu, chỉ có thể như vậy mới có thể thu thập tin tức.<enter>",
			1,"Kết thúc đối thoại/branch_liuyungu2")	
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	elseif (( Uworld1060 == 40) or ( Uworld1060 == 50 )) and ( Uworld1013 == 20 ) then
		if ( GetLevel() >= 40 ) and ( GetLevel() <  50 ) then
			nt_setTask(1060,50)
			Describe(
			DescLink_LiuYunGu.."<#>: Thắng rồi à! Hà! Hà! Khá lắm! Hãy quay về tìm Thác Bạt Tướng quân kể lại tường tận tình hình trận Lôi đài, nên nhớ đừng để sót bất cứ chỗ nhỏ nào.<enter>",
			1,"Kết thúc đối thoại/branch_liuyungu3")	
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end	
	elseif ( Uworld1059 == 40) or ( Uworld1059 == 50 ) then
		if ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) then
			nt_setTask(1059,50)
			Describe(
			name.."<#>:Lưu Uẩn Cổ?<enter>"
			..DescLink_LiuYunGu.."<#>: Ngươi là ai! Dám thất lễ với bổn quan à?<enter>"
			..name.."<#>: Đừng giả bộ nữa, ta là người được Thác Bạt Tướng Quân phái tới tìm ngươi hỏi thăm vài chuyện. <enter>Thác Bạt? Thác Bạt quái gì chứ? Đại Tống ta mấy vạn chiến tướng, nào có ai mang cái họ rợ ấy?<enter>"
			..name.."<#>: Lệnh Bài Thác Bạt Tướng quân đây, Lưu tiên sinh còn không tin sao?<enter>Cẩn thận kiểm tra lệnh bài, bỗng nhiên hạ giọng <enter>Quả nhiên là người của Thác Bạt Tướng Quân, ngươi  muốn biết tin gì?<enter>"
			..name.."<#>: Gần đây nghe nói vài tin đồn về Thi Nghi Sinh, Tướng quân sai ta đến để tra rõ thực hư.<enter>Thi Nghi Sinh? Hoạt động ở Nam Tống của gã này có chút mờ ám và đã tiết lộ những tình báo tuyệt mật của Đại Kim.<enter>"
			..name.."<#>: Thật có chuyện đó sao? Vậy Taphải trở về bẩm báo với Tướng quân. <enter>Trên đường phải hết sức cẩn thận.<enter>",
			1,"Kết thúc đối thoại/branch_liuyungu1")	
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	
	else
		Describe(DescLink_LiuYunGu.."<#>: Ta? Vàng, Ngọc, Lụa, Sa tanh, Rượu ngon, ngựa tốt  thứ gì cũng có, chỉ cần nói ra, ta sẽ có bán!",1,"Kết thúc đối thoại/no")
	end
end

---------------------------------------------------------------------醉汉-------------------------------------------------------------------------
function branch_zuihan()
	Uworld1059 = nt_getTask(1059)
	local name = GetName()  
	
	if ( Uworld1059 == 80) or ( Uworld1059 == 90 ) then
		if ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) then
			nt_setTask(1059,90)
			Describe(
			name.."<#>:Ma men! Dậy đi!<enter>"
			..DescLink_JiuGui.."<#>: Một giấc mộng dài, đời người có bao lâu, Để ta say đi....<enter>"
			..name.."<#>: Ngươi muốn say, cũng không phải là bây giờ. Thác Bạt Tướng quân đang cần ngươi.<enter>Ngươi nói gì?!Quả là Thác Bạt Tướng quân, có đúng là Tướng quân nhờ ngươi tới không? Đã 10 năm rồi, ta ẩn náu nơi này không bạn bè thân thích! Có lúc ta nghĩ rằng quê hương đã từ bỏ ta, hóa ra mọi người vẫn còn nhớ đến ta. Ngươi có gì cần ta giúp chăng?<enter>"
			..name.."<#>: Bây giờ ta muốn biết quy luật ra vào của Thi Nghi Sinh, ngoài ra ngươi làm cho ta một số thông hành lệnh bài.<enter>Những thứ này ta đã chuẩn bị từ lâu, hãy đi bắt tên cẩu gian tế Thi Nghi Sinh đi.<enter>",
			1,"Kết thúc đối thoại/branch_zuihan1")	
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	else
		Describe(DescLink_JiuGui.."<#>: Ai da, say rồi, đã say thì không còn nhớ gì nữa, mình nhớ người khác chưa chắc ai đã nhớ tới mình.",1,"Kết thúc đối thoại/no")
	end
end

function branch_zouchangjiu1()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function branch_shenfeng1()
	AddOwnExp(5000)
	nt_setTask(1058,80)
	Msg2Player("Tên Thẩm Phong này rõ ràng là do võ sĩ  Tống Triều giả dạng!")
	NewWorld(80,1795,3395)
	SetFightState(1)
end
	
function branch_liuyungu1()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function branch_liuyungu2()
	Uworld1013 = nt_getTask(1013)
	AddOwnExp(30000)
	nt_setTask(1013,10)
	nt_setTask(1060,40)
	Msg2Player("Bạn quyết định đích thân đi  Diễn Võ Trường tham gia đánh một trận pk.")
end

function branch_liuyungu3()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function branch_zuihan1()
	AddOwnExp(15000)
	AddSkillState( 509, 1, 0, 180);
	branchprize()
	nt_setTask(1059,100)
	Msg2Player("Bạn đã có thể thuận tiện đi thích sát Thi Nghi Sinh.")
end

function no()
end

