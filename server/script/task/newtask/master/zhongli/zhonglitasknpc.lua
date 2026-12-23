-------------------------------------------------------------------------
-- FileName		:	zhonglitasknpc.lua
-- Author		:	xiaoyang
-- CreateTime	:	2004-12-28 14:42:00
-- Desc			:	
-------------------------------------------------------------------------

Include("\\script\\task\\newtask\\master\\nexttask.lua")
Include("\\script\\task\\newtask\\master\\master_head.lua")
Include("\\script\\task\\newtask\\master\\newtaskprize.lua")

-----------------------------------傅南冰对话--------------------------------
function funanbing()
	Uworld1002 = nt_getTask(1002)  --中立
	local name = GetName()  
	if ( Uworld1002 == 10 ) or ( Uworld1002 == 20 )then 
		nt_setTask(1002,20)
		Describe(name.."<#>: Ông là "..DescLink_FuNanBin.."?<enter> Không sai.<enter>"
				..name.."<#>: Ngũ Gia phái ta đến, ở đây có thư có bút tích của ông ta. <enter> Ngươi đã từng giết người chưa? <enter>"
				..name.."<#>:......Chưa từng.<enter> Thế ngươi dựa vào cái gì mà vào Lâm Uyên Nhai. Thư tiến cử của Ngũ Ca chắc không đủ. <enter>"
				..name.."<#>: Nói điều kiện của ông xem. <enter> Giết người! Giết một người khó giết. <enter>"
				..name.."<#>: Là ai?<enter> Ninh Tướng Quân.<enter>"
				..name.."<#>: Ninh Tướng Quân là ai? <enter> Đại tướng Nam Tống, thông địch phản quốc, tội không thể tha. <enter>"
				..name.."<#>: Đáng chết! <enter> Hắn gần đây du ngoạn ở La Tiêu Sơn, không biết bao giờ về Doanh trại. Đợi đến hắn về trong quân doanh thì rất khó khăn. Ngươi chỉ có một cơ hội duy nhất này thôi. <enter>"
				..name.."<#>: Được.<enter>",1,"Kết thúc đối thoại/middlefinish1")
	elseif ( Uworld1002 == 40 ) or ( Uworld1002 == 50 ) then
		nt_setTask(1002,50)
		Describe(name.."<#>: Hắn chết rồi. <enter>"..DescLink_FuNanBin.."<#>: Ta biết rồi, ta đã xem thường ngươi. "
				..name.."<#>. <enter>"..name.."<#>: Không sao. <enter> Sau này có việc ta sẽ tìm ngươi. Ngươi hãy đi Lâm An tìm Liễu Nam Vân, y sẽ giao nhiệm vụ cho ngươi. <enter>"
				..name.."<#>: ta biết rồi. <enter>",1,"Kết thúc đối thoại/middlefinish2")
	elseif (( Uworld1002 == 60 ) or ( Uworld1002 == 70 )) and ( GetLevel() >= 30 ) then
		Talk(1,"middletask","Cố gắng lên")
	elseif ( Uworld1002 == 90 ) or ( Uworld1002 == 100 ) then
		nt_setTask(1002,100)
		Describe(name.."<#>: Hắn chết rồi. <enter>"..DescLink_FuNanBin.."<#>: Ta đã giết được Lư Thiện Tượng. <enter>"
				..name.."<#>: Hắn không như ngươi, cho nên hắn chết. <enter> Được, đây là phần thưởng của ngươi, cầm đi. <enter>"
				..name.."<#>: Cám ơn.<enter> Ta đã thấy rõ năng lực. Sơn trại có một kế hoạch lớn, ta hy vọng ngươi tham gia. <enter>"
				..name.."<#>:  là kế hoạch gì? <enter> Hiện vẫn đang thu xếp, đến lúc ta sẽ báo cho ngươi. <enter>"
				..name.."<#>: Ta chỉ hy vọng ngươi không gạt ta. <enter> Có tin gì ta sẽ báo cho ngươi. <enter>"
				..name.."<#>: Được.<enter>",1,"Kết thúc đối thoại/middlefinish3") 
	elseif (( Uworld1002 == 110 ) or ( Uworld1002 == 120 )) and ( GetLevel() >= 40 ) then
		Talk(1,"middletask","Cố gắng lên")
	elseif (( Uworld1002 == 180 ) or ( Uworld1002 == 190 )) and ( GetLevel() >= 50 ) then
		Talk(1,"middletask","Cố gắng lên")
	elseif ( Uworld1002 == 180 ) then
		Talk(1,"no","Làm tốt lắm, giờ hãy tiếp tục luyện công, sau này sẽ tìm ngươi.")
	elseif ( Uworld1002 == 220 ) or ( Uworld1002 == 230 ) then
		nt_setTask(1002,230)
		Describe(DescLink_FuNanBin.."<#>: Thành công rồi?  Ta cũng biết ngươi sẽ thành công.",1,"Kết thúc đối thoại/middlefinish7")
	elseif (( Uworld1002 == 240 ) or ( Uworld1002 == 250 )) and ( GetLevel() >= 60 ) then
		Talk(1,"middletask","Cố gắng lên")
	elseif ( Uworld1002 == 290 ) or ( Uworld1002 == 300 ) then
		nt_setTask(1002,300)
		Describe(DescLink_FuNanBin.."<#>: Thế nào? <enter>"
			..name.."<#>: Mọi thứ ở đây. <enter> Tốt quá! Ta cũng biết ngươi nhất định sẽ thành công. <enter>"
			..name.."<#>:......Long Khí có đủ, có thể thay đổi vận mệnh Thiên hạ sao? <enter> Tại sao lại hỏi vậy? <enter>"
			..name.."<#>: Ta......Lòng ta có chút nghi vấn. <enter> Ta cũng không biết. Ta chỉ nghe qua 'Thập Long Tụ Thủ, Thiên Hạ Khởi Định, Đoạn Kỳ Chúy Cốt, Tân Chủ Xuất Hiện'. <enter> Được! Trong thời gian này có thể ta sẽ không tìm ngươi. Hoa Sơn phái đang có một số vấn đề cần người giúp đỡ, ngươi hãy đến đó đi. Và nhớ quay về tìm Long Ngũ lĩnh thưởng. <enter>",1,"Kết thúc đối thoại/middlefinish9")
	else
		Describe(DescLink_FuNanBin.."<#>: Giang hồ hiểm ác, mười ba huynh đệ giờ chỉ còn mình ta.",1,"Kết thúc đối thoại/no")
	end
