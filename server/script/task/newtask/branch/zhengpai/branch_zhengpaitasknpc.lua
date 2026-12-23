-- 正派支线任务脚本
-- by xiaoyang(2005\1\4)

Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\branch\\branch_head.lua")
Include("\\script\\task\\newtask\\branch\\branch_prize.lua")
Include("\\script\\task\\newtask\\branch\\branch_problem.lua")

----------------------------------------------------------------------痴僧-----------------------------------------------------------------------
function branch_chiseng()
	Uworld1050 = nt_getTask(1050)
	local name = GetName()  
	if ( Uworld1050 == 20) or ( Uworld1050 == 30 ) then
		if ( GetLevel() >= 20 ) and ( GetLevel() <  30 ) then
			nt_setTask(1050,30)
			Describe(DescLink_ChiSeng.."<#>: Ha ha ha! Vui quá!  Vui quá!<enter>"
			..name.."<#>:......Tên này chắc đầu óc có vấn đề.<enter>Si Tăng: A! Đậu hủ! Thịt chó...<enter>"
			..name.."<#>:  Hòa Thượng làm gì vậy? <enter>A Di Đà Phật! Xin chào Thí chủ.<enter>"
			..name.."<#>:  Ha! Ha!.<enter>Si Tăng: Ta đang tỉnh hay mê?<enter>"
			..name.."<#>:  Thôi đừng giả vờ nữa! Gần đây ở Đại Lý có người bí mật phao tin....<enter>Bần Tăng luôn ở Thiên Long tự niệm kinh bái Phật, làm sao biết có tin đồn nào.<enter>"
			..name.."<#>:  Đại hòa thượng! Ông không thành thật.<enter>Bần tăng 30 năm trước pháp hiệu là Thành thật Hòa Thượng.<enter>"
			..name.."<#>:  Thật không chịu nổi ông! Ta chỉ muốn hỏi về Thiên Hoàng Long Khí.<enter> Thiên Khí gì?<enter>"
			..name.."<#>:  Thiên Hoàng Long Khí.<enter> à! Muốn hỏi thăm tin tức cũng được, nhưng muốn biết tin phải trả công 1 Kỳ phổ <enter>"
			..name.."<#>:  Kỳ phổ gì? <enter>Ngoài Thiên Long tự có vài Tàng Bào Khách, nghe nói bọn chúng vừa mới cướp được 5 quyển kỳ phổ Thiên Tàn Địa Khuyết, ngươi lấy được thì hãy quay lại tìm ta<enter>"
			..name.."<#>:  Được!",
			1,"Kết thúc đối thoại/chiseng1")	
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	elseif ( Uworld1050 == 40 ) or ( Uworld1050 == 50 ) and ( GetItemCount(504) >= 5 ) then
		if ( GetLevel() >= 20 ) and ( GetLevel() <  30 ) then
			nt_setTask(1050,50)
			Describe(DescLink_ChiSeng.."<#>:  Làm xong chưa vậy?<enter>"
			..name.."<#>:  Đây là 5 quyển Kỳ phổ ông cần.<enter>Hay lắm! Bần tăng sẽ cho Thí chủ biết tung tích của Thiên Hoàng Long Khí.<enter>"
			..name.."<#>:  Tốt quá.<enter> Thiên Hoàng Long Khí thật ra chính là Thiên Hoàng Long Khí.<enter>"
			..name.."<#>:  Cái gì?<enter> Thì ra là một nông dân trong thôn giả dạng Si Tăng. Thật ra, thật ra......Người của Thiên Long tự đều đã hạ sơn hóa duyên, sẽ sớm quay lại.<enter>"
			..name.."<#>:  Ngươi hãy nhớ nếu biết quay đầu ta sẽ tha cho.<enter> Ta cứ ngồi ở đây, ngươi có giỏi thì cứ đến thử đi!",
			1,"Kết thúc đối thoại/chiseng2")
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	elseif ( Uworld1050 == 40 ) or ( Uworld1050 == 50 ) and ( GetItemCount(504) < 5 ) then
		Describe(DescLink_ChiSeng.."<#>:  Ngươi chưa lấy đủ Kỳ phổ còn dám đến?<enter>",1,"Kết thúc đối thoại/no")
	else
		Describe(DescLink_ChiSeng.."<#>:  Báu vật trên đời vô số, bảo bối khắp nơi, có gì quý hay không quý.Thiện tai! Thiện tai!",1,"Kết thúc đối thoại/no")
	end
