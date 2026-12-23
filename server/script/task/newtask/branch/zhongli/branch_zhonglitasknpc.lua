-- 中立支线任务脚本
-- by xiaoyang(2005\1\11)

Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\branch\\branch_head.lua")
Include("\\script\\task\\newtask\\branch\\branch_prize.lua")
Include("\\script\\task\\newtask\\branch\\branch_problem.lua")

----------------------------------------------------------江一萧--------------------------------------------------------------------------
function branch_jiangyixiao()
	Uworld1012 = nt_getTask(1012)
	Uworld1054 = nt_getTask(1054)
	local name = GetName()
	if (( Uworld1054 == 20) or ( Uworld1054 == 30 )) and ( Uworld1012 == 20 ) then
		if ( GetLevel() >= 20 ) and ( GetLevel() <  30 ) then
			nt_setTask(1054,30)
			Describe(name.."<#>:  Giang tiên sinh, Liễu Nam Vân bảo ta đến tìm ông.<enter>"
			..DescLink_JiangYiXiao.."<#>:  Lão Liễu à? Ông ấy bảo ngươi đến đây làm gì?.<enter>"
			..name.."<#>:  Gần đây nghe nói Bảo khí xuất hiện tại Dương Châu.<enter>à! Thì ra là vì chuyện này.<enter>"
			..name.."<#>:  Trước khi tại hạ đến, đã giúp ông quét sạch lũ Nhím.<enter> Giang Nhất Tiêu: Vây à? Đây chắc là ý của Lão Liễu. Ta có quen Lạc Thanh Thu thư sinh, y từng là nhà bình kiếm nổi tiếng. Chỉ vì một lần ngoài ý muốn đã phế cánh tay, ngươi hãy đến tìm ông.<enter> "
			..name.."<#>: Vây cám ơn ông.<enter>Giang Nhất Tiêu: Đừng khách sáo, thay ta hỏi thăm lão Liễu.<enter>",
			1,"Kết thúc đối thoại/branch_jiangyixiao1")
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	else
		Describe(DescLink_JiangYiXiao.."<#>:  Dương Châu dễ chịu hơn Tần Lăng, nhưng trách nhiệm trên vai vẫn đè nặng.",1,"Kết thúc đối thoại/no")
	end