end

------------------------------------郦秋水对话----------------------------------
function liqiushui()
	Uworld1002 = nt_getTask(1002)
	local name = GetName()  
	if ( Uworld1002 == 130 ) or ( Uworld1002 == 140 ) then
		nt_setTask(1002,140)
		Describe(DescLink_LiQiuShui.."<#>: Ngươi là ai? Đến Thúy Yên môn với mục đích gì? <enter>"
			..name.."<#>: Ta là người trong hội, Nam Băng bảo ta đến tìm cô. <enter> Hừ! Ta đã nói với họ, không nên tìm những kẻ vô dụng. <enter>"
			..name.."<#>: Ta vốn cũng chẳng thích đồng hành với cô! <enter> A! Không ngờ ngươi cũng có tính cách. <enter>"
			..name.."<#>: Ta sẽ cho cô thấy bản lĩnh của ta! <enter> Nói hay lắm! Khẩu khí cũng không tệ. Kiếm môn có Từ Tự Lực đang giữ 1 bảo vật. Đến đó lấy nó về cho ta. <enter>"
			..name.."<#>: Là cái gì? <enter> 1 bộ áo giáp--Bạch Long Tức. <enter>"
			..name.."<#>: Ông ta ở đâu. <enter> Kinh Hoàng động. <enter>",1,"Kết thúc đối thoại/middlefinish4")
	elseif ( Uworld1002 == 160 ) or ( Uworld1002 == 170 ) then 
		nt_setTask(1002,170)
		Describe(DescLink_LiQiuShui.."<#>: Bạch Long Tức là bảo khí trong truyền thuyết. Hay quá! <enter>"
			..name.."<#>: Bảo Khí? Chẳng lẽ đây là Thiên Hoàng Long Khí. <enter> Ngươi biết Thiên Hoàng Long Khí? <enter>"
			..name.."<#>: Ta nghe thợ rèn nhắc đến. <enter> Thợ rèn? Không ngờ trên đời này người biết chuyện này cũng không ít. Bằng hữu, ta đã xem thường ngươi. <enter>"
			..name.."<#>: Đều vì Lâm Uyên Nhai mà thôi! Về Long Khí, cô biết được bao nhiêu? <enter> Thiên Hoàng Long Khí với bí mật của tổ chức có liên quan, ta chỉ có thể nói với ngươi bấy nhiêu. <enter> Cái này là của ngươi, cầm lấy đi. <enter>",1,"Kết thúc đối thoại/middlefinish5")
	elseif ( Uworld1002 == 180 ) and ( GetLevel() >= 50 ) then
		Talk(1,"","Ngươi mau đi tìm Phó Nam Băng, ông ta có nhiệm vụ quan trọng giao cho ngươi.")
	else 
		Describe(DescLink_LiQiuShui.."<#>: Ta sống làm người của Thúy Yên môn, chết làm quỷ của Thúy Yên môn.",1,"Kết thúc đối thoại/no")
	end