end

----------------------------------------------------------------箭头----------------------------------------------------------------------
function branch_jiantou()
	Uworld1050 = nt_getTask(1050)
	local name = GetName()  
	if ( Uworld1050 == 80 ) or ( Uworld1050 == 90 ) then
		if ( GetLevel() >= 20 ) and ( GetLevel() <  30 ) then
			nt_setTask(1050,90)
			Describe(name.."<#>:  Xin hỏi có phải Tiễn Đầu đại ca không?.<enter>"
			..DescLink_JianTou.."<#>:  Tiễn Đầu, người này đã không còn trên đời.<enter>"
			..name.."<#>:  Ngạo Vân Tông bảo ta đến.<enter> Gần đây ông ta khỏe không?<enter>"
			..name.."<#>:  Ông ta vẫn khỏe, ông ta bảo ta đến hỏi ngài tin tức của Thiên Hoàng Long Khí.<enter> Thiên Hoàng Long Khí? Việc này đã lâu lắm rồi, muốn nói ra phải bắt đầu từ chuyện Nhạc tướng quân bị sát hại<enter>"
			..name.."<#>:  Tại sao Nhạc tướng quân bị hại?<enter> Tiễn Đầu: Năm đó Nhạc tướng quân chống lại giặc Kim, đại phá Thiết Phù Đồ, giết được Chủ tướng nước Kim làm an lòng thiên hạ. Kim Cẩu đương nhiên muốn giết Tướng quân.<enter>"
			..name.."<#>:  Nhưng ta chưa từng nghe qua chuyện Tướng quân bị ám sát.<enter>Chuyện này rất ít người biết.<enter>"
			..name.."<#>:  Vậy Tướng quân bị thích sát như thế nào?<enter> Năm đó có lệnh tiễn triệu Nhạc Phi từ tuyền tuyến trở về. Mọi người đều tưởng là ngài bị ám sát tại Phong Ba đình, kỳ thực đã được các hiệp khách đưa đi ẩn nấp <enter>"
			..name.."<#>:  Cứu thoát? Vậy Tướng quân ở đâu.<enter> Tiễn Đầu: ở Hoa Sơn phái, Tướng quân ẩn cư không lâu đã bị sát hại.<enter>"
			..name.."<#>:  Cái gì!<enter> Bộ áo giáp năm xưa của Tướng quân thần quang chói sáng, mọi người đều nói đó là Thiên Hoàng Long Khí. Nhưng cụ thể thế nào thì ta không rõ, nhưng ngươi có thể đi hỏi một người.<enter>"
			..name.."<#>: Là ai?<enter> Sầm Hùng! Hắn là hộ sĩ bên cạnh Nhạc Tướng quân hiện đang ở Phượng Tường <enter>"
			..name.."<#>:  Cám ơn ông.<enter>Ngươi đi đi! Lần này coi như ta đã trả ơn cứu mạng của Liễu Vân Tông ngày xưa.<enter>",
			1,"Kết thúc đối thoại/jiantou1")
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	else
		Describe(DescLink_JianTou.."<#>:  Hoa Sơn hiểm họa.<enter>",1,"Kết thúc đối thoại/no")
	end
end