end
---------------------------------------------------------乐清秋-----------------------------------------------------------------------------
function branch_leqingqiu()
	Uworld1012 = nt_getTask(1012)
	Uworld1054 = nt_getTask(1054)
	local name = GetName()
	if ( Uworld1054 == 40) or ( Uworld1054 == 50 ) then
		if ( GetLevel() >= 20 ) and ( GetLevel() <  30 ) then
			nt_setTask(1054,50)
			Describe(name.."<#>:  Lạc tiên sinh, nghe nói ông biết bình kiếm, Tại hạ được Giang chủ sự giới thiệu đến.<enter>"
			..DescLink_LeQingQiu.."<#>: à, chuyện của Giang chủ sự cũng là chuyện của Lạc mỗ, chỉ tiếc hiện ta không có tâm trạng bình kiếm.<enter>"
			..name.."<#>:  Tiên sinh có chuyện gì có nói chăng?<enter>Lạc Thanh Thu: Ai da! Người đã tàn phế, còn có chuyện gì để nói......<enter>"
			..name.."<#>:  Tiên sinh người nói vậy là có ý gì?<enter> Ta thiếu Bảo kê sòng bạc một món tiền lớn, đã 30 năm vẫn chưa trả xong thì làm sao mà nói về kiếm đạo nữa chứ.<enter>"
			..name.."<#>:  Chuyện này dễ thôi, ta giúp ông giải quyết.<enter>",
			1,"Kết thúc đối thoại/branch_leqingqiu1")
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	elseif ( Uworld1054 == 110 ) or ( Uworld1054 == 120 ) then
		if ( GetLevel() >= 20 ) and ( GetLevel() <  30 ) then
			nt_setTask(1054,120)
			Describe(name.."<#>:  Lạc tiên sinh, món sợ sòng bạc của ông ta đã giải quyết xong.<enter>"
			..DescLink_LeQingQiu.."<#>:  Ta biết rồi, thật không ngờ, ngươi trẻ hơn ta nhiều vậy mà dũng cảm bất khuất. Lạc mỗ coi như đã uổng phí cả cuộc đời.<enter>"
			..name.."<#>:  Lạc tiên sinh đừng nói như thế, ông là người rất kiên cường, nếu không Giang tiên sinh đã không làm bạn với ông.<enter>Bằng hữu......Tốt! Ngươi đem kiếm đến ta sẽ bình kiếm cho.<enter>"
			..name.."<#>:  Cám ơn!.<enter>Lạc Thanh Thu: Hãy ra ngoài thành đoạt lấy bảo kiếm của (Nhân vật Võ lâm) .<enter>",
			1,"Kết thúc đối thoại/branch_leqingqiu2")
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	elseif ( Uworld1054 == 140 ) or ( Uworld1054 == 150 ) then
		if ( GetLevel() >= 20 ) and ( GetLevel() <  30 ) then
			nt_setTask(1054,150)
			Describe(name.."<#>:  Lạc tiên sinh, bảo kiếm đây.<enter>"
			..DescLink_LeQingQiu.."<#>:  Thanh kiếm này, thanh kiếm này.<enter>"
			..name.."<#>:  Thanh kiếm này thế nào?<enter>"
			..name.."<#>:  Phế rồi? <enter>ừ!<enter>"
			..name.."<#>:  Vậy, vậy......<enter>Ngươi không cần tiếc, với sự anh dũng của ngươi mai này nhất định sẽ làm nên chuyện lớn.<enter>"
			..name.."<#>:  Thật đáng tiếc một thanh Bảo kiếm.<enter>Lòng dũng cảm mới là vũ khí quan trọng nhất!<enter>"
			..name.."<#>:  Đó là cái gì?<enter>Nắm đấm! Nắm đấm là vũ khí lợi hại nhất mà ngươi có, hãy dùng nó đi dẹp hết chuyện bất bình của thế gian.<enter>"
			..name.."<#>:......Cám ơn ông, ta hiểu rồi.<enter>",
			1,"Kết thúc đối thoại/branch_leqingqiu3")
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	else
		Describe(DescLink_LeQingQiu.."<#>:  Có người suốt đời chỉ biết ăn bám vào sự bố thí của người khác!",1,"Kết thúc đối thoại/no")
	end
end
-----------------------------------------------------------赌棍--------------------------------------------------------------------------
function branch_dugun()
	Uworld1012 = nt_getTask(1012)
	Uworld1054 = nt_getTask(1054)
	local name = GetName()
	if ( Uworld1054 == 60) or ( Uworld1054 == 70 ) then
		if ( GetLevel() >= 20 ) and ( GetLevel() <  30 ) then
			nt_setTask(1054,70)
			Describe(name.."<#>:  A, ngươi đến rồi.<enter>"
			..DescLink_DuGun.."<#>:  Nói ai vậy?<enter>"
			..name.."<#>:  Chính là ngươi! Qua đây.<enter> Hừ! Ngươi chán sống rồi ư? <enter>"
			..name.."<#>:  Đừng đùa! Lạc Thanh Thu nợ ngươi bao nhiêu tiền? <enter>Ngươi có tiền trả không mà hỏi?<enter>"
			..name.."<#>:  Chuyện nhỏ! Ngoài trả tiền còn cách nào khác không.<enter> Còn! Nhưng ngươi không làm nổi đâu.<enter>"
			..name.."<#>:  Có gì cứ nói đừng úp úp mở mở.<enter> Được! Ra ngoài thành lấy mạng Lộ Trường Thiên, món nợ của họ Lạc không phải trả.<enter>"
			..name.."<#>: Được.<enter>",
			1,"Kết thúc đối thoại/branch_dugun1")
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	elseif ( Uworld1054 == 90 ) or ( Uworld1054 == 100 ) then
		if ( GetLevel() >= 20 ) and ( GetLevel() <  30 ) then
			nt_setTask(1054,100)
			Describe(name.."<#>:  Người ta đã tiêu diệt xong.<enter>"
			..DescLink_DuGun.."<#>:  Ngươi.....thật sự đã lấy mạng Lộ Trường Thiên?<enter>"
			..name.."<#>:  Không tin à? Hãy đến Nha môn xem thử.<enter> Đại hiệp! Món nợ của họ Lạc đã được xóa.<enter>",
			1,"Kết thúc đối thoại/branch_dugun2")
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	else
		Describe(DescLink_DuGun.."<#>:  Thiếu nợ trả tiền, giết người đền mạng.",1,"Kết thúc đối thoại/no")
	end
