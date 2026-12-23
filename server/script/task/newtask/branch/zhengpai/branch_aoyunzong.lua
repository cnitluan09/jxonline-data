-- 新任务系统正派支线管理npc
-- BYÊºXIAOYANGÊă2004-11-30Êâ

 Include("\\script\\task\\newtask\\newtask_head.lua")
 Include("\\script\\task\\newtask\\branch\\branch_head.lua")
 Include("\\script\\task\\newtask\\branch\\branch_prize.lua")
 Include("\\script\\task\\newtask\\branch\\branch_problem.lua")
 Include("\\script\\task\\newtask\\education_setnpcpos.lua")

function task_aoyunzong()
	local curCamp = nt_getCamp()
	Uworld1000 = nt_getTask(1000)
	Uworld1001 = nt_getTask(1001) --正派主线
	Uworld183 = nt_getTask(183)
	Uworld1050 = nt_getTask(1050) --正派20-30支线
	Uworld1051 = nt_getTask(1051) --正派30-40支线
	Uworld1052 = nt_getTask(1052) --正派40-50支线
	Uworld1053 = nt_getTask(1053) --正派50-60支线
	Uworld1011 = nt_getTask(1011) --正派支线的杀怪任务变量
	Uworld196 = nt_getTask(196) --正派全奖励
	local name = GetName()  
---------------------------------------------------------------教育任务------------------------------------------------------------------------
	if (	Uworld1000 > 0 ) and ( Uworld1000 < 1000 ) then
		if (( Uworld1000 == 300 ) or ( Uworld1000 == 310 )) and ( curCamp == 0 ) then 
			nt_setTask(1000,310) --环节16start
			Talk(3,"Uworld1000_zfz1",name..": Ngũ Gia bảo ta đến, đây là thư của Ngũ Gia!","Ngũ gia? Xem qua thư thì chắc là không sai rồi. Muôn dặm đường xa, bây giờ đã là mùa đông, mau vào nhà uống bình rượu nóng, ăn chân dê nướng, rồi tính tiếp.","Ngươi có thể có thể dạo chơi trong thành, dùng phím Tab mở bản đồ nhỏ để dễ xem! Sau đó hãy đến tìm ta!")
		elseif (( Uworld1000 == 320 ) or ( Uworld1000 == 330 )) and ( curCamp == 0 ) then
			nt_setTask(1000,330) --环节17start
			Talk(2,"Uworld1000_zfz2",name..": Ta đã xem qua rồi..","Vậy được, hãy đi tìm Võ Lâm Truyền Nhân.")
		elseif (( Uworld1000 == 420 ) or ( Uworld1000 == 430 )) and ( curCamp == 0 ) and ( Uworld1001 < 10 ) then
			nt_setTask(1000,430) --环节22start
			Talk(5,"Uworld1000_zfz3","Về rồi à! Đây là túi thư của ngươi! Xem xong ngươi tự biết phải làm gì!",name..":......Thay ta cám ơn Ngũ Gia."," Sau khi hoàn thành nhiệm vụ Chính tuyến hãy quay lại đây tìm ta. Ta có vài nhiệm vụ nhỏ cho ngươi, nếu hoàn thành sẽ có phần thưởng hơn mong đợi. Coi như thay Ngũ Ca giúp đỡ ngươi.",name..": Được! Ta nhớ rồi.","Ngươi vẫn có thể làm nhiệm vụ phe khác, có thể đạt được nhiều điểm kinh nghiệm, nhưng họ vẫn xem ngươi là người ngoài, nên sẽ không tặng ngươi những vật phẩm quí báu. Ngươi có thể đi tìm Long Ngũ trong các thôn trấn hỏi thăm.")
		elseif ( Uworld1000 == 420 ) and ( curCamp == 0 ) and ( Uworld1001 > 10 ) then
			Talk(1,"Uworld1000_finishzhengpai","Ngươi đã bắt đầu tiếp nhận nhiệm vụ các phe, ta không còn gì dạy ngươi. Hãy đi đi.")
		elseif (( Uworld1000 == 430 ) or ( Uworld1000 == 440 )) and ( curCamp == 0 )  and ( HaveCommonItem(6,1,131) == 0 ) and ( Uworld1001 < 10) then 
			Say("Tại sao quay lại? Hay là để quên túi thư ở chỗ ta.",2,"Tuân lệnh!/Uworld1000_zfz4","Không phải! Chỉ là quay lại thăm ông mà thôi!/Uworld1000_no1")
		else
			Talk(1,"","Tìm ta uống rượu? Được thôi, chỗ nào không hiểu nhấn <color=red>F12<color> xem. Nếu ngươi đang làm <color=red>nhiệm vụ Sơ nhập<color>,   không thể tiếp nhận nhiệm vụ khác.")
		end
	else