----------------------------------------------------------------岑雄---------------------------------------------------------------------------
function branch_cenxiong()
	Uworld1050 = nt_getTask(1050)
	local name = GetName()  
		if ( Uworld1050 == 100 ) or ( Uworld1050 == 110 ) then
			if ( GetLevel() >= 20 ) and ( GetLevel() <  30 ) then
				nt_setTask(1050,110)
				Describe(name.."<#>:  Sầm Hùng đại ca!<enter>"
				..DescLink_CenXiong.."<#>:  Vị Bằng hữu này, Ta không quen! Hai tiếng Đại ca ta không dám nhận.<enter>"
				..name.."<#>:  Tiễn Đầu đại ca bảo ta đến.<enter> Tiễn Đầu? Ông ta dạo này khỏe không?<enter>"
				..name.."<#>:  Cũng tốt. Ông ta sai ta đến tìm huynh.<enter>A! Tìm ta có việc gì?<enter>"
				..name.."<#>:  Năm xưa lúc Nhạc Phi tướng quân Bắc chinh, đã từng mặc bộ giáp này.<enter>Sầm Hùng: Đúng vậy! Phụ thân ta từng nói, Nhạc Gia anh dũng cái thế, khoát lên mình bộ áo giáp đó trông như Thần tiên.<enter>"
				..name.."<#>:  Bộ áo giáp đó là Thiên Hoàng Long Khí?<enter>Đúng vậy!<enter>"
				..name.."<#>:  Vậy bây giờ nó ở đâu?<enter> Mất tích rồi. Từ lúc Nhạc Gia Gia bị thích sát ở Hoa Sơn không ai biết tung tích của bộ giáp này.<enter>"
				..name.."<#>:  Sầm đại ca đã từng điều tra qua chưa?<enter>Đáng tiếc vẫn chưa tìm ra tung tích của Thần binh, nhưng ta đã phát hiện sát thủ năm xưa thích sát Nhạc Gia!<enter>"
				..name.."<#>:  Người này tên gì, hiện đang ở đâu?<enter> Hắn tên Phan Như Long đang ở ngoài thành Phượng Tường.<enter>",
				1,"Kết thúc đối thoại/cenxiong1")
			else
				Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
			end
		else
			Describe(DescLink_CenXiong.."<#>:  Phận trai vì nghiệp nước! Dù có vùi thây nơi sa trường cũng đáng tiếng 'Anh hùng'",1,"Kết thúc đối thoại/no")
		end
end

----------------------------------------------------------------贺兰芝---------------------------------------------------------------------------
function branch_helanzhi()
	Uworld1051 = nt_getTask(1051)
	local name = GetName()  
	if ( Uworld1051 == 20 ) or ( Uworld1051 == 30 ) then
		if ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) then
			nt_setTask(1051,30)
			Describe(name.."<#>:  Chào Hạ tỷ tỷ.<enter>"
			..DescLink_HeLanZhi.."<#>:  Ngươi là...?<enter>"
			..name.."<#>:  Mộ Dung sư phụ bảo ta đến, ông ta hiện ở Lâm An đúc áo giáp, thiếu Khoáng thạch thuộc tính, tỷ từng có 2 viên, cho nên ông ta bảo ta đến thăm cô, nhân tiện xem cô còn giữ Bảo thạch không.<enter>à! Bảo vật của Sư phụ ta ta luôn giữ bên mình Chỉ có điều năm xưa khi ta kết hôn đã bị thất lạc nó.<enter>"
			..name.."<#>:  Ơ, Trùng hợp vậy!.<enter>Hạ Lan Chi: Thế này vậy, ngươi hãy đến Giang Tân thôn gặp Ngô Lão tháiđi.<enter>"
			..name.."<#>: Tốt lắm! <enter> Khoan đã! Ngươi hãy giữ lấy bộ trang bị này! Ngày sau có lúc hữu dụng! <enter>",
			1,"Kết thúc đối thoại/helanzhi1")
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	else
			Describe(DescLink_HeLanZhi.."<#>:  Thời trẻ có nhiều mơ ước, giờ chỉ cần Phu quân ta khỏe mạnh không gì quan trọng bằng.<enter>",1,"Kết thúc đối thoại/no")	
	end
end

----------------------------------------------------------------吴老太太-------------------------------------------------------------------
function branch_wulaotai()
	Uworld1051 = nt_getTask(1051)
	local name = GetName()  
	if ( Uworld1051 == 40 ) or ( Uworld1051 == 50 ) then
		if ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) then
			nt_setTask(1051,50)
			Describe(name.."<#>:  Ngô Lão thái.<enter>"
			..DescLink_WuLaoTai.."<#>:厖<enter>"
			..name.."<#>:  Lão Thái thái?<enter>Ngô Lão thái:......<enter>"
			..name.."<#>:  Lão Thái thái mắc bệnh lạ, không nói chuyện được, hay là quay về tìm Ngạo Vân Tông trước đã.<enter>",
			1,"Kết thúc đối thoại/wulaotai1")
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	elseif ( Uworld1051 == 150 ) or ( Uworld1051 == 160 ) then
		if ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) then
			nt_setTask(1051,160)
			Describe(DescLink_WuLaoTai.."<#>:厖<enter>",
			1,"Lấy dược tửu đưa cho Ngô Lão thái uống/wulaotai2")
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	else
			Describe(DescLink_WuLaoTai.."<#>:  Lão thân đã đến tuổi này, sợ rằng không thể trở lại Kinh thành.<enter>",1,"Kết thúc đối thoại/no")	
	end