end		
---------------------------------------------------双鹰镖局主人------------------------------------------------------
function branch_shuangying()
	Uworld1012 = nt_getTask(1012)
	Uworld1055 = nt_getTask(1055)
	local name = GetName()
	if ( Uworld1055 == 20) or ( Uworld1055 == 30 ) then
		if ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) then
			nt_setTask(1055,30)
			Describe(name.."<#>:  Chào ông! Ta là người của Nam Vân phái đến!.<enter>"
			..DescLink_BiaoJuZhuRen.."<#>:  Liễu Sư phụ phái ngươi đến?! Bằng hữu xin mời ngồi.<enter>"
			..name.."<#>:  Mặc dù ta ra giang hồ chưa lâu, nhưng danh tiếng Song Ưng tiêu cục như sấm nổ bên tai, lần này tại sao lại thảm thế?<enter> So với Tiêu cục khác chúng ta đã may mắn ít tổn thất hơn. Đối thủ quá ra tay độc ác, mấy mươi năm qua chưa gặp Thổ phỉ nào mạnh thế như vậy.<enter>"
			..name.."<#>:  Có gì khó nói vậy?<enter> Tiêu cục ta có một người may mắn thoát khỏi, y tên A Ngưu, đang ở trong thành, ngươi hãy đến tìm hắn.<enter>"
			..name.."<#>:  Được.<enter>Mong ngươi sớm tìm ra tên khốn đó, ta thay mặt 30 tiêu cục cám ơn ngươi.<enter>",
			1,"Kết thúc đối thoại/branch_shuangying1")
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	else
		Describe(DescLink_BiaoJuZhuRen.."<#>:  Vận tiêu nhiều năm, hôm nay coi như xong rồi, sớm biết sẽ có ngày này.",1,"Kết thúc đối thoại/no")
	end
end		
-----------------------------------------------------阿牛------------------------------------------------------------------------------
function branch_aniu()
	Uworld1012 = nt_getTask(1012)
	Uworld1055 = nt_getTask(1055)
	local name = GetName()
	if ( Uworld1055 == 40) or ( Uworld1055 == 50 ) then
		if ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) then
			nt_setTask(1055,50)
			Describe(name.."<#>:  A Ngưu, Chủ nhân Tiêu cục bảo ta đến tìm huynh, hỏi thăm tin tức tiêu xa bị cướp.<enter>"
			..DescLink_ANiu.."<#>:  Ngươi là trợ thủ mà cục chủ tìm được à?<enter>"	
			..name.."<#>:  Đúng! <enter>Bằng hữu, ngươi hãy về đi! Cục chủ đã tìm được 3 vị cao thủ, những người này trong quá trình điều tra tung tích đã mất tích một cách bí ẩn<enter>"
			..name.."<#>:  Ta đã nhận lời thì không bao giờ rút lui.<enter>Ngươi khiến ta cảm thấy hâm mộ! Hy vọng ngươi sẽ là người ngoại lệ.<enter>"
			..name.."<#>:  Ta sẽ chứng minh cho huynh thấy bản lĩnh của ta!<enter> Tốt lắm! Đừng nói suông nhé!<enter>"
			..name.."<#>:  Huynh không tin thì ta đi đây!<enter>Bằng hữu! Khoan đi đã! Ta có chuyện muốn nói.<enter>"
			..name.."<#>:  Chuyện gì?<enter>Khôi giáp này tặng cho ngươi! Mong là cục chủ đã không nhìn lầm người!<enter>"
			..name.."<#>:  Đa tạ!<enter>",
			1,"Lấy được áo giáp bạn hãy kiểm tra tỉ mỉ./branch_aniu1")
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	else
		Describe(DescLink_ANiu.."<#>:  Đám người đó thân pháp như tên bắn! Ngươi phải hết sức cẩn thận!",1,"Kết thúc đối thoại/no")
	end