---------------------------------------------------------------正派支线任务-----------------------------------------------------------------------	
		if (( Uworld1050 == 1000 ) and ( GetBit(GetTask(196),1) ~= 1)) or (( Uworld1051 == 1000 ) and ( GetBit(GetTask(196),2) ~= 1)) or (( Uworld1052 == 1000 ) and ( GetBit(GetTask(196),3) ~= 1)) or  (( Uworld1053 == 1000 ) and ( GetBit(GetTask(196),4) ~= 1)) then
			Describe(DescLink_AoYunZong.."<#>:  Ta rất hài lòng với biểu hiện của ngươi, tặng ngươi món bảo vật này!",1,"Nhận lãnh bảo vật/allprize_zhengpai")
		elseif ( Uworld1053 == 70 ) or ( Uworld1053 == 80 ) then 
			if ( GetLevel() >= 50 ) and ( GetLevel() <  60 ) then 
				nt_setTask(1053,80)
				Describe(DescLink_AoYunZong.."<#>:  Sao? Nhạc Nguyên Soái không phải do người của Lâm Uyên Nhai hại, vậy thì là ai? Chẳng lẽ đằng sau còn có thế lực lớn đang thao túng?.<enter>",1,"Kết thúc đối thoại/Uworld1053_zfz3")
			else 
				Talk(1,"Uworld1000_zfz6","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif ( Uworld1052 == 110 ) or ( Uworld1052 == 120 ) then 
			if ( GetLevel() >= 40 ) and ( GetLevel() <  50 ) then 
				nt_setTask(1052,120)
				Describe(DescLink_AoYunZong.."<#>:  Làm tốt lắm! Ta biết ngươi sẽ không phụ lòng hy vọng của ta.",
				1,"Kết thúc đối thoại/Uworld1052_zfz5")
			else 
				Talk(1,"Uworld1000_zfz6","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end		
		elseif ( Uworld1052 == 80 ) or ( Uworld1052 == 90 ) then 
			if ( GetLevel() >= 40 ) and ( GetLevel() <  50 ) then 
				nt_setTask(1052,90)
				Describe(DescLink_AoYunZong.."<#>:  Quay lại tìm ta có việc à? Lúc này nên ít liên lạc thì hơn.<enter>"
				..name.."<#>:  Vân Tông, ông biết Du Sương Tân đang ở đâu không?.<enter> Hắn đang ở bên ngoài Thành Đô, hắn không phải kẻ xấu, có thể tha cho hắn con đường sống.<enter>",
				1,"Kết thúc đối thoại/Uworld1052_zfz4")
			else 
				Talk(1,"Uworld1000_zfz6","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end			
		elseif (( Uworld1052 == 20 ) or ( Uworld1052 == 30 )) and ( Uworld1011 == 20 ) then --增加了判断是否在宋金pk了一场的变量Uworld1011
			if ( GetLevel() >= 40 ) and ( GetLevel() <  50 ) then 
				nt_setTask(1052,30)
				Describe(DescLink_AoYunZong.."<#>:  Thấy chưa, nhân ngoại hữu nhân, thiên ngoại hữu thiên. Võ Đang cao thủ vô số. Võ học vốn không có cảnh giới.<enter>"
				..name.."<#>:  Thế năm xưa vị nào đoạt được danh hiệu?<enter>Là 1 vị cao nhân của Ngũ Độc giáo.<enter>"
				..name.."<#>:  Ngũ Độc giáo? <enter>Đúng vậy, đáng tiếc sau khi đoạt danh hiệu không lâu người này đã biến mất. Nghe nói sau khi chiến thắng người này quá đắc ý đã hẹn quyết chiến với Độc Cô Kiếm, đó là 1 cuộc chiến kinh thiên động địa nhưng kết quả thì không "
				..name.."<#>:  Trận tỉ thí nhỏ nhưng bên trong lại là bí mật lớn.<enter>Nhiệm vụ tiếp theo rất khó, có thể ngươi cũng sẽ bỏ mạng giống như bao cao thủ trước đây.<enter>"
				..name.."<#>:  Nói đi! Ta không sợ đâu! <enter> Ta muốn ngươi xâm nhập vào tổ chức sát thủ Lâm Uyên Nhai. Năm xưa Nhạc Nguyên Soái bị hại có liên quan đến bọn họ, ta đã thay ngươi điều tra chút ít. Hãy đến Dương Châu tìm Hỗn Hỗn.<enter>"
				..name.."<#>:  Ta đến đó làm sao liên lạc với y?<enter> Ngươi tự báo danh là được. Đừng liên lạc với ta. Ta chờ tin ngươi.<enter>",
				1,"Kết thúc đối thoại/Uworld1052_zfz3")
			else 
				Talk(1,"Uworld1000_zfz6","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end			
		elseif (( Uworld1051 == 170 ) or ( Uworld1051 == 180 )) then
			if ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) then 
				nt_setTask(1051,180)
				Describe(name.."<#>:  Ta đã đem Bảo thạch về.<enter>"
				..DescLink_AoYunZong.."<#>:     Để ta xem......Đây quả nhiên là Khoáng thạch thuộc tính, được lắm. Lần nay ta xem Mộ Dung Bất Ky không thể làm ngơ được. Ông ta chỉ cần 1 viên, viên còn lại ngươi giữ. Ngươi đem áo giáp thuộc tính ẩn, bảo thạch tỷ lệ và Khoáng thạch thuộc tính đ ",
				1,"Kết thúc đối thoại/Uworld1051_zfz5")
			else 
				Talk(1,"Uworld1000_zfz6","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end		
		elseif ( Uworld1051 == 80 ) or ( Uworld1051 == 90 ) and ( Uworld1011 == 20 ) then --增加了判断狼数量已够的变量Uworld1011
			if ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) then 
				nt_setTask(1051,90)
				Describe(DescLink_AoYunZong.."<#>:  Tiêu diệt sói rồi? Tốt! Hãy đem xương sói đến Tương Dương tìm Cung A Ngưu, hắn là thợ săn nổi tiếng ở Phục Ngưu Sơn, lấy xương sói bào chế dược tửu sẽ trị được bệnh của Ngô Lão thái.<enter>",1,"Kết thúc đối thoại/Uworld1051_zfz4")
			else 
				Talk(1,"Uworld1000_zfz6","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif ( Uworld1051 == 60 ) or ( Uworld1051 == 70 ) then
			if ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) then
				nt_setTask(1051,70)
				Describe(DescLink_AoYunZong.."<#>:  ủa? Sao lại quay lại?.<enter>"
				..name.."<#>:  Ta đã đi tìm Hạ Lan Chi, cô ta bảo ta đến gặp Ngô Lão thái. Viên ngọc có thể thất lạc ở đó. Nhưng lúc ta qua Ngô Lão thái mắc bệnh lạ không nói được.<enter>Bệnh lạ? Có chuyện trùng hợp thế sao, vừa đúng lúc ngươi qua hỏi tung tích của viên đá lại mắ "
				..name.."<#>:  Chẳng lẽ trong đó còn có bí mật gì? <enter>Ngạo Vân Tông:......Ta không giấu ngươi nữa. Mộ Dung Bất Ky đã sớm chế tạo một thanh Chủy thủ, nhưng ông ta cứ giấu chuyện này, ta nghi ngờ đó là hung khí thích sát Nhac Phi.<enter>"
				..name.."<#>:  Cái gì!<enter> Cho nên chúng ta nên tìm Bảo thạch thuộc tính, sau đó có thể bắt Mộ Dung Bất Ky nói ra sự thật. Bệnh của Ngô Lão thái đến rất là trùng hợp, phía sau chắc có một bàn tay muốn che đậy tất cả.<enter>"
				..name.."<#>:  Vậy ta phải làm sao? <enter>Mau tìm thuốc giải, nếu không mọi chuyện sẽ thay đổi. Lên Phục Ngưu Sơn đông đánh 50 con Sói xanh, lấy xương sói về, ta sẽ có cách.<enter>",
				1,"Kết thúc đối thoại/Uworld1051_zfz3")
			else 
				Talk(1,"Uworld1000_zfz6","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif ( Uworld1050 == 130 ) or ( Uworld1050 == 140 ) then
			if ( GetLevel() >= 20 ) and ( GetLevel() <  30 ) then
				nt_setTask(1050,140)
				Describe(name.."<#>:  Bạn đã đánh bại tên sát thủ đó, nhưng khi hắn sắp qua đời lại nói mình không phải là kẻ chủ mưu sát hại Nhạc Nguyên Soái.<enter>"
				..DescLink_AoYunZong.."<#>:  Xem ra vấn đề phức tạp hơn bạn tưởng rất nhiều.<enter>",
				1,"Kết thúc đối thoại/Uworld1050_zfz4")	
			else
				Talk(1,"Uworld1000_zfz6","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end							
		elseif ( Uworld1050 == 60 ) or ( Uworld1050 == 70 ) then
			if ( GetLevel() >= 20 ) and ( GetLevel() <  30 ) then
				nt_setTask(1050,70)
				Describe(name.."<#>:  ầy!  Lúc ta đến Si Tăng đã cùng Đệ tử Thiên Long tự xuống núi hành sự.<enter>"
				..DescLink_AoYunZong.."<#>:  Ta phải đi tìm ông ta mới được.<enter>"
				..name.."<#>:  Là ai?<enter> Một người ẩn cư thế ngoại, ta vốn không muốn làm phiền người đó.<enter>"
				..name.."<#>:  Là ai?<enter> Là Tiễn Đầu bạn của ta. Ngươi đi Hoa Sơn phái tìm ông ta đi, ông ta ẩn cư ở đó đã 10 năm rồi, năm xưa y từng nhắc đến Thiên Hoàng Long Khí.<enter>",
				1,"Kết thúc đối thoại/Uworld1050_zfz3")	
			else
				Talk(1,"Uworld1000_zfz6","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif ( GetLevel() >= 20)  then
			Say("Ngươi có muốn góp một phần sức cho Võ lâm? Ta có nhiều nhiệm vụ giao cho ngươi.",3,"Ta muốn làm một vài nhiệm vụ Chính tuyến./Uworld1000_zfz5","Ta muốn làm một vài nhiệm vụ phụ tuyến/Uworld1000_zfz6","Ta mệt mõi rồi! Đừng tìm ta nữa!/Uworld1000_no1")
		else
			Talk(1,"","Tìm ta uống rượu à? Được đó, chỗ nào không hiểu nhấn <color=red>F12<color> xem.")
		end
	end
end

function Uworld1000_zfz1()
	AddOwnExp(1000)
	nt_setTask(1000,320) --环节16end
	Msg2Player("Ngạo Vân Tông bảo bạn vào thành nghỉ ngơi, xong rồi đến tìm ông ta.")	
end

function Uworld1000_zfz2()
	AddOwnExp(1000)
	nt_setTask(1000,340) --环节17end 
	Msg2Player("Ngạo Vân Tông bảo bạn đi tìm Võ Lâm Truyền Nhân.")	
	seteducationnpcpos()
end

function Uworld1000_zfz3()
	AddItem(6,1,131,1,0,0,0)  --增加龙五的包袱
	nt_setTask(183,10)
	AddOwnExp(20000)
	nt_setTask(1000,440) --环节22end
	Msg2Player("Bạn nhận được 1 túi thư, Ngạo Vân Tông bảo bạn mau đi tìm người cần tìm.")	
end

function Uworld1000_zfz4()
	AddItem(6,1,131,1,0,0,0)  --增加龙五的包袱
	nt_setTask(183,10)
	Msg2Player("Bạn nhận được 1 túi thư, Ngạo Vân Tông bảo bạn mau đi tìm người cần tìm.")	
end

function Uworld1000_zfz5() --正派分支的任务选择脚本
	Uworld1000 = nt_getTask(1000)
	Uworld1001 = nt_getTask(1001)
	if ( Uworld1001 < 10 ) and ( Uworld1000 == 0 ) then 
		Talk(1,"","Ngươi hãy đi các Tân Thủ Thôn tìm Long Ngũ. Nhớ giữ kỹ thư của hắn! Nếu mất thư tiến dẫn thì sẽ không ai tin ngươi đâu!")
		Msg2Player("Ngạo Vân Tông bảo bạn vào Tân Thủ Thôn tìm Long Ngũ, Y sẽ giao vài nhiệm vụ cho bạn.")		
	elseif ( Uworld1000 ~= 0 ) and ( Uworld1000 ~= 1000 ) then
		Talk(1,"","Ngươi còn phải làm nhiệm vụ Sơ nhập, Sau đó Long Ngũ sẽ giao nhiệm vụ khác cho ngươi.")
	elseif ( Uworld1001 ~= 0 ) then
		Talk(1,"","Này bằng hữu, chẳng phải ngươi đang làm nhiệm vụ Chính tuyến Chính phái đó sao? Không phải trêu ghẹo ta chứ! Ta là người thật thà, đừng gạt ta! Thật là......")
	else
		Talk(1,"","Nhiệm vụ Chính tuyến là sau khi bạn đạt đến cấp nhất định mới có thể tiếp nhận. Chỉ cần đẳng cấp nhân vật trên 20 là có thể tiếp nhận. Nếu hoàn thành......sẽ có giải thưởng hơn mong đợi.")
	end
end

function Uworld1000_zfz6()
	Uworld1050 = nt_getTask(1050)
	Uworld1051 = nt_getTask(1051)
	Uworld1052 = nt_getTask(1052)
	Uworld1053 = nt_getTask(1053)
	Describe(DescLink_AoYunZong.."<#>:  giang hồ dậy sóng, thế lực Bạch đạo ngày càng ít, không còn đạo nghĩa giang hồ, đã đến lúc ta và ngươi  ra sức rồi.",6,
	"Ta muốn tìm hiểu cách làm nhiệm vụ Phụ tuyến/Uworld1000_zfz7" ,
	"Ta muốn làm nhiệm vụ từ cấp 20 đến 29/Uworld1050_zfz1",
	"Ta muốn làm nhiệm vụ cấp 30 đến 39/Uworld1051_zfz1",
	"Ta muốn làm nhiệm vụ cấp 40 đến 49/Uworld1052_zfz1",
	"Ta muốn làm nhiệm vụ cấp 50 đến 59/Uworld1053_zfz1",
	"Hay là sau này hãy làm!/no")
end

function Uworld1000_zfz7()
	Describe(DescLink_AoYunZong.."<#>:  Nhiệm vụ Phụ tuyến trên cơ bản là nhiệm vụ Chính tuyến, khi đạt đến đẳng cấp nhất định mới có thể tiếp nhận. Ví dụ lúc đẳng cấp bạn là 32, bạn phải tiếp nhận nhiệm vụ Chính tuyến cấp 30 trước, sau đó mới có thể tiếp nhận nhiệm vụ phụ tuyến.Trước khi",1,"Kết thúc đối thoại/no")
end

function Uworld1050_zfz1()
	Uworld1050 = nt_getTask(1050) --正派20-30级之间的支线任务变量
	Uworld1001 = nt_getTask(1001) --正派主线任务变量
	local name = GetName()  
	if ( Uworld1001 >= 20 ) and ( GetLevel() >= 20 ) and ( GetLevel() <  30 ) and (( Uworld1050 == 0 ) or ( Uworld1050 == 10 )) then
		nt_setTask(1050,10)
		Describe(DescLink_AoYunZong.."<#>:  Gần đây giang hồ xuất hiện tin tức về Thiên Hoàng Long Khí, chỉ biết đó là bộ Bảo giáp. Người mặc bộ giáp này sẽ có uy lực tối thượng. Có người bỏ ra một số tiền lớn để chúng ta điều tra lai lịch của Thiên Hoàng Long Khí.<enter>"
		..name.."<#>:  Đắt tiền lắm không? <enter>Là một cái giá mà ngươi không thể ngờ?<enter>"
		..name.."<#>:  Chỉ để tìm tung tích của bộ áo giáp? <enter> Có người nghi ngờ đây là tin giả, ngươi hãy đi điều tra, ta cũng? Muốn biết bộ giáp này như thế nào.<enter>"
		..name.."<#>:  Ông có manh mối nào không? <enter> Đến Thiên Long tự tìm Si Tăng. Tin này có khả năng được truyền từ Vân Nam.<enter>"
		..name.."<#>:  Hiểu rồi.<enter>",1,"Kết thúc đối thoại/Uworld1050_zfz2")
	elseif ( GetLevel() < 20 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của ngươi chưa đạt yêu cầu của nhiệm vụ, đợi đến cấp 20, sau khi tiếp nhận nhiệm vụ Chính tuyến tương ứng mới đến tìm ta.")
	elseif ( GetLevel() >= 30 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá yêu cầu của nhiệm vụ, không thể tiếp nhận nhiệm vụ.")
	elseif ( Uworld1001 < 20 ) then
		Talk(1,"","Xin lỗi! Bạn chưa làm nhiệm vụ Chính tuyến Chính phái tương ứng với đẳng cấp, hãy đến <color=red>Đại Lý<color> tìm Mạc Sầu.")
	else
		Talk(1,"","Làm 1 sát thủ, trước khi hành động cần phải suy tính cho chu đáo! Không phải ai trên giang hồ cũng trở thành sát thủ nổi tiếng")
	end
end

function Uworld1051_zfz1()
	Uworld1051 = nt_getTask(1051) --正派30-40级之间的支线任务变量
	Uworld1001 = nt_getTask(1001) --正派主线任务变量
	local name = GetName()  
	if ( Uworld1001 >= 70 ) and ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) and (( Uworld1051 == 0 ) or ( Uworld1051 == 10 )) then
		nt_setTask(1051,10)
		Describe(DescLink_AoYunZong.."<#>:  Mộ Dung Bất Ky đang ở Lâm An đúc 1 bộ Bảo giáp cho Hoàng thượng, ông ta cần 1 viên khoáng thạch thuộc tính ẩn hệ Kim, bạn đi tìm giúp ông ta.<enter>"
		..name.."<#>:  Món đồ đó ở đâu? <enter> Đến Thành Đô tìm Hạ Lan Chi, cô ta từng là đệ tử của Mộ Dung Bất Ky, cô ta có giữ hai viên Bảo thạch này.<enter>",
		1,"Kết thúc đối thoại/Uworld1051_zfz2")
	elseif ( GetLevel() < 30 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của ngươi chưa đạt yêu cầu của nhiệm vụ, đợi đến cấp 30, sau khi tiếp nhận nhiệm vụ Chính tuyến tương ứng mới đến tìm ta.")
	elseif ( GetLevel() >= 40 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá yêu cầu của nhiệm vụ, không thể tiếp nhận nhiệm vụ.")
	elseif ( Uworld1001 < 70 ) then
		Talk(1,"","Xin lỗi! Bạn chưa làm nhiệm vụ Chính tuyến Chính phái tương ứng với đẳng cấp, hãy đến <color=red>Đại Lý<color> tìm Mạc Sầu.")
	else
		Talk(1,"","Làm 1 sát thủ, trước khi hành động cần phải suy tính cho chu đáo! Không phải ai trên giang hồ cũng trở thành sát thủ nổi tiếng")
	end
end

function Uworld1052_zfz1()
	Uworld1052 = nt_getTask(1052) --正派40-50级之间的支线任务变量
	Uworld1001 = nt_getTask(1001) --正派主线任务变量
	local name = GetName()  
	if ( Uworld1001 >= 140 ) and ( GetLevel() >= 40 ) and ( GetLevel() <  50 ) and (( Uworld1052 == 0 ) or ( Uworld1052 == 10 )) then
		nt_setTask(1052,10)
		Describe(DescLink_AoYunZong.."<#>:  Ta bôn ba giang hồ đã lâu, có lời muốn nói với ngươi.<enter>"
		..name.."<#>:  Là thế nào?<enter>Ngạo Vân Tông: <color=red>Dụng kiếm dụng nhãn, đánh nhanh thắng gọn.<color><enter>"
		..name.."<#>:  Nghĩa là sao? <enter> Lúc đối địch quan sát là quan trọng nhất. Chỉ có quan sát mới phát hiện được điểm yếu của đối thủ, tìm ra cách đánh bại. Đây gọi là 'Dụng kiếm dụng nhãn'. Một khi ra tay tốc độ phải mau để có thể che đậy điểm yếu của mình, không cho địch có cơ hội phản công. Đó gọi là 'đánh nhanh thắng gọn'."
		..name.."<#>:  Những điều đó rất có ích với ngươi.<enter> Chỉ nghe thôi thì không thể thành cao thủ được, ngươi hãy đến tỷ võ trường đánh một trận pk, để cảm nhận thực tế.<enter>",
		1,"Kết thúc đối thoại/Uworld1052_zfz2")
	elseif ( GetLevel() < 40 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của ngươi chưa đạt yêu cầu của nhiệm vụ, đợi đến cấp 40, sau khi tiếp nhận nhiệm vụ Chính tuyến tương ứng mới đến tìm ta.")
	elseif ( GetLevel() >= 50 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá yêu cầu của nhiệm vụ, không thể tiếp nhận nhiệm vụ.")
	elseif ( Uworld1001 < 140 ) then
		Talk(1,"","Xin lỗi! Bạn chưa làm nhiệm vụ Chính tuyến Chính phái tương ứng với đẳng cấp, hãy đến <color=red>Đại Lý<color> tìm Mạc Sầu.")
	else
		Talk(1,"","Làm 1 sát thủ, trước khi hành động cần phải suy tính cho chu đáo! Không phải ai trên giang hồ cũng trở thành sát thủ nổi tiếng")
	end
end

function Uworld1053_zfz1()
	Uworld1053 = nt_getTask(1053) --正派50-60级之间的支线任务变量
	Uworld1001 = nt_getTask(1001) --正派主线任务变量
	local name = GetName()  
	if ( Uworld1001 >= 210 ) and ( GetLevel() >= 50 ) and ( GetLevel() <  60 ) and ( Uworld1053 == 0 )  then
		if ( Uworld1052 == 1000 ) then
			Describe(DescLink_AoYunZong.."<#>:  Đi tìm Hỗn Hỗn đi, không có gì đừng đến tìm ta, tai mắt của Lâm Uyên Nhai ở khắp nơi.",1,"Kết thúc đối thoại/no")
		else
			Describe(DescLink_AoYunZong.."<#>:  Đến tìm Hỗn Hỗn bên ngoài tỷ võ trường tại Dương Châu, cô ta sẽ cho ngươi biết nên làm thế nào.<enter>",1,"Kết thúc đối thoại/no")
		end
	elseif ( GetLevel() < 50 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của ngươi chưa đạt yêu cầu của nhiệm vụ, đợi đến cấp 50, sau khi tiếp nhận nhiệm vụ Chính tuyến tương ứng mới đến tìm ta.")
	elseif ( GetLevel() >= 60 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá yêu cầu của nhiệm vụ, không thể tiếp nhận nhiệm vụ.")
	elseif ( Uworld1001 < 210 ) then
		Talk(1,"","Xin lỗi! Bạn chưa làm nhiệm vụ Chính tuyến Chính phái tương ứng với đẳng cấp, hãy đến <color=red>Đại Lý<color> tìm Mạc Sầu.")
	else
		Talk(1,"","Làm 1 sát thủ, trước khi hành động cần phải suy tính cho chu đáo! Không phải ai trên giang hồ cũng trở thành sát thủ nổi tiếng")
	end
end

function Uworld1050_zfz2()
	AddOwnExp(5000)
	nt_setTask(1050,20)
	Msg2Player("Ngạo Vân Tông bảo bạn đến Thiên Long tự ở Đại Lý tìm Si Tăng hỏi thăm tin tức.")
end

function Uworld1050_zfz3()
	AddOwnExp(5000)
	nt_setTask(1050,80)
	Msg2Player("Ngạo Vân Tông bảo bạn đi Hoa Sơn phái tìm Tiễn Đầu hỏi thăm tin tức.")
end

function Uworld1050_zfz4()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
	ex_add_zp_level20();
end

function Uworld1051_zfz2()
	AddOwnExp(15000)
	nt_setTask(1051,20)
	Msg2Player("Mộ Dung Bất Ky cần 1 viên Bảo thạch thuộc tính ẩn, Ngạo Vân Tông bảo bạn đi Thành Đô tìm Hạ Lan Chi.")
end

function Uworld1051_zfz3()
	Uworld1011 = nt_getTask(1011) --正派支线杀怪变量
	AddOwnExp(15000)
	nt_setTask(1051,80)
	nt_setTask(1011,10) --10为启动参数，传给程序实现判断杀死怪物的数量
	AddPlayerEvent(1)
	Msg2Player("Ngạo Vân Tông cho bạn biết một bí mật, ông nghi ngờ Ngô Lão thái bị kẻ thù hạ độc. Ông ta bảo bạn lên Phục Ngưu Sơn đánh 50 con Sói xanh lấy xương về bào chế thuốc.")
end

function Uworld1051_zfz4()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function Uworld1051_zfz5()
	AddSkillState( 509, 1, 0, 180);
	branchprize()	
	ex_add_zp_level30();
end

function Uworld1052_zfz2()
	Uworld1011 = nt_getTask(1011) --正派支线杀怪变量，设置为10，传参数给程序判断，比武场pk的判断
	AddOwnExp(30000)
	nt_setTask(1011,10)
	nt_setTask(1052,20)
	Msg2Player("Ngạo Vân Tông bảo bạn đến tỷ võ trường đánh 1 trận, bạn cảm thấy thật sự nguy hiểm.")
end

function Uworld1052_zfz3()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function Uworld1052_zfz4()
	AddOwnExp(30000)
	nt_setTask(1052,100)
	Msg2Player("Ngạo Vân Tông cho bạn biết Du Sương Tân có thể đang ở Thành Đô.")
end

function Uworld1052_zfz5()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
	ex_add_zp_level40();
end

function Uworld1053_zfz3()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
	ex_add_zp_level50();
end

function allprize_zhengpai()
	Uworld196 = nt_getTask(196) --正派全奖励
	local i=random(1,1200)
	if ( i >= 1 ) and ( i <= 99) then
		AddEventItem(490)
	elseif ( i >= 100 ) and ( i <= 199) then
		AddEventItem(491)
	elseif ( i >= 200 ) and ( i <= 299) then
		AddEventItem(492)
	elseif ( i >= 300 ) and ( i <= 399) then
		AddEventItem(493)
	elseif ( i >= 400 ) and ( i <= 499) then
		AddEventItem(494)
	elseif ( i >= 500 ) and ( i <= 599) then
		AddEventItem(495)
	elseif ( i >= 600 ) and ( i <= 699) then
		AddEventItem(496)
	elseif ( i >= 700 ) and ( i <= 799) then
		AddEventItem(497)
	elseif ( i >= 800 ) and ( i <= 899) then
		AddEventItem(498)
	elseif ( i >= 900 ) and ( i <= 999) then
		AddEventItem(499)
	elseif ( i >= 1000 ) and ( i <= 1099) then
		AddEventItem(500)
	elseif ( i >= 1100 ) and ( i <= 1200) then
		AddEventItem(501)
	end
	Msg2Player("Chúc mừng bạn nhận được 1 mảnh Tàng Bảo đồ.")
	if ( Uworld1050 == 1000 ) and ( GetBit(GetTask(196),1) ~= 1 ) then
		AddGoldItem(0,179)
		SetTask(196,SetBit(GetTask(196),1,1))
	Msg2Player("Chúc mừng bạn nhận được 1  Kim Phong Trạc Liên Quang")
	elseif ( Uworld1051 == 1000 )  and ( GetBit(GetTask(196),2) ~= 1) then
		AddGoldItem(0,180)
		SetTask(196,SetBit(GetTask(196),2,1))
	Msg2Player("Chúc mừng bạn đạt được 1  Kim Phong Công Cẩn Tam Thán.")
	elseif ( Uworld1052 == 1000 ) and ( GetBit(GetTask(196),3) ~= 1 ) then
		AddGoldItem(0,183)
		SetTask(196,SetBit(GetTask(196),3,1))
	Msg2Player("Chúc mừng bạn nhận được 1  Kim Phong Lan Đình Ngọc")
	elseif ( Uworld1053 == 1000 ) and ( GetBit(GetTask(196),4) ~= 1 ) then
		AddGoldItem(0,185)
		SetTask(196,SetBit(GetTask(196),4,1))
		Msg2Player("Chúc mừng bạn nhận được 1 Kim Phong Đồng Tước Xuân Thâm.")
	end	
	Msg2Player("Bạn đã hoàn thành nhiệm vụ của đẳng cấp này.")
end

function Uworld1000_finishzhengpai()
	Uworld1000 = nt_getTask(1000)
	nt_setTask(1000,1000)
	Msg2Player("Bạn đã hoàn thành nhiệm vụ sơ nhập.")
end

function no()

end

function Uworld1000_no1()
	Talk(1,"","Ngạo Vân Tông: Giang hồ không ngừng dậy sóng, ngươi phải cẩn thận. Sau này có rảnh quay lại đây, ta có vài nhiệm vụ giao cho ngươi.")
end