end
--------------------------------------------------------------龚阿牛-------------------------------------------------------------------------
function branch_taokan()
	Uworld1051 = nt_getTask(1051)
	local name = GetName()  
	if ( Uworld1051 == 100 ) or ( Uworld1051 == 110 ) then
		if ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) then
			nt_setTask(1051,110)
			Describe(DescLink_TaoKan.."<#>:  Tức thật! Đám chó sói này đúng là muốn lấy mạng người! Đã hại lấy mạng mười huynh đệ rồi.<enter>"
			..name.."<#>:  Ngươi có khó khăn gì?<enter>Ngươi là ai? Tìm ta có việc gì? Ta đang bận không rảnh tiếp ngươi.<enter>"
			..name.."<#>:  Trong tay ta có 1 ít xương sói, xin ông giúp ta bào chế dược tửu.<enter>Không phải ta không làm! Chỉ vì dạo này bọn ác lang trên núi hoành hành dữ quá khiến ta không rảnh tay <enter>"
			..name.."<#>:  Việc này đơn giản, Ta có thể giúp huynh tiêu diệt ác lang.<enter>Cung A Ngưu: Thật tốt quá!Mới xem qua phong thái của ngươi, ta biết ngươi không phải là người thường. Chờ ngươi tiêu diệt ác lang ta sẽ bào chế thuốc.<enter>",
			1,"Kết thúc đối thoại/taokan1")
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	elseif ( Uworld1051 == 130 ) or ( Uworld1051 == 140 ) then
		if ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) then
			nt_setTask(1051,140)
			Describe(name.."<#>:  Cung đại ca, ta đã giúp huynh diệt trừ ác lang.<enter>"
			..DescLink_TaoKan.."<#>:  Tốt quá, dược tửu ở đây, ngươi lấy đi! <enter>",
			1,"Kết thúc đối thoại/taokan2")
		else
			Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
		end
	else
			Describe(DescLink_TaoKan.."<#>:  Quân tử là người biết giúp người khác đúng lúc mà không màng danh lợi!<enter>",1,"Kết thúc đối thoại/no")	
	end
end