end

----------------------------------------------------------冷枪镖局主人-------------------------------------------------------------------
function branch_lengqiang()
	Uworld1012 = nt_getTask(1012)
	Uworld1055 = nt_getTask(1055)
	local name = GetName()
	if ( Uworld1055 == 60) or ( Uworld1055 == 70 ) then
		if ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) then
			nt_setTask(1055,70)
			Describe(name.."<#>:  Hoắc cục chủ.<enter>"
			..DescLink_BiaoJuZhuRen.."<#>:  Cho dù Các hạ là ai, lão phu đã rửa tay gác kiếm, không màng chuyện giang hồ nữa.<enter>"
			..name.."<#>:  Cả vùng Tây Bắc xuất hiện đạo tặc cướp tiêu xa, phạm nhiều huyết án. Chẳng lẽ ông chỉ biết nhìn thôi ư? <enter> Tiểu tử! Ngươi biết cái gì? Tài nghệ bao nhiêu mà hống hách thế? <enter>"
			..name.."<#>:  Quí Công Tử khỏe không?<enter>Không xong rồi! Đại phu nói nếu không có 50 bộ óc khỉ ở Thục Cương sơn thì ta sẽ phải gặp cảnh người đầu bạc tiễn người đầu xanh.<enter>"
			..name.."<#>:  Vậy được!<enter>",
			1,"Kết thúc đối thoại/branch_lengqiang1")
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	elseif (( Uworld1055 == 80) or ( Uworld1055 == 90 )) and ( Uworld1012 == 20 ) then
		if ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) then
			nt_setTask(1055,90)
			Describe(name.."<#>:  Hoắc cục chủ, óc khỉ ta đã đem về rồi.<enter>"
			..DescLink_BiaoJuZhuRen.."<#>:  Bằng hữu, chúng ta giang thủy tương phùng, ngươi hà tất phải như thế.<enter>"
			..name.."<#>:  Giúp nhau là chuyện thường tình <enter>Được rồi! Lai lịch tên này ta đã xác định rõ. Bọn họ là Hà Hoa Đạo, thường xuất hiện gần Côn Lôn phái. Nhưng xin Các hạ hãy tha cho họ con đường sống. Ta tặng ngươi một viên Bảo thạch tỷ lệ để tỏ chút lòng thành.<enter>",
			1,"Kết thúc đối thoại/branch_lengqiang2")
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	elseif ( Uworld1055 == 110 ) or ( Uworld1055 == 120 ) then
		if ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) then
			nt_setTask(1055,120)
			Describe(name.."<#>:  Hoắc cục chủ, nghĩ tình ông ta không giết bọn họ. Nhưng ta muốn hỏi ông tại sao lại tha cho bọn họ?<enter>"
			..DescLink_BiaoJuZhuRen.."<#>:  Thật ra các cô ấy đều là con nhà gia giáo, Thanh Minh năm đó khi ra ngoài dạo bị tên Tiêu Sư làm nhục. Sau đó các cô được Dị nhân giúp đỡ học được võ công, bọn họ mới bắt đầu cướp tiêu. Thật sự bản tính của họ không xấu.<enter>"
			..name.."<#>:  Thì ra là thế, ai cũng có nỗi khổ riêng, chỉ mong qua lần này bọn họ sẽ rút được kinh nghiệm. Nếu không sẽ có ngày bị người khác giết chết.<enter>Chủ nhân Lãnh Thương Tiêu cục: Chỉ mong như thế.<enter>",
			1,"Kết thúc đối thoại/branch_lengqiang3")
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	else
		Describe(DescLink_BiaoJuZhuRen.."<#>:  Người trong giang hồ sớm đặt cho ngoại hiệu Hoắc Lãnh Thương, nhưng từ khi lập gia thất, ta đã không còn như xưa nữa!",1,"Kết thúc đối thoại/no")
	end