end

------------------------------------寒江独钓叟-------------------------------------
function hanjiangdudiaosou()
	Uworld1002 = nt_getTask(1002)
	local name = GetName()  
	if ( Uworld1002 == 200 ) or ( Uworld1002 == 210 ) then
		nt_setTask(1002,210)
		Describe(DescLink_HanJiangDuDiaoSou.."<#>: Nhất cán nhất lạp nhiệm bình sinh, nhất giang yên ba nhất giang sầu. <enter>"
			..name.."<#>: Hàn Lão tiền bối! Vãn bối vấn an người! <enter> Tìm ta có việc gì? <enter>"
			..name.."<#>: Dương Bang chủ bảo ta đến hỏi ông vài chuyện. <enter>  Chuyện gì?<enter>"
			..name.."<#>:Năm xưa Bảo khí Long Đoạn mất tích tại Thiên Vương Bang, người biết tung tích của nó không. <enter>  Chuyện này đã lâu rồi, trí nhớ của ta ngày càng kém, những chuyện xưa kia ta đã không còn nhớ nữa.<enter>"
			..name.."<#>:Lão Tiền Bối! Bang chủ đã sớm điều tra biết ông đang giữ nó! Ta không muốn làm ông tổn thương. <enter> Ha! Ha! Tiếng đồn về ngươi quả không sai. Long Đoạn đang ở trong tay ta, xem ngươi bản lĩnh ra sao!<enter>"
			..name.."<#>: Xin ông hãy giao ra. <enter> Nhớ năm xưa Chung Dương Nhị Vương tung hoành giang Động Đình hồ, binh hùng tướng mạnh, định thay đổi thế đạo tàn khốc này. Nhưng đến cuối cùng cũng thất bại? Có những chuyện là ý trời, ý trời không thể thay đổi! <enter>"
			..name.."<#>:Lão Tiền Bối! Chuyện sau này để sau này hãy nói. Bây giờ ông giao Long Đoạn ra, ta có thể bảo đảm tính mạng của ông.<enter> Ha ha ha! Ta sống không bao lâu nữa, cái mạng già này thì có đáng gì? <enter>"
			..name.."<#>: Ông.!<enter> Muốn Long Đoạn thì hãy đến đáy Mê cung Động Đình hồ, ta sẽ đợi ở đó!",
			1, "Kết thúc đối thoại/middlefinish6")
	elseif ( Uworld1002 >= 220 ) then
		Describe(name.."<#>: Hàn lão tiền bối xin bảo trọng, ta về sẽ thay ông nói. <enter>"..DescLink_HanJiangDuDiaoSou.."<#>: Không cần đâu! Bạn trẻ hãy nhớ lấy: ngày nào Long Khí có đủ bộ, thiên hạ sẽ đại loạn. <enter>"
			..name.."<#>: Tại hạ nhớ rồi. ", 1, "Kết thúc đối thoại/no")
	else
		Describe(DescLink_HanJiangDuDiaoSou.."<#>:  Độc câu hàn giang, tâm như chính thủy, ung dung tự tại!",1,"Kết thúc đối thoại/no")
	end
end