----------------------------------------------------------混混---------------------------------------------------------------------------
function branch_hunhun()
	Uworld1052 = nt_getTask(1052)
	Uworld1053 = nt_getTask(1053)
	Uworld1011 = nt_getTask(1011) --正派支线杀怪变量
	Uworld1001 = nt_getTask(1001)
	local name = GetName()  
		if ( Uworld1001 >= 210 ) and ( GetLevel() >= 50 ) and ( GetLevel() <  60 ) and (( Uworld1053 == 0 ) or ( Uworld1053 == 10))  then
				nt_setTask(1053,10)
				Describe(DescLink_HunHun.."<#> Ta cho ngươi biết một bí mật. Đã có người trong tổ chức nghe được chuyện Nhạc Phi bị thích sát. Mối thù giữa Lâm Uyên Nhai và Nhạc Phi ai cũng biết, năm đó bên cạnh Nhạc Phi không ít cao thủ bảo vệ. Ta cũng không biết có phải người của ta giết hắn khô "
				..name.."<#>:  Tại sao ngươi lại nói với ta bí mật này? <enter>Nhiều lời! Ngươi tưởng ta muốn sao? Gần đây người đó đột nhiên mất lên lạc với ta. Nghe nói hắn đã đến chiến trường Tống Kim. Ta không tin hắn chiến đấu vì nước, hay là phiền ngươi đến Chiến trường Tống Kim một chuyến tìm tung tích người này tiện thể lấy 200 điểm tích lũy<enter>",
				1,"Kết thúc đối thoại/hunhun3")
		elseif (( Uworld1053 == 20 ) or ( Uworld1053 == 25 )) and ( Uworld1011 == 20 ) then 
			if ( GetLevel() >= 50 ) and ( GetLevel() <  60 ) then
				nt_setTask(1053,25)
				Describe(DescLink_HunHun.."<#>:  Làm tốt lắm, điểm thưởng đã lấy đủ.",
				1,"Kết thúc đối thoại/hunhun5")
			else
				Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
			end
		elseif ( Uworld1053 == 27 ) or ( Uworld1053 == 30 ) then 
			if ( GetLevel() >= 50 ) and ( GetLevel() <  60 ) then
				nt_setTask(1053,30)
				Describe(DescLink_HunHun.."<#>:  Trả lời ta vài vấn đề liên quan đến Tống Kim. Sẵn sàng chưa?.<enter>",
				2,"Có thể bắt đầu!/branch_songjinproblem","Kết thúc đối thoại/no")
			else
				Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
			end
		elseif ( Uworld1053 == 40 ) or ( Uworld1053 == 50 ) then
			if ( GetLevel() >= 50 ) and ( GetLevel() <  60 ) then
				nt_setTask(1053,50)
				Describe(DescLink_HunHun.."<#>:  Trả lời đúng hết, khá lắm. Gần đây, ta được tin tên đó trốn trong Chiến trường Tống Kim định ám sát chủ tướng hai nước Tống Kim.<enter>"
				..name.."<#>:  Thích sát chủ tướng hai nước?<enter>Không sai, chúng ta không có ấn tượng tốt về Tống triều, với Kim Cẩu cũng vậy! Chỉ cần có tiền là làm! Ngươi đến ngoài thành Lâm An tìm hắn, y tên là Tề Tức Phong, sau đó ta và ngươi cùng hành động. Chuyện này nếu",
				1,"Kết thúc đối thoại/hunhun4")
			else
				Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
			end
		elseif ( Uworld1052 == 40 ) or ( Uworld1052 == 50 ) then
			if ( GetLevel() >= 40 ) and ( GetLevel() <  50 ) then
				nt_setTask(1052,50)
				Describe(name.."<#>:  Chào ông, ta là "
				..name..".<enter>"
				..DescLink_HunHun.."<#>:  Là ngươi ư, tại sao trễ như vậy mới đến? Mọi người đã vào võ trường. Ngươi vào võ trường đánh một trận đi, ta muốn xem thực lực của ngươi.<enter>",
				1,"Kết thúc đối thoại/hunhun1")
			else
				Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
			end
		elseif ( Uworld1052 == 60 ) and ( Uworld1011 == 10 ) then
			if ( GetLevel() >= 40 ) and ( GetLevel() <  50 ) then
				Describe(DescLink_HunHun.."<#>:  Đánh một trận pk cũng không xong còn dám đến gặp ta? Mau đi đánh thắng một trận.<enter>",1,"Kết thúc đối thoại/no")
			else
				Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
			end
		elseif (( Uworld1052 == 60 ) or ( Uworld1052 == 70 )) and ( Uworld1011 == 20 ) then --扬州演武场战胜了一场
			if ( GetLevel() >= 40 ) and ( GetLevel() <  50 ) then
				nt_setTask(1052,70)
				Describe(DescLink_HunHun.."<#>:  Hay lắm! Ngươi quả nhiên rất giỏi.<enter>"
				..name.."<#>:  Quá khen!<enter> Mấy năm nay ta cứ nhức đầu, chuyện làm ăn ở Diễn võ trường vốn rất thuận lợi, tự nhiên xuất hiện tên quái vật đánh trăm trận trăm thắng, làm cho chẳng ai dám đến khiêu chiến. Tên này khiến ta đau đầu quá.<enter>"
				..name.."<#>:  ý ngươi là?<enter>Hỗn Hỗn: ý của ta ngươi hiểu mà.<enter>"
				..name.."<#>:  Hắn ở đâu?<enter> Tên hắn là Du Sương Tân, tên này ẩn nắp rất kỹ. Ta hiện vẫn chưa điều tra ra tung tích hắn. Nếu ngươi có thể tiêu diệt hắn coi như đã lập đại công cho tổ chức.<enter>",
				1,"Kết thúc đối thoại/hunhun2")
			else
				Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá đẳng cấp nhiệm vụ yêu cầu, không thể tiếp nhận nữa! Thật ngại quá! ")
			end
		elseif ( Uworld1052 == 1000 )  then 
			if ( GetLevel() >= 40 ) and ( GetLevel() <  50 ) then
				Describe(DescLink_HunHun.."<#>:  Huynh đệ! Sau này chỉ hy vọng ở ngươi thôi.<enter>",
				1,"Kết thúc đối thoại/no")
			else
				Talk(1,"","Huynh đệ, cố gắng nha.")
			end
	else
			Describe(DescLink_HunHun.."<#>:  Sợ cái gì? Càng sợ càng bị người ta ăn hiếp.<enter>",1,"Kết thúc đối thoại/no")	
		end
