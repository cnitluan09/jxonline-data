-- 新任务系统邪派支线管理npc
-- BYÊºXIAOYANGÊă2005-1-17Êâ
 
 Include("\\script\\task\\newtask\\newtask_head.lua")
 Include("\\script\\task\\newtask\\branch\\branch_head.lua")
 Include("\\script\\task\\newtask\\branch\\branch_prize.lua")
 Include("\\script\\task\\newtask\\branch\\branch_problem.lua")
 Include("\\script\\task\\newtask\\education_setnpcpos.lua")
function task_tuobahuaichuan()
--------------------------------------------------------------------教学任务------------------------------------------------------------------
	local curCamp = nt_getCamp()
	Uworld1000 = nt_getTask(1000)   --教学任务变量
	Uworld1003 = nt_getTask(1003)	 --邪派主线任务变量
	Uworld189 = nt_getTask(189)
	Uworld1058 = nt_getTask(1058) --邪派20-30支线
	Uworld1059 = nt_getTask(1059) --邪派30-40支线
	Uworld1060 = nt_getTask(1060) --邪派40-50支线
	Uworld1061 = nt_getTask(1061) --邪派50-60支线
	Uworld1013 = nt_getTask(1013) --邪派支线的杀怪任务变量
	Uworld198 = nt_getTask(198) --邪派全奖励
	local name = GetName()  
	if (	Uworld1000 > 0 ) and ( Uworld1000 < 1000 ) then
		if (( Uworld1000 == 300 ) or ( Uworld1000 == 310 )) and ( curCamp == 2 ) then 
			nt_setTask(1000,310) --环节16start
			Talk(3,"Uworld1000_xfz1",name..": Ngũ Gia bảo ta đến, đây là thư của Ngũ Gia!","Người của Long Ngũ? Hừm! Hắn còn nhớ đến Thác mỗ này sao?","Ngươi có thể có thể dạo chơi trong thành, dùng phím Tab mở bản đồ nhỏ để dễ xem! Sau đó hãy đến tìm ta!")
		elseif (( Uworld1000 == 320 ) or ( Uworld1000 == 330 )) and ( curCamp == 2 ) then
			nt_setTask(1000,330) --环节17start
			Talk(2,"Uworld1000_xfz2",name..": Ta đã xem qua rồi..","Tốt! Bây giờ hãy đi tìm Võ Lâm truyền nhân!")
		elseif (( Uworld1000 == 420 ) or ( Uworld1000 == 430 )) and ( curCamp == 2 ) and ( Uworld1003 < 10 ) then
			nt_setTask(1000,430) --环节22start
			Talk(5,"Uworld1000_xfz3","Về rồi à! Đây là túi thư của ngươi! Xem xong ngươi tự biết phải làm gì!",name..":......Thay ta cám ơn Ngũ Gia.","Hãy tự đi cám ơn! Từ nay về sau mỗi khi hoàn thành nhiệm vụ chính tuyến đều quay về chỗ ta, ta có vài nhiệm vụ nhỏ giao cho ngươi, hoàn thành xong sẽ có những món quà bất ngờ tặng ngươi. Ta quyết không để gã đó xem thường.",name..": Được! Ta nhớ rồi.","Nhiệm vụ phe khác ngươi cũng có thể làm, có thể được không ít điểm kinh nghiệm, chỉ là họ có thành kiến với ngươi, nên có vài món bảo vật không thể đưa ngươi được. Ngươi có thể vào thôn trấn tìm Long Ngũ hỏi thử.")
		elseif ( Uworld1000 == 420 ) and ( curCamp == 2 ) and ( Uworld1003 > 10 ) then
			Talk(1,"Uworld1000_finishxiepai","Ngươi  đã bắt đầu nhận nhiệm vụ các phe, chỗ ta không giữ được ngươi nữa, ngươi đã học được khá  nhiều rồi, hãy tự mình đi  đi!")
		elseif (( Uworld1000 == 430 ) or ( Uworld1000 == 440 )) and ( curCamp == 2 ) and ( HaveCommonItem(6,1,131) == 0 ) and ( Uworld1003 < 10 ) then 
			Say("Tại sao quay lại? Hay là để quên túi thư ở chỗ ta.",2,"Tuân lệnh!/Uworld1000_xfz4","Không phải! Chỉ là quay lại thăm ông mà thôi!/Uworld1000_no3")
		else 
			Talk(1,"","Quyền khuynh Nam Sơn, Chưởng đảo Bắc Hải, ngươi muốn đến Tiêu cục à? Nhắc ngươi một câu, nếu ngươi đang làm <color=red>nhiệm vụ sơ nhập<color>, ngươi sẽ không có cách nào tiếp tục làm nhiệm vụ của những  đẳng cấp khác, hãy làm hết nhiệm vụ sơ nhập đi!")
		end