------------------------------------少林空寂--------------------------------------------
function shaolinkongji()
	Uworld1002 = nt_getTask(1002)
	local name = GetName()  
	if ( Uworld1002 == 260 ) or ( Uworld1002 == 270 ) then
		nt_setTask(1002,270)
		Describe(DescLink_KongJi.."<#>: A Di Đà Phật!  Thí chủ sát khí quá nặng. <enter>"
			..name.."<#>: Suốt ngày chỉ biết chém giết, đương nhiên sát khí nặng rồi! <enter> Tạo nhiều nghiệp ác, Thí chủ ngày sau sẽ bị đày xuống địa ngục A Tỳ,  khổ ải vô biên, quay đầu là bờ. <enter>"
			..name.."<#>: Ta không thể quay lại được nữa. <enter> Chỉ cần bỏ được là có thể quay đầu. <enter>"
			..name.."<#>: Ta gạt được mình, không gạt được vạn dân. <enter> Bồ Tát sẽ phụ hộ cho kể thiện tâm! A Di Đà Phật! <enter>"
			..name.."<#>: Thần Tăng! Đạo bất đồng bất tương vi mưu, xin giao hai bộ Thần khí mà quí tự đang giữ. <enter> Hãy ra cánh rừng ở hậu sơn Thiếu Lâm, Bần Tăng thọ giáo vài chiêu sẽ nói! <enter>",
			1, "Kết thúc đối thoại/middlefinish8")
	elseif ( Uworld1002 >= 290 ) then
		Describe(name.."<#>: Thần Tăng, xin đắc tội. <enter>"..DescLink_KongJi.."<#>:A Di Đà Phật! Thiện ác đều định sẵn, ý trời khó đổi. Thí chủ đi đi, trên đời ắt có nhân quả. <enter>",1,"Kết thúc đối thoại/no")
	else
		Describe(DescLink_KongJi.."<#>: Nhân quả trên đời đã định sẵn. A Di Đà Phật!",1,"Kết thúc đối thoại/no")
	end
end

--------------------------------------------------------------------------------------------

function no()
end

function middlefinish1()
	DelItem(456)
	AddOwnExp(5000)
	nt_setTask(1002,30)
	Msg2Player("Phó Nam Băng bảo bạn lên La Tiêu Sơn đánh bại Ninh Tướng Quân.")
end

function middlefinish2()
	AddOwnExp(5000)

	AddSkillState( 509, 1, 0, 180);
	prize1()
	ex_add_zl_level20();
	Msg2Player("Phó Nam Băng nói sau này sẽ tìm bạn.")
	Talk(1,"middletask","Cố gắng lên")
end

function middlefinish3()
	AddOwnExp(10000)
	AddSkillState( 509, 1, 0, 180);
	prize1()
	ex_add_zl_level30();
	Msg2Player("Phó Nam Băng nói Lâm Uyên Nhai có một kế hoạch lớn, sau này sẽ tìm bạn!")
	Talk(1,"middletask","Cố gắng lên")
end

function middlefinish4()
	AddOwnExp(15000)
	nt_setTask(1002,150)
	Msg2Player("Lệ Thu Thủy bảo đến Kinh Hoàng động đánh bại Từ Tự Lực.")
end

function middlefinish5()
	Uworld1002 = nt_getTask(1002)
	AddOwnExp(20000)
	
	AddSkillState( 509, 1, 0, 180);
	prize1()
	ex_add_zl_level40();
	Msg2Player("Phó Nam Băng giúp bạn tẩy tủy, hiện giờ bạn có thể thay đổi điểm kỹ năng. Nếu bạn không thuộc Phe Trung lập, thì sẽ không được tẩy tủy. Bạn có thể về tìm Phó Nam Băng.")
end

function middlefinish6()
	AddOwnExp(30000)
	nt_setTask(1002,215)
	Msg2Player("Hàn Giang Độc Điếu Tẩu bảo bạn đến Mê cung Động Đình hồ tìm ông ta!")	
end

function middlefinish7()
	AddOwnExp(40000)
	
	AddSkillState( 509, 1, 0, 180);
	prize1()
	ex_add_zl_level50();
	Msg2Player("Phó Nam Băng nói sẽ sau này sẽ tìm bạn.")
	Talk(1,"middletask","Cố gắng lên")
end

function middlefinish8()
	AddOwnExp(50000)
	nt_setTask(1002,280)
	Msg2Player("Không Tịch Thần Tăng bảo đến Hậu sơn Thiếu Lâm Tự tìm ông ta")	
end

function middlefinish9()
	AddOwnExp(40000)
	nt_setTask(1002,310)
	ex_add_zl_level60();
	AddSkillState( 509, 1, 0, 180);
	Msg2Player("Phó Nam Băng nói sẽ đi Hoa Sơn làm chút chuyện, sau này có dịp gặp lại. Bạn quay về tìm Long Ngũ ")	
end