end



function chiseng1()
	AddOwnExp(5000)
	nt_setTask(1050,40)
	Msg2Player("Si Tăng bảo bạn tìm 5 quyển Kỳ phổ 'Thiên Tàn Địa Khuyết', Tàng Bảo Khách hiện đang giữ nó.")
end



function chiseng2()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function jiantou1()
	AddOwnExp(5000)
	nt_setTask(1050,100)
	Msg2Player("Tiễn Đầu bảo bạn đến Phượng Tường tìm Sầm Hùng hỏi thăm tin tức.")
end

function cenxiong1()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function helanzhi1()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function wulaotai1()
	AddOwnExp(15000)
	nt_setTask(1051,60)
	Msg2Player("Ngô Lão thái hình như mắc bệnh lạ, bạn quyết định tìm Ngạo Vân Tông thương lượng bước tiếp theo.")
end

function taokan1()
	AddOwnExp(15000)
	nt_setTask(1051,120)
	Msg2Player("Đến Tương Dương tìm Cung A Ngưu. Ông ta đang gặp rắc rối vì ác lang trên Phục Ngưu Sơn, bạn quyết định giúp anh ta giải quyết khó khăn này.")
end

function taokan2()
	AddOwnExp(15000)
	nt_setTask(1051,150)
	Msg2Player("Cung A Ngưu đưa cho bạn dược tửu bào chế từ xương sói, bạn mang đến chỗ Ngô Lão thái")
end

function wulaotai2()
	local name = GetName()  
	Describe(DescLink_WuLaoTai.."<#>:  Ôi......ôi,......Bạn trẻ! Cám ơn dược tửu của ngươi. Ta cũng không biết nói gì hơn.<enter>"
	..name.."<#>:  Lão Thái thái! Năm đó Hạ Lan Chi khi theo chồng có thất lạc 2 viên Bảo thạch. Bà thấy qua chưa? <enter> Thấy qua rồi. Ta luôn giúp Lan Chi giữ nó, đáng tiếc nó chưa bao giờ về đây, bây giờ ngươi đến  rất đúng lúc.<enter>"
	..name.."<#>:  Bà đang giữ à? Thế thì tốt quá. <enter>Ngô Lão thái: Cầm lấy đi, tiểu tử sau này hãy bảo trọng.<enter>",
	1,"Kết thúc đối thoại/wulaotai3")
end

function wulaotai3()
	AddOwnExp(15000)
	nt_setTask(1051,170)
	Msg2Player("Bạn nhận được 1 viên Bảo thạch thuộc tính ẩn. Bạn có thể quay về gặp Ngạo Vân Tông phục mệnh.")
end

function hunhun1()
	Uworld1011 = nt_getTask(1011)
	AddOwnExp(30000)
	nt_setTask(1011,10) --杀怪变量置为10，
	nt_setTask(1052,60)
	Msg2Player("Hỗn Hỗn bảo bạn đến tỷ võ trường đánh thắng một trận.")
end

function hunhun2()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function hunhun3()
	Uworld1011 = nt_getTask(1011)
	AddOwnExp(60000)
	nt_setTask(1011,10) --设置变量为10，记录参加宋金的参数
	nt_setTask(1053,20)
	Msg2Player("Hỗn Hỗn bảo bạn đi Chiến trường Tống Kim, đồng thời phải đạt 200 điểm tích lũy. Xem ra một nhiệm vụ khó khăn đang chờ bạn.")
end

function hunhun4()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function hunhun5()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function no()
end