----------------------------------------------------------------------邪派支线---------------------------------------------------------------	
	else
		if (( Uworld1058 == 1000 ) and ( GetBit(GetTask(198),1) ~= 1)) or (( Uworld1059 == 1000 ) and ( GetBit(GetTask(198),2) ~= 1)) or (( Uworld1060 == 1000 ) and ( GetBit(GetTask(198),3) ~= 1)) or  (( Uworld1061 == 1000 ) and ( GetBit(GetTask(198),4) ~= 1)) then
			Describe(DescLink_TuoBaHuaiChuan.."<#>:  Ta rất hài lòng với biểu hiện của ngươi, tặng ngươi món bảo vật này!",1,"Nhận lãnh bảo vật/allprize_xiepai")
		elseif ( Uworld1061 == 110 ) or ( Uworld1061 == 120 ) then
			if ( GetLevel() >= 50 ) and ( GetLevel() <  60 ) then 
				nt_setTask(1061,120)
				Describe(
				DescLink_TuoBaHuaiChuan.."<#>: Tốt! Thịnh Doãn đã chết! Đại Kim không còn gì phải lo lắng! Làm rất hay! Lúc này, ngươi có thể đi ngao du sơn thủy, lánh xa thế sự nhiễu nhương <enter>",
				1,"Kết thúc đối thoại/Uworld1061_xfz6")
			else 
				Talk(1,"Uworld1000_xfz88","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif ( Uworld1061 == 80 ) or ( Uworld1061 == 90 ) then
			if ( GetLevel() >= 50 ) and ( GetLevel() <  60 ) then 
				nt_setTask(1061,90)
				Describe(
				DescLink_TuoBaHuaiChuan.."<#>: Thật phiền toái<enter>"
				..name.."<#>: Tướng quân! Chuyện gì mà ưu sầu thế?<enter>Tương Dương thành lũy vững vàng, binh hùng tướng mạnh. Thịnh Doãn lại trí dũng song toàn, chiến sự kéo dài càng lâu, quân ta chi viện càng khó. Nếu trời vào đông, càng có nhiều khả năng bất lợi.<enter>"
				..name.."<#>: ý tướng quân là?<enter> Diệt được Sử Thịnh Doãn, Tương Dương không đánh mà thắng!<enter>",
				1,"Kết thúc đối thoại/Uworld1061_xfz5")
			else 
				Talk(1,"Uworld1000_xfz88","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif ( Uworld1061 == 60 ) or ( Uworld1061 ==70 ) then
			if ( GetLevel() >= 50 ) and ( GetLevel() <  60 ) then 
				nt_setTask(1061,70)
				Describe(
				DescLink_TuoBaHuaiChuan.."<#>: Bạn trả lời rất tốt!",1,"Kết thúc đối thoại/Uworld1061_xfz4")
			else 
				Talk(1,"Uworld1000_xfz88","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif ( Uworld1061 == 40 ) or ( Uworld1061 == 50 ) then
			if ( GetLevel() >= 50 ) and ( GetLevel() <  60 ) then 
				nt_setTask(1061,50)
				Describe(
				DescLink_TuoBaHuaiChuan.."<#>: Ngươi đã sẵn sàng chưa?",2,"Bắt đầu thôi!/branch_songjinproblem","Để ta suy nghĩ lại!/no")
			else 
				Talk(1,"Uworld1000_xfz88","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif (( Uworld1061 == 20 ) or ( Uworld1061 == 30 )) and ( Uworld1013 == 20 ) then
			if ( GetLevel() >= 50 ) and ( GetLevel() <  60 ) then 
				nt_setTask(1061,30)
				Describe(
				name.."<#>: Tướng quân! Điểm tích lũy Tại hạ đã lấy nhiều rồi!<enter>"
				..DescLink_TuoBaHuaiChuan.."<#>: Khà khà! Quả nhiên lợi hại! Hoàng Thượng đang muốn gặp ngươi để hỏi về kiến thức quân sự! Ta thử hỏi ngươi trước!<enter>",
				1,"Kết thúc đối thoại/Uworld1061_xfz3")
			else 
				Talk(1,"Uworld1000_xfz88","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif ( Uworld1060 == 110 ) or ( Uworld1060 == 120 )then
			if ( GetLevel() >= 40 ) and ( GetLevel() <  50 ) then 
				nt_setTask(1060,120)
				Describe(
				DescLink_TuoBaHuaiChuan.."<#>: Trên đời này e rằng không còn chuyện gì có thể cản bước chân ngươi!",
				1,"Kết thúc đối thoại/Uworld1060_xfz5")
			else 
				Talk(1,"Uworld1000_xfz88","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif (( Uworld1060 == 80 ) or ( Uworld1060 == 90 )) and ( Uworld1013 == 20 ) then
			if ( GetLevel() >= 40 ) and ( GetLevel() <  50 ) then 
				nt_setTask(1060,90)
				Describe(
				DescLink_TuoBaHuaiChuan.."<#>:Ha ha! Giỏi lắm! Quả nhiên ta không nhìn lầm người! <enter>"
				..name.."<#>: Chỉ thắng một trận nào có đáng gì!<enter>Ngươi có biết có bọn Nam Tống hoang mang thế nào chưa!?<enter>"
				..name.."<#>:Không biết.<enter>Chiến tranh gần kề, lòng người hoảng loạn, đưa ngươi ra nơi đầu sóng ngọn gió, lòng ta cảm thấy áy náy!<enter>"
				..name.."<#>: Là tại hạ muốn xả thân vì nước.<enter>Tốt! Người đề nghị mở Lôi Đài không ai khác hơn là Đại hào Nguyễn Minh Viễn, hắn vốn là đệ tử tục gia Thiếu Lâm tự. Khi hắn ra ngoài thành Tương Dương là cơ hội tốt để tiêu diệt. Nếu giết được hắn sẽ hạ thấp ý chí đấu tranh của quân dân Tống Quốc. Ta đã suy tính kỹ, chỉ có ngươi mói có thể đảm nhận trọng trách này.<enter>",
				1,"Kết thúc đối thoại/Uworld1060_xfz4")
			else 
				Talk(1,"Uworld1000_xfz88","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif ( Uworld1060 == 60 ) or ( Uworld1060 == 70 ) then
			if ( GetLevel() >= 40 ) and ( GetLevel() <  50 ) then 
				nt_setTask(1060,70)
				Describe(name.."<#>: Tướng quân, tại hạ đích thân tham gia 1 trận lôi đài! Thật nguy hiểm! May mà tại hạ chiến thắng!<enter>"
				..DescLink_TuoBaHuaiChuan.."<#>: Thật không? Vậy danh hiệu  Thiên hạ võ dũng của Đại Kim ta để ở đâu? Hãy đánh thắng một trận cho ta, quyết phải giành chiến thắng để mọi người biết rằng thiên hạ này là của ai!<enter>",
				1,"Kết thúc đối thoại/Uworld1060_xfz3")
			else 
				Talk(1,"Uworld1000_xfz88","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif ( Uworld1059 == 110 ) or ( Uworld1059 == 120 ) then
			if ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) then 
				nt_setTask(1059,120)
				Describe(
				DescLink_TuoBaHuaiChuan.."<#>: Người đã bắt được rồi, giỏi lắm! Ngươi đã lặp được đại công, ta sẽ tưởng thưởng xứng đáng!<enter>",
				1,"Kết thúc đối thoại/Uworld1059_xfz5")
			else 
				Talk(1,"Uworld1000_xfz88","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif ( Uworld1059 == 60 ) or ( Uworld1059 == 70 ) then
			if ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) then 
				nt_setTask(1059,70)
				Describe(
				name.."<#>: Thác Bạt Tướng quân, quả không ngoài dự đoán! Thi Nghi Sinh đang có âm mưu làm nội gián!<enter>"
				..DescLink_TuoBaHuaiChuan.."<#>: Đồ phản quốc!<enter>"
				..name.."<#>: Tướng quân giận dữ.<enter>Cócách  rồi! Ngươi đi Lâm An một chuyến, bí mật bắt hắn về đây cho ta xử lý.<enter>"
				..name.."<#>:Tuân lệnh.<enter>Lâm An thủ thành nghiêm ngặt, không phải như những nơi ngươi đã từng đi qua, lần hành động này e rằng sẽ gặp khó khăn không ít!<enter>"
				..name.."<#>: Khó khăn thử lòng người, không thành công cũng thành nhân.<enter>Chuyện này thành bại không quan trọng. Ta đã cài sẵn mật thám ở Lâm An, hãy đi Tửu điếm tìm Túy Hán! Kẻ này ngày ngày đắm chìm men rượu, nhưng không ai ngờ rằng hắn là người của ta.<enter>",
				1,"Kết thúc đối thoại/Uworld1059_xfz4")
			else 
				Talk(1,"Uworld1000_xfz88","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif (( Uworld1059 == 20 ) or ( Uworld1059 == 30 )) and ( Uworld1013 == 20 ) then
			if ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) then 
				nt_setTask(1059,30)
				Describe(name.."<#>: Yêu cầu của Tướng quân, tại hạ làm được nhưng còn có chút nghi hoặc, xin giải đáp cặn kẽ!<enter>"
				..DescLink_TuoBaHuaiChuan.."<#>:Ha ha ha! Doanh Thiên Hộ chính là ta đây!<enter>"
				..name.."<#>: Các hạ xứng đáng là một Tướng quân.<enter>Nếu muốn được như ta hiện giờ đối với ngươi mà nói dễ như trở bàn tay, chỉ cần làm tốt chuyện ta giao, ta nhất định tiến cử ngươi với Hoàng thượng!<enter>"
				..name.."<#>: Làm tốt lắm!.<enter>Hiện ta có một nhiệm vụ trọng đại giao cho ngươi, khắp phương bắc chỉ có 5 người này biết được chuyện này.<enter>"
				..name.."<#>: Là chuyện gì?<enter>Theo tin thám báo, gần đây Sứ giả Thi Nghi Sinh do Đại Kim phái tới Nam Tống có nhiều hành động khả nghi, khả năng có mưu đồ phản quốc, hắn biết quá nhiều điều cơ mật của Đại Kim ta. Hãy đi Tương Dương tìm  Lưu Uẩn Cổ bàn cách thủ ti"
				..name.."<#>: Được! Ngày mai ta hành động. <enter>Không! Lập tức hành động, tình hình dầu sôi lửa bỏng, tất cả trông chờ vào ngươi!<enter>",
				1,"Kết thúc đối thoại/Uworld1059_xfz3")
			else 
				Talk(1,"Uworld1000_xfz88","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif ( Uworld1058 == 90 ) or ( Uworld1058 == 100 ) then
			if ( GetLevel() >= 20 ) and ( GetLevel() <  30 ) then 
				nt_setTask(1058,100)
				Describe(DescLink_TuoBaHuaiChuan.."<#>:Có kẻ giả dạng Thẩm Phong? Ta cần phải đi xem thực hư, tạm thời nhiệm vụ của ngươi đã hoàn thành!<enter>",1,"Kết thúc đối thoại/Uworld1058_xfz4")
			else 
				Talk(1,"Uworld1000_xfz88","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end																																			
		elseif (( Uworld1058 == 20 ) or ( Uworld1058 == 30 ))  and ( Uworld1013 == 20 ) then 
			if ( GetLevel() >= 20 ) and ( GetLevel() <  30 ) then 
				nt_setTask(1058,30)
				Describe(DescLink_TuoBaHuaiChuan.."<#>: Ngươi thật lợi hại! Xứng danh nam tử Đại Kim!<enter>Với tài năng như ngươi, ta sẽ giao phó cho ngươi một chuyện trọng đại.<enter>"
				..name.."<#>: Xin tiên sinh cứ nói.<enter>Ngươi đã đi Ba Thục, chắc không còn lạ gì với Thành Đô. Mau mang lệnh bài của ta xâm nhập Thành Đô tìm Trâu Trường Cửu, là mật thám do Đại Kim ta phái tới. Tìm được hắn, lập tức cầm vài món đồ ra khỏi thành, chậm trễ e rằng kh",
				1,"Kết thúc đối thoại/Uworld1058_xfz3")
			else 
				Talk(1,"Uworld1000_xfz88","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!");
			end
		elseif ( GetLevel() >= 20) then
			Say("Muốn tìm một công việc vừa ý à? Chuyện nhỏ thôi mà!",3,"Tại hạ muốn làm nhiệm vụ chính tuyến Tà phái trước!/Uworld1000_xfz8","Tại hạ muốn nhận nhiệm vụ phụ tuyến Tà phái!/Uworld1000_xfz88","Kẻ như ngươi ai mà không biết, ai thèm màng tới nhiệm vụ của ngươi?/Uworld1000_no3")
		else
			Talk(1,"","Làm gì đó? Mau đi đi! Ta không có thời gian mà để mắt tới ngươi! Có điều gì chưa hiểu, ấn phím <color=red>F12<color>để xem.")
		end
	end
end



function Uworld1000_xfz8()
	Uworld1000 = nt_getTask(1000)
	Uworld1003 = nt_getTask(1003)
	if ( Uworld1003 < 10 ) and ( Uworld1000 == 0 ) then 
		Talk(1,"","Hãy đến Tân Thủ thôn tìm Long Ngũ ")
		Msg2Player("Ngạo Vân Tông bảo bạn vào Tân Thủ Thôn tìm Long Ngũ, Y sẽ giao vài nhiệm vụ cho bạn.")		
	elseif ( Uworld1000 ~= 0 ) and ( Uworld1000 ~= 1000 ) then
		Talk(1,"","Ngươi vẫn còn làm nhiệm vụ sơ nhập, làm xong đi! Long Ngũ sẽ giao cho ngươi nhiệm vụ khác, đừng nóng vội!")
	elseif ( Uworld1003 ~= 0 ) then
		Talk(1,"","Này bằng hữu, chẳng phải ngươi đang làm nhiệm vụ Tà phái chính tuyến đó sao? Không phải trêu ghẹo ta chứ! Ta là người thật thà, đừng gạt ta! Thật là.")
	else
		Talk(1,"","Nhiệm vụ Chính tuyến là sau khi bạn đạt đến cấp nhất định mới có thể tiếp nhận. Chỉ cần đẳng cấp nhân vật trên 20 là có thể tiếp nhận. Nếu hoàn thành......sẽ có giải thưởng hơn mong đợi.")
	end
end

function Uworld1000_xfz88()
	Uworld1058 = nt_getTask(1058)
	Uworld1059 = nt_getTask(1059)
	Uworld1060 = nt_getTask(1060)
	Uworld1061 = nt_getTask(1061)
	Describe(DescLink_TuoBaHuaiChuan.."<#>: Đời người có mấy ai an phận mà được giàu có? Nghĩ kỹ đi, hãy theo ta hành sự!",6,
	"Ta muốn tìm hiểu cách làm nhiệm vụ Phụ tuyến/Uworld1000_xfz7" ,
	"Ta muốn làm nhiệm vụ từ cấp 20 đến 29/Uworld1058_xfz1",
	"Ta muốn làm nhiệm vụ cấp 30 đến 39/Uworld1059_xfz1",
	"Ta muốn làm nhiệm vụ cấp 40 đến 49/Uworld1060_xfz1",
	"Ta muốn làm nhiệm vụ cấp 50 đến 59/Uworld1061_xfz1",
	"Hay là sau này hãy làm!/no")
end

function Uworld1000_xfz7()
	Describe(DescLink_TuoBaHuaiChuan.."<#>:  Nhiệm vụ Phụ tuyến trên cơ bản là nhiệm vụ Chính tuyến, khi đạt đến đẳng cấp nhất định mới có thể tiếp nhận. Ví dụ lúc đẳng cấp bạn là 32, bạn phải tiếp nhận nhiệm vụ Chính tuyến cấp 30 trước, sau đó mới có thể tiếp nhận nhiệm vụ phụ tuyến.Trước khi",1,"Kết thúc đối thoại/no")
end

function Uworld1058_xfz1()
	Uworld1058 = nt_getTask(1058) --邪派20-30级之间的支线任务变量
	Uworld1003 = nt_getTask(1003) --邪派主线任务变量
	local name = GetName()  
	if ( Uworld1003 >= 20 ) and ( GetLevel() >= 20 ) and ( GetLevel() <  30 ) and (( Uworld1058 == 0 ) or ( Uworld1058 == 10 )) then
		nt_setTask(1058,10) 
		Describe(
		DescLink_TuoBaHuaiChuan.."<#>:  Võ Lâm Nhân sĩ Trung Nguyên luôn xem thường Đại Kim, cho rằng chúng ta không đủ sức chiến thắng.<enter>"
		..name.."<#>:  Nếu không phải nội bộ Tống triều chia rẽ, chúng ta muốn thắng không phải là chuyện dễ.<enter> Tống triều vẫn còn nhiều tướng giỏi, cho nên chúng ta chưa yên tâm được. Muốn hưởng phước e rằng phải chờ sau khi đoạt được sơn hà của Đại Tống.<enter>"
		..name.."<#>:  Ta vẫn còn trẻ, Thác Bạt tiên sinh có gì xin chỉ giáo.<enter>Đại Kim sắp triển khai quân với quy mô lớn, ta muốn ngươi giỏi hơn nữa, hay là đi Đường Môn một chuyến, đánh bại 50 con Hắc Diệp Hầu.<enter>",
		1,"Kết thúc đối thoại/Uworld1058_xfz2")
	elseif ( GetLevel() < 20 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của ngươi chưa đạt yêu cầu của nhiệm vụ, đợi đến cấp 20, sau khi tiếp nhận nhiệm vụ Chính tuyến tương ứng mới đến tìm ta.")
	elseif ( GetLevel() >= 30 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá yêu cầu của nhiệm vụ, không thể tiếp nhận nhiệm vụ.")
	elseif ( Uworld1003 < 20 ) then
		Talk(1,"","Xin lỗi! Bạn chưa làm  nhiệm vụ Chính tuyến Tà phái tương ứng với đẳng cấp, hãy đến <color=red>Chu Tiên Trấn<color> tìm Vân Nhi")
	else
		Talk(1,"","Vận mệnh đất nước nằm trong tay chúng ta, chỉ cần ngươi một lòng phụng sự ")
	end
end

function Uworld1058_xfz2()
	Uworld1013 = nt_getTask(1013)
	AddOwnExp(5000)
	nt_setTask(1058,20)
	nt_setTask(1013,10)
	AddPlayerEvent(4) 
	Msg2Player("Thác Bạt Hoài Xuyên bảo bạn đi Đường Môn Thành Đô đánh 50 con Hắc Diệp Hầu.")
end

function Uworld1058_xfz3()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function Uworld1058_xfz4()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
	ex_add_xp_level20();
end

function Uworld1059_xfz1()
	Uworld1059 = nt_getTask(1059) --邪派30-40级之间的支线任务变量
	Uworld1003 = nt_getTask(1003) --邪派主线任务变量
	local name = GetName()  
	if ( Uworld1003 >= 110 ) and ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) and (( Uworld1059 == 0 ) or ( Uworld1059 == 10 )) then
		nt_setTask(1059,10) 
		Describe(
		name.."<#>:  Thác Bạt tiên sinh, cuối cùng là chuyện gì vậy, ta từ chỗ Trâu Trường Cửu lấy được Mật tịch da dê,   hắn bảo ta đi Dương Châu tìm Thẩm Phong, trên đường đến đó bị Binh sĩ Nam Tống ám toán.<enter>"
		..DescLink_TuoBaHuaiChuan.."<#>:  Ơ? Thẩm Phong đã để ngươi phát hiện, hắn ta sao lại bất cẩn thế. Tốt chuyện này nói ra dài dòng lắm cũng không thể để người khác biết, ngươi phải đi Vũ Di Sơn đánh 50 con Sói vàng, nếu không ngươi không đáng được ta giao cho nhiệm vụ.<enter>",
		1,"Kết thúc đối thoại/Uworld1059_xfz2")
	elseif ( GetLevel() < 30 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của ngươi chưa đạt yêu cầu của nhiệm vụ, đợi đến cấp 30, sau khi tiếp nhận nhiệm vụ Chính tuyến tương ứng mới đến tìm ta.")
	elseif ( GetLevel() >= 40 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá yêu cầu của nhiệm vụ, không thể tiếp nhận nhiệm vụ.")
	elseif ( Uworld1003 < 100 ) then
		Talk(1,"","Xin lỗi! Bạn chưa làm  nhiệm vụ Chính tuyến Tà phái tương ứng với đẳng cấp, hãy đến <color=red>Chu Tiên Trấn<color> tìm Vân Nhi")
	else
		Talk(1,"","Vận mệnh đất nước nằm trong tay chúng ta, chỉ cần ngươi một lòng phụng sự ")
	end
end

function Uworld1059_xfz2()
	Uworld1013 = nt_getTask(1013)
	AddOwnExp(15000)
	nt_setTask(1059,20)
	nt_setTask(1013,10)
	AddPlayerEvent(5) 
	Msg2Player("Thác Bạt Hoài Xuyên bảo bạn đi Vũ Di Sơn đánh 10 con Sói vàng.")
end

function Uworld1059_xfz3()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function Uworld1059_xfz4()
	AddOwnExp(15000)
	nt_setTask(1059,80) 
	Msg2Player("Thác Bạt Hoài Xuyên bảo bạn đi Lâm An tìm tên Mật thám ẩn nấp đã lâu, người này thường giả dạng say xỉn bên tửu lầu.")	
end

function Uworld1059_xfz5()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
	ex_add_xp_level30();
end

function Uworld1060_xfz1()
	Uworld1060 = nt_getTask(1060) --邪派40-50级之间的支线任务变量
	Uworld1003 = nt_getTask(1003) --邪派主线任务变量
	if ( Uworld1003 >= 210 ) and ( GetLevel() >= 40 ) and ( GetLevel() <  50 ) and (( Uworld1060 == 0 ) or ( Uworld1060 == 10 )) then
		nt_setTask(1060,10) 
		Describe(
		DescLink_TuoBaHuaiChuan.."<#>:  Nghe nói gần đây Nam Tống tổ chức thi đấu lôi đài, được biết có nhiều cao thủ ẩn cư đã lâu nay lại xuất hiện, bên trong đó chắc có ẩn tình, ngươi đi Tương Dương tìm Lưu Uẩn Cổ hỏi thăm tình hình.<enter>",
		1,"Kết thúc đối thoại/Uworld1060_xfz2")
	elseif ( GetLevel() < 40 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của ngươi chưa đạt yêu cầu của nhiệm vụ, đợi đến cấp 40, sau khi tiếp nhận nhiệm vụ Chính tuyến tương ứng mới đến tìm ta.")
	elseif ( GetLevel() >= 50 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá yêu cầu của nhiệm vụ, không thể tiếp nhận nhiệm vụ.")
	elseif ( Uworld1003 < 200 ) then
		Talk(1,"","Xin lỗi! Bạn chưa làm  nhiệm vụ Chính tuyến Tà phái tương ứng với đẳng cấp, hãy đến <color=red>Chu Tiên Trấn<color> tìm Vân Nhi")
	else
		Talk(1,"","Vận mệnh đất nước nằm trong tay chúng ta, chỉ cần ngươi một lòng phụng sự ")
	end
end

function Uworld1060_xfz2()
	AddOwnExp(30000)
	nt_setTask(1060,20) 
	Msg2Player("Thác Bạt Hoài Xuyên bảo bạn đi tìm Lưu Uẩn Cổ điều tra tình hình Tống triều Diễn võ trường.")	
end

function Uworld1060_xfz3()
	Uworld1013 = nt_getTask(1013)
	AddOwnExp(30000)
	nt_setTask(1013,10)
	nt_setTask(1060,80) 
	Msg2Player("Thác Bạt Hoài Xuyên bảo bạn đi Diễn võ trường đánh một trận vì uy danh của Đại Kim.")	
end

function Uworld1060_xfz4()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function Uworld1060_xfz5()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
	ex_add_xp_level40();
end

function Uworld1061_xfz1()
	Uworld1061 = nt_getTask(1061) --邪派50-60级之间的支线任务变量
	Uworld1003 = nt_getTask(1003) --邪派主线任务变量
	local name = GetName()  
	if ( Uworld1003 >= 300 ) and ( GetLevel() >= 50 ) and ( GetLevel() <  60 ) and (( Uworld1061 == 0 ) or ( Uworld1061 == 10 )) then
		nt_setTask(1061,10) 
		Describe(
		DescLink_TuoBaHuaiChuan.."<#>:  Ta không biết còn gì có thể làm khó ngươi được.<enter>"
		..name.."<#>:  Ông quá đề cao ta rồi.<enter> Ta đương nhiên giữ lời hứa năm xưa, Hoàn Nhan Khánh Hy đã vào triều tâu với Hoàng Thượng phong ngươi làm Bình Nam Quân Đô Thái Hiệu Uý.<enter>"
		..name.."<#>:  Tạ chủ long ân.<enter>Với công lao mà ngươi lập được bao nhiêu đây có là gì. Khánh Hy đại nhân chuẩn bị vào triều bẩm Hoàng Thượng phong ngươi làm Quả Nghị Đô Uý. Nhưng vì ngươi chưa lập công e rằng mọi người bàn tán. Hãy đến chiến trường Tống Kim đánh một trận, lấy 200 điểm tích lũy, cho mọi người biết bản lĩnh của ngươi.<enter>",
		1,"Kết thúc đối thoại/Uworld1061_xfz2")
	elseif ( GetLevel() < 50 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của ngươi chưa đạt yêu cầu của nhiệm vụ, đợi đến cấp 50, sau khi tiếp nhận nhiệm vụ Chính tuyến tương ứng mới đến tìm ta.")
	elseif ( GetLevel() >= 60 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá yêu cầu của nhiệm vụ, không thể tiếp nhận nhiệm vụ.")
	elseif ( Uworld1003 < 300 ) then
		Talk(1,"","Xin lỗi! Bạn chưa làm  nhiệm vụ Chính tuyến Tà phái tương ứng với đẳng cấp, hãy đến <color=red>Chu Tiên Trấn<color> tìm Vân Nhi")
	else
		Talk(1,"","Vận mệnh đất nước nằm trong tay chúng ta, chỉ cần ngươi một lòng phụng sự ")
	end
end

function Uworld1061_xfz2()
	Uworld1013 = nt_getTask(1013)
	AddOwnExp(60000)
	nt_setTask(1013,10)
	nt_setTask(1061,20)  
	Msg2Player("Thác Bạt Hoài Xuyên đã tiến cử bạn làm Quả Nghị Đô Uý, nhưng bạn còn thiếu công lao, bảo bạn tham gia đại chiến Tống Kim, đạt 200 điểm tích lũy.")	
end

function Uworld1061_xfz3()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function Uworld1061_xfz4()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function Uworld1061_xfz5()
	AddOwnExp(30000)
	nt_setTask(1061,100)  
	Msg2Player("Quân Đại Kim Nam hạ, Tương Dương lâm nguy, bạn phụng mệnh đi giết Sử Thịnh Doãn.")	
end

function Uworld1061_xfz6()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
	ex_add_xp_level50();
end

function Uworld1000_xfz1()
	AddOwnExp(1000)
	nt_setTask(1000,320) --环节16end 
	Msg2Player("Thác Bạt Hoài Xuyên bảo bạn vào thành nghỉ ngơi!")	
end

function Uworld1000_xfz2()
	AddOwnExp(1000)
	nt_setTask(1000,340) --环节17end
	Msg2Player("Thác Bạt Hoài Xuyên bảo bạn đi tìm Võ Lâm Truyền Nhân.")
	seteducationnpcpos()	
end

function Uworld1000_xfz3()
	AddItem(6,1,131,1,0,0,0)  --增加龙五的包袱
	nt_setTask(189,10)
	AddOwnExp(20000)
	nt_setTask(1000,440) --环节22end
	Msg2Player("Bạn nhận được 1 túi thư, Thác Bạt Hoài Xuyên bảo bạn mau tìm người cần tìm.")	
end

function Uworld1000_xfz4()
  
	AddItem(6,1,131,1,0,0,0)  --增加龙五的包袱
	nt_setTask(189,10)
	Msg2Player("Bạn nhận được 1 túi thư, Thác Bạt Hoài Xuyên bảo bạn mau tìm người cần tìm.")	
end

function Uworld1000_xfz5()
	Talk(1,"","Hãy đến Tân Thủ thôn tìm Long Ngũ ")
	Msg2Player("Thác Bạt Hoài Xuyên bảo bạn đến Tân Thủ thôn tìm Long Ngũ, y sẽ giao nhiệm vụ cho bạn.")	
end

function Uworld1000_no3()
	Talk(1,"","Giang hồ chẳng khi sóng yên gió lặng. Ngươi hành tẩu giang hồ phải cẩn thận. Sau sẽ quay lại đây, ta có nhiệm vụ giao cho ngươi.")
end

function allprize_xiepai()
	Uworld198 = nt_getTask(198) --正派全奖励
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
	if ( Uworld1058 == 1000 ) and ( GetBit(GetTask(198),1) ~= 1 ) then
		AddGoldItem(0,179)
		SetTask(198,SetBit(GetTask(198),1,1))
	Msg2Player("Chúc mừng bạn nhận được 1  Kim Phong Trạc Liên Quang")
	elseif ( Uworld1059 == 1000 ) and ( GetBit(GetTask(198),2) ~= 1) then
		AddGoldItem(0,180)
		SetTask(198,SetBit(GetTask(198),2,1))
	Msg2Player("Chúc mừng bạn đạt được 1  Kim Phong Công Cẩn Tam Thán.")
	elseif ( Uworld1060 == 1000 ) and ( GetBit(GetTask(198),3) ~= 1 ) then
		AddGoldItem(0,183)
		SetTask(198,SetBit(GetTask(198),3,1))
	Msg2Player("Chúc mừng bạn nhận được 1  Kim Phong Lan Đình Ngọc")
	elseif ( Uworld1061 == 1000 ) and ( GetBit(GetTask(198),4) ~= 1 ) then
		AddGoldItem(0,185)
		SetTask(198,SetBit(GetTask(198),4,1))
	Msg2Player("Chúc mừng bạn nhận được 1 Kim Phong Đồng Tước Xuân Thâm.")
	end	
	Msg2Player("Bạn đã hoàn thành nhiệm vụ của đẳng cấp này.")
end

function Uworld1000_finishxiepai()
	Uworld1000 = nt_getTask(1000)
	nt_setTask(1000,1000)
	Msg2Player("Bạn đã hoàn thành nhiệm vụ sơ nhập.")
end

function no()
end