end
---------------------------------------------------龙追舞-----------------------------------------------------------------------------
function branch_longzhuiwu()
	Uworld1057 = nt_getTask(1057)
	local name = GetName()
	if ( Uworld1057 == 80) then
		if ( GetLevel() >= 50 ) and ( GetLevel() <  60 ) then
			Describe(name.."<#>:  Long Truy Vũ, ngươi biết Liễu Nam Vân không.<enter>"
			..DescLink_LongZhuiWu.."<#>:  Hừ! Sao lại không biết! Mười năm trước, chính ta đã khiến hắn tuyệt tử tuyệt tôn.<enter>"
			..name.."<#>:  Món nợ này hôm nay ngươi sẽ phải trả.<enter> Ta ở ngoài thành chờ ngươi.<enter>",
			1,"Kết thúc đối thoại/branch_longzhuiwu1")
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	elseif ( Uworld1057 >= 90 ) then
		Talk(1,"","Đừng giết ta! Ta chỉ là đồ đệ của Long Truy Vũ, giả dạng hắn gạt ngươi mà thôi.")
	else
		Talk(1,"","Đừng có suốt ngày phiền ta.")
	end
end


function branch_jiangyixiao1()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function branch_leqingqiu1()
	AddOwnExp(5000)
	nt_setTask(1054,60)
	Msg2Player("Bạn hứa giúp Lạc Thanh Thu giải quyết món nợ của anh ta.")
end

function branch_leqingqiu2()
	Uworld1012 = nt_getTask(1012)
	AddOwnExp(5000)
	nt_setTask(1012,0)
	nt_setTask(1054,130)
	Msg2Player("Lạc Thanh Thu nói kiếm đang bị (Nhân vật Võ lâm) ở ngoài thành giữ, bảo bạn nên nhanh tay đoạt lấy!")
end

function branch_leqingqiu3()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
	ex_add_zl_level20();
end

function branch_dugun1()
	AddOwnExp(5000)
	nt_setTask(1054,80)
	Msg2Player("Bảo kê sòng bạc bảo bạn chỉ cần tiêu diệt Bang chủ  Lộ Trường Thiên sẽ xóa khoản nợ của Lạc Thanh Thu.")
end

function branch_dugun2()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function branch_shuangying1()
	AddOwnExp(15000)
	nt_setTask(1055,40)
	Msg2Player("Chủ nhân Song Ưng Tiêu cục bảo bạn đi tìm A Ngưu, ông hy vọng bạn có thể giải quyết khó khăn này.")
end

function branch_aniu1()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function branch_lengqiang1()	
	Uworld1012 = nt_getTask(1012)
	AddOwnExp(15000)
	nt_setTask(1012,10)
	nt_setTask(1055,80)
	AddPlayerEvent(3) 
	Msg2Player("Chủ nhân Lãnh Thương Tiêu cục bảo bạn đi Thục Cương Sơn giết 50 con khỉ xám, lấy óc khỉ về trị bệnh cho con ông ta.")
end

function branch_lengqiang2()	
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function branch_lengqiang3()	
	AddOwnExp(15000)
	nt_setTask(1055,130)
	Msg2Player("Chủ nhân Lãnh Thương Tiêu cục cuối cùng đã rõ lai lịch thật sự của Hà Hoa Đạo. Bạn có thể quay về gặp Liễu Nam Vân phục mệnh.")
end

function branch_longzhuiwu1()
	Msg2Player("Long Truy Vũ khinh thường bạn, nói rằng hắn đợi bạn ngoài thành.")
end

function no()
end
