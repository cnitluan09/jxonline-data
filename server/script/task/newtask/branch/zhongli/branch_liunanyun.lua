-- 新任务系统中立支线管理npc
-- BYÊºXIAOYANGÊă2004-11-30Êâ

Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\branch\\branch_head.lua")
Include("\\script\\task\\newtask\\branch\\branch_prize.lua")
Include("\\script\\task\\newtask\\branch\\branch_problem.lua")
Include("\\script\\task\\newtask\\education_setnpcpos.lua")
function task_liunanyun()
	local curCamp = nt_getCamp()
	Uworld1000 = nt_getTask(1000)
	Uworld1002 = nt_getTask(1002) --中立主线
	Uworld186 = nt_getTask(186)
	Uworld1054 = nt_getTask(1054) --中立20-30支线
	Uworld1055 = nt_getTask(1055) --中立30-40支线
	Uworld1056 = nt_getTask(1056) --中立40-50支线
	Uworld1057 = nt_getTask(1057) --中立50-60支线
	Uworld1012 = nt_getTask(1012) --中立支线的杀怪任务变量
	Uworld197 = nt_getTask(197) --中立全奖励
	local name = GetName()
----------------------------------------------------教育任务-----------------------------------------------------------------------------
	if (	Uworld1000 > 0 ) and ( Uworld1000 < 1000 ) then
		if (( Uworld1000 == 300 ) or ( Uworld1000 == 310 )) and ( curCamp == 1 ) then 
			nt_setTask(1000,310) --环节16start
			Talk(3,"Uworld1000_zhfz1",name..": Ngũ Gia bảo ta đến, đây là thư của Ngũ Gia!","Đúng là thư của Ngũ Ca. Bạn của Ngũ Ca tức là bạn của ta, sau này có làm ăn ta sẽ chiếu cố ngươi, ha ha.","Ngươi có thể vào thành chơi, dùng phím Tab mở bản đồ xem bố cục trong thành, xong rồi đến tìm ta.")
		elseif (( Uworld1000 == 320 ) or ( Uworld1000 == 330 )) and ( curCamp == 1 )  then
			nt_setTask(1000,330) --环节17start
			Talk(2,"Uworld1000_zhfz2",name..": Ta đã xem qua rồi..","Bây giờ hãy đi tìm Võ Lâm Truyền Nhân đi.")
		elseif (( Uworld1000 == 420 ) or ( Uworld1000 == 430 )) and ( curCamp == 1 ) and ( Uworld1002 < 10 ) then
			nt_setTask(1000,430) --环节22start
			Talk(5,"Uworld1000_zhfz3","Mọi việc đã xong.Đây là túi Ngũ Ca đưa cho ngươi, ông căn dặn không cần về gặp ông, tự mình phiêu bạt giang hồ đi, thư trong túi cần xem sớm!",name..":......Thay ta cám ơn Ngũ Gia.","Sau này mỗi khi hoàn thành một nhiệm vụ Chính tuyến quay về đây gặp ta. Ta có vài nhiệm vụ nhỏ giao cho ngươi, nếu hoàn thành sẽ có giải thưởng ngoài mong đợi. Coi như thay Ngũ Ca giúp đỡ ngươi.",name..": Được! Ta nhớ rồi.","Nhiệm vụ phe khác ngươi cũng có thể làm, có thể được không ít điểm kinh nghiệm, chỉ là họ có thành kiến với ngươi, nên có vài món bảo vật không thể đưa ngươi được. Ngươi có thể vào thôn trấn tìm Long Ngũ hỏi thử.")
		elseif ( Uworld1000 == 420 ) and ( curCamp == 1 ) and ( Uworld1002 > 10 ) then
			Talk(1,"Uworld1000_finishzhongli","Ngươi đã tiếp nhận nhiệm vụ các phe, những gì cần dạy ta đã dạy xong, ngươi đi đi.")
		elseif (( Uworld1000 == 430 ) or ( Uworld1000 == 440 )) and ( curCamp == 1 )  and ( HaveCommonItem(6,1,131) == 0 ) and ( Uworld1002 < 10 ) then 
			Say("Tại sao quay lại? Hay là để quên túi thư ở chỗ ta.",2,"Tuân lệnh!/Uworld1000_zhfz4","Không phải! Chỉ là quay lại thăm ông mà thôi!/Uworld1000_no2")
		else
			Talk(1,"","Trên đường hành tẩu giang hồ có gì không hiểu nhấn <color=red>F12<color> xem cẩm nang. Nếu ngươi đang tiếp nhận <color=red>nhiệm vụ sơ nhập<color>, không thể tiếp nhận nhiệm vụ khác..")
		end
-----------------------------------------------------------------中立支线-----------------------------------------------------------------------------
	else
		if (( Uworld1054 == 1000 ) and ( GetBit(GetTask(197),1) ~= 1)) or (( Uworld1055 == 1000 ) and ( GetBit(GetTask(197),2) ~= 1)) or (( Uworld1056 == 1000 ) and ( GetBit(GetTask(197),3) ~= 1)) or  (( Uworld1057 == 1000 ) and ( GetBit(GetTask(197),4) ~= 1)) then
			Describe(DescLink_LiuNanYun.."<#>:  Ta rất hài lòng với biểu hiện của ngươi, tặng ngươi món bảo vật này!",1,"Nhận lãnh bảo vật/allprize_zhongli")
		elseif ( Uworld1057 == 90 ) or ( Uworld1057 == 100 ) then
			nt_setTask(1057,100)
			Describe(DescLink_LiuNanYun.."<#>:  Cám ơn ông..........ta sẽ không quên ông.",1,"Kết thúc đối thoại/Uworld1057_zfz5")
		elseif ( Uworld1057 == 60 ) or ( Uworld1057 == 70 ) then
			if ( GetLevel() >= 50 ) and ( GetLevel() <  60 ) then 
				nt_setTask(1057,70)
				Describe(DescLink_LiuNanYun.."<#>:  Ngươi đã cố gắng làm việc ta giao, ta rất cảm kích.<enter>"
				..name.."<#>:  Liễu đại gia! Gần đây ông hơi khác thường <enter> Khác thường? Ha ha! Có thể lắm. Có lẽ vì ta ngụy trang đã lâu.<enter>"
				..name.."<#>:  Liễu đại gia! Ông có tâm sự à? <enter>Không có gì, ta nói cho ngươi một bí mật chưa ai được biết.<enter>"
				..name.."<#>:  Hay là đừng nói, ta không muốn biết tâm sự của ông, biết rồi phải gánh vác nhiều việc.<enter>Đáng tiếc! Trên đời này chỉ có ngươi mới giúp được ta.<enter>"
				..name.."<#>:...... Nếu đã như thế, ông nói đi.<enter> Ta là một kẻ đáng thương.<enter>"
				..name.."<#>:  Cái gì? <enter> Ta cũng là một nhân sĩ võ lâm bình thường, dựa vào bản thân mà sống. Nhưng tuổi trẻ bồng bột, có một lần tại tửu lầu ta lỡ tay nên giết một tay công tử giở trò trêu hoa ghẹo nguyệt. Nào ngờ kẻ này là con trai duy nhất của tên cướp kh"
				..name.."<#>:  Tên này đáng chết!<enter> Long Truy Vũ tinh thông dị dung thuật võ nghệ lại cao cường, tung hoành Trung Nguyên hai mươi mấy năm chưa ai đánh lại hắn.<enter>"
				..name.."<#>:  Ông yên tâm, ta sẽ thay ông báo thù này.<enter> Cũng chỉ có ngươi mới đảm đương được,   y thường giả trang thành phụ nữ vào Đại Lý, tin tức ta biết chỉ có bấy nhiêu.<enter>",
				1,"Kết thúc đối thoại/Uworld1057_zfz3")
			else
				Talk(1,"Uworld1000_zhfz7","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif ( Uworld1057 == 40 ) or ( Uworld1057 == 50 ) then 
			if ( GetLevel() >= 50 ) and ( GetLevel() <  60 ) then 
				nt_setTask(1057,50)
				Describe(DescLink_LiuNanYun.."<#>:  Tiếp theo chuẩn bị trả lời vấn đề Tống Kim.",1,"Kết thúc đối thoại/branch_songjinproblem")				
			else
				Talk(1,"Uworld1000_zhfz7","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif (( Uworld1057 == 20 ) or ( Uworld1057 == 30 )) and ( Uworld1012 == 20 ) then --增加了判断是否在宋金pk了一场的变量Uworld1011
			if ( GetLevel() >= 50 ) and ( GetLevel() <  60 ) then 
				nt_setTask(1057,30)
				Describe(DescLink_LiuNanYun.."<#>:  Làm tốt lắm.",1,"Kết thúc đối thoại/Uworld1057_zfz4")				
			else
				Talk(1,"Uworld1000_zhfz7","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif ( Uworld1056 == 70 ) or ( Uworld1056 == 80 ) then
			if ( GetLevel() >= 40 ) and ( GetLevel() <  50 ) then 
				nt_setTask(1056,80)
				Describe(DescLink_LiuNanYun.."<#>:  Làm tốt lắm! Tổ chức sẽ trọng thưởng cho ngươi.",
				1,"Kết thúc đối thoại/Uworld1056_zfz5")
			else
				Talk(1,"Uworld1000_zhfz7","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif (( Uworld1056 == 40 ) or ( Uworld1056 == 50 )) and ( Uworld1012 == 20 ) then --增加了判断是否在宋金pk了一场的变量Uworld1011
			if ( GetLevel() >= 40 ) and ( GetLevel() <  50 ) then 
				nt_setTask(1056,50)
				Describe(DescLink_LiuNanYun.."<#>:  ở Dương Châu có  Du Sương Tân thắng trăm trận tại tỷ võ trường, khiến cho không ai dám đến thách đấu. Cho nên ông ta bỏ một số tiền lớn bảo chúng ta tiêu diệt họ Du kia. Có thể hắn không phải là người xấu nhưng biết làm sao được lợi ích trước mặt mà. Ngươi nói có đúng không?<enter>"
				..name.."<#>:  Đúng vậy.<enter>"
				..name.."<#>:  Ta không mốn giết hắn.<enter> Trừ phi ngươi rút khỏi giang hồ, nếu không giết hắn, danh tiếng của chúng ta coi như tan biến, không ai thuê chúng ta nữa. Giang hồ rất là khắc nghiệt, ngươi không có quyền lựa chọn.<enter>",
				1,"Kết thúc đối thoại/Uworld1056_zfz4")
			else
				Talk(1,"Uworld1000_zhfz7","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif ( Uworld1056 == 27 ) or ( Uworld1056 == 30 ) then
			if ( GetLevel() >= 40 ) and ( GetLevel() <  50 ) then 
				nt_setTask(1056,30)
				Describe(DescLink_LiuNanYun.."<#>:  Gần đây đột nhiên tiếp nhận nhiệm vụ vô cùng nguy hiểm, có liên quan đến Dương Châu tỷ võ trường. Ngươi đến đó thi đấu lần nữa, phải thắng một trận mới quay về gặp ta.<enter>",
				1,"Kết thúc đối thoại/Uworld1056_zfz3")
			else
				Talk(1,"Uworld1000_zhfz7","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif (( Uworld1056 == 20 ) or ( Uworld1056 == 25 )) and ( Uworld1012 == 20 ) then --增加了判断是否在pk了一场的变量Uworld1011
			if ( GetLevel() >= 40 ) and ( GetLevel() <  50 ) then 
				nt_setTask(1056,25)
				Describe(DescLink_LiuNanYun.."<#>:  Thế nào đã biết thiên ngoại hữu thiên, nhân ngoại hữu nhân?.<enter>",1,"Kết thúc đối thoại/Uworld1056_zfz6")
			else
				Talk(1,"Uworld1000_zhfz7","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end																			
		elseif ( Uworld1055 == 130 ) or ( Uworld1055 == 140 ) then
			if ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) then
				nt_setTask(1055,140)
				Describe(name.."<#>:  Nam Vân, chuyện tiêu xa của Tây Bắc tiêu cục ta đã giải quyết xong.<enter>"
				..DescLink_LiuNanYun.."<#>:  Là do ai làm?<enter>"
				..name.."<#>:  Một đám nữ tặc tự xưng là Hà Hoa Đạo.<enter> Là bọn họ? Ta từng nghe qua. Trong lễ vật đền ơn của Cố chủ có một viên khoáng thạch thuộc tính. Ngươi đem Bảo thạch tỷ lệ, trang bị thuộc tính ẩn tìm Thợ rèn thần bí để hợp thành một trang bị.<enter>",
				1,"Kết thúc đối thoại/Uworld1055_zfz3")
			else
				Talk(1,"Uworld1000_zhfz7","Khi làm nhiệm vụ gặp vấn đề gì, có thể ấn phím <color=red>F12<color> để xem nhật trình. Trong đó chỉ ghi lại các bước mà bạn đã thực hiện qua!")
			end
		elseif ( GetLevel() >= 20)  then
			Say(" Ai cũng không quan trọng, chỉ cần có bản lĩnh là được!",3,"Ta muốn làm một vài nhiệm vụ Chính tuyến./Uworld1000_zhfz6","Ta muốn làm một vài nhiệm vụ phụ tuyến/Uworld1000_zhfz7","Phóng hạ đồ đao, lập địa thành Phật. Ta không muốn giết người!/Uworld1000_no2")
		else
			Talk(1,"","Sau này trên đường hành tẩu giang hồ có gì không hiểu nhấn <color=red>F12<color> xem cẩm nang ")
		end
	end
end

function Uworld1000_zhfz6()
	Uworld1000 = nt_getTask(1000)
	Uworld1002 = nt_getTask(1002)
	local name = GetName()
	if ( Uworld1002 < 10 ) and ( Uworld1000 == 0 ) then 
		Talk(1,"","Ngươi hãy đi các Tân Thủ Thôn tìm Long Ngũ. Nhớ giữ kỹ thư của hắn! Nếu mất thư tiến dẫn thì sẽ không ai tin ngươi đâu!")
		Msg2Player("Liễu Nam Vân bảo bạn đi vào Tân Thủ thôn tìm Long Ngũ, sẽ có nhiệm vụ mới!")		
	elseif ( Uworld1000 ~= 0 ) and ( Uworld1000 ~= 1000 ) then
		Talk(1,"","Liễu Nam Vân: Ngươi còn nhiệm vụ Sơ nhập, sau khi hoàn thành Long Ngũ sẽ giao cho ngươi nhiệm vụ khác.")
	elseif ( Uworld1002 ~= 0 ) then
		Talk(1,"","Ngươi đã bước vào con đường sát thủ, không thể quay đầu. Không phải ngươi đã tiếp nhận nhiệm vụ sao?.")
	else
		Talk(1,"","Nhiệm vụ Chính tuyến là sau khi bạn đạt đến cấp nhất định mới có thể tiếp nhận. Chỉ cần đẳng cấp nhân vật trên 20 là có thể tiếp nhận. Nếu hoàn thành......sẽ có giải thưởng hơn mong đợi.")
	end
end

function Uworld1000_zhfz7()
	Uworld1054 = nt_getTask(1054) --中立20-30支线
	Uworld1055 = nt_getTask(1055) --中立30-40支线
	Uworld1056 = nt_getTask(1056) --中立40-50支线
	Uworld1057 = nt_getTask(1057) --中立50-60支线
	local name = GetName()
	Describe(DescLink_LiuNanYun.."<#>:  Thế giới này chỉ dành cho những kẻ mạnh. Bạn chỉ có một cách duy nhất để tồn tại đó là: chiến đấu!",6,
	"Ta muốn tìm hiểu cách làm nhiệm vụ Phụ tuyến/Uworld1000_zhfz8" ,
	"Ta muốn làm nhiệm vụ từ cấp 20 đến 29/Uworld1054_zfz1",
	"Ta muốn làm nhiệm vụ cấp 30 đến 39/Uworld1055_zfz1",
	"Ta muốn làm nhiệm vụ cấp 40 đến 49/Uworld1056_zfz1",
	"Ta muốn làm nhiệm vụ cấp 50 đến 59/Uworld1057_zfz1",
	"Hay là sau này hãy làm!/no")
end

function Uworld1000_zhfz8()
	Describe(DescLink_LiuNanYun.."<#>:  Nhiệm vụ Phụ tuyến trên cơ bản là nhiệm vụ Chính tuyến, khi đạt đến đẳng cấp nhất định mới có thể tiếp nhận. Ví dụ lúc đẳng cấp bạn là 32, bạn phải tiếp nhận nhiệm vụ Chính tuyến cấp 30 trước, sau đó mới có thể tiếp nhận nhiệm vụ phụ tuyến.Trước khi",1,"Kết thúc đối thoại/no")
end

function Uworld1054_zfz1()
	Uworld1054 = nt_getTask(1054) --中立20-30级之间的支线任务变量
	Uworld1002 = nt_getTask(1002) --中立主线任务变量
	local name = GetName()
	if ( Uworld1002 >= 20 ) and ( GetLevel() >= 20 ) and ( GetLevel() <  30 ) and (( Uworld1054 == 0 ) or ( Uworld1054 == 10 )) then
		nt_setTask(1054,10)
		Describe(DescLink_LiuNanYun.."<#>:  Hiện nay giang hồ, cao thủ sử dụng kiếm có thể tính đến Võ Đang và Nga Mi.<enter>"
		..name.."<#>:  Hình như là không có nhân tài.<enter>Ngươi sai rồi, chính là không có binh khí vừa tay. Thanh kiếm tốt là tính mạng của người sử dụng kiếm.<enter>"
		..name.."<#>:  Dùng mạnh hiếp yếu không phải là Chính đạo.<enter>Liễu Nam Vân: Ha ha, ngươi nói thế nhưng chưa chắc bụng ngươi nghĩ thế!<enter>"
		..name.."<#>:  Ngươi nói cũng có lý. <enter>Muốn làm sát thủ, lợi khí rất cần thiết. Nghe nói Ngư dân Dương Châu trong 1 đêm mưa gió bão bùng phát hiện dưới đáy biển xuất hiện cảnh tượng kỳ dị, cần phải điều tra.<enter>"
		..name.."<#>:  Được.<enter> Ta có người bạn tên Giang Nhất Tiêu, ngươi đến tìm hắn giúp đỡ, y sẽ không chối từ.<enter>"
		..name.."<#>:  Như vậy quá tốt, Giang Nhất Tiêu bình thường thích cái gì? Tốt nhất chuẩn bị quà ra mắt.<enter>Không cần đâu,   y nhậm chức ở Tần Lăng, nơi đó đang bị nạn giặc Nhím phá phách, trước tiên hãy đến Tần Lăng đánh 50 con Nhím.<enter>"
		..name.."<#>:  Chỉ là chuyện nhỏ!<enter>",
		1,"Kết thúc đối thoại/Uworld1054_zfz2")
	elseif ( GetLevel() < 20 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của ngươi chưa đạt yêu cầu của nhiệm vụ, đợi đến cấp 20, sau khi tiếp nhận nhiệm vụ Chính tuyến tương ứng mới đến tìm ta.")
	elseif ( GetLevel() >= 30 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá yêu cầu của nhiệm vụ, không thể tiếp nhận nhiệm vụ.")
	elseif ( Uworld1002 < 20 ) then
		Talk(1,"","Xin lỗi! Bạn chưa làm nhiệm vụ Chính tuyến phe Trung tương ứng với đẳng cấp, hãy đến <color=red>Biện Kinh<color>tìm Phó Nam Băng.")
	else
		Talk(1,"","Đời người có rất điều kỳ diệu mà ta nằm mơ cũng nghĩ không ra!")
	end
end

function Uworld1054_zfz2()
	Uworld1012 = nt_getTask(1012)
	AddOwnExp(5000)
	nt_setTask(1012,10)
	nt_setTask(1054,20)
	AddPlayerEvent(2) 
	Msg2Player("Liễu Nam Vân bảo bạn đến Dương Châu tìm Giang Nhất Tiêu hỏi thăm tin tức Thần binh xuất thế, đến Tần Lăng đánh 50 con nhím.")
end

function Uworld1055_zfz1()
	Uworld1055 = nt_getTask(1055) --中立30-40级之间的支线任务变量
	Uworld1002 = nt_getTask(1002) --中立主线任务变量
	local name = GetName()
	if ( Uworld1002 >= 70 ) and ( GetLevel() >= 30 ) and ( GetLevel() <  40 ) and (( Uworld1055 == 0 ) or ( Uworld1055 == 10 )) then
		nt_setTask(1055,10)
		Describe(DescLink_LiuNanYun.."<#>:  Có vụ làm ăn lớn rồi.<enter>"
		..name.."<#>:  Làm ăn?<enter> Tiêu xa của Tây Bắc tiêu cục liên tiếp bị cướp, Tiêu sư hộ tống không ai thoát khỏi, cả 36 tiêu cục bỏ một số tiền lớn để bọn ta điều tra hung phạm.<enter>"
		..name.."<#>:  Người Tây Bắc vốn rất hiếu chiến! <enter>Ngươi có thể đến Phượng Tường tìm chủ nhân của Song Ưng tiêu cục, ông ta sẽ cho người biết rõ tình hình.<enter>",
		1,"Kết thúc đối thoại/Uworld1055_zfz2")
	elseif ( GetLevel() < 30 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của ngươi chưa đạt yêu cầu của nhiệm vụ, đợi đến cấp 30, sau khi tiếp nhận nhiệm vụ Chính tuyến tương ứng mới đến tìm ta.")
	elseif ( GetLevel() >= 40 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá yêu cầu của nhiệm vụ, không thể tiếp nhận nhiệm vụ.")
	elseif ( Uworld1002 < 70 ) then
		Talk(1,"","Xin lỗi! Bạn chưa làm nhiệm vụ Chính tuyến phe Trung tương ứng với đẳng cấp, hãy đến <color=red>Biện Kinh<color>tìm Phó Nam Băng.")
	else
		Talk(1,"","Đời người có rất điều kỳ diệu mà ta nằm mơ cũng nghĩ không ra!")
	end
end

function Uworld1055_zfz2()
	AddOwnExp(15000)
	nt_setTask(1055,20)
	Msg2Player("Gần đây Tây Bắc xảy ra án lớn, Liễu Nam Vân bảo bạn đến Phượng Tường tìm Chủ nhân Song Ưng tiêu cục hỏi rõ.")
end

function Uworld1055_zfz3()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
	ex_add_zl_level30();
end

function Uworld1056_zfz1()
	Uworld1056 = nt_getTask(1056) --中立40-50级之间的支线任务变量
	Uworld1002 = nt_getTask(1002) --中立主线任务变量
	local name = GetName()
	if ( Uworld1002 >= 120 ) and ( GetLevel() >= 40 ) and ( GetLevel() <  50 ) and (( Uworld1056 == 0 ) or ( Uworld1056 == 10 )) then
		nt_setTask(1056,10)
		Describe(DescLink_LiuNanYun.."<#>:  Ngươi cảm thấy làm cao thủ dễ không?.<enter>"
		..name.."<#>:  Ta không biết, chỉ cảm thấy dễ chịu.<enter> Dễ chịu? Đó là vì ngươi chưa gặp phải cao thủ tuyệt thế! Hãy đi Dương Châu đấu thử một trận đi! <enter>",
		1,"Kết thúc đối thoại/Uworld1056_zfz2")
	elseif ( GetLevel() < 40 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của ngươi chưa đạt yêu cầu của nhiệm vụ, đợi đến cấp 40, sau khi tiếp nhận nhiệm vụ Chính tuyến tương ứng mới đến tìm ta.")
	elseif ( GetLevel() >= 50 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá yêu cầu của nhiệm vụ, không thể tiếp nhận nhiệm vụ.")
	elseif ( Uworld1002 < 120 ) then
		Talk(1,"","Xin lỗi! Bạn chưa làm nhiệm vụ Chính tuyến phe Trung tương ứng với đẳng cấp, hãy đến <color=red>Biện Kinh<color>tìm Phó Nam Băng.")
	else
		Talk(1,"","Đời người có rất điều kỳ diệu mà ta nằm mơ cũng nghĩ không ra!")
	end
end

function Uworld1056_zfz2()
	Uworld1012 = nt_getTask(1012)
	AddOwnExp(30000)
	nt_setTask(1012,10)
	nt_setTask(1056,20) 
	Msg2Player("Liễu Nam Vân bảo bạn đến tỷ võ trường đánh 1 trận, để chứng tỏ bản lĩnh")	
end

function Uworld1056_zfz3()
	Uworld1012 = nt_getTask(1012)
	AddOwnExp(30000)
	nt_setTask(1012,10)
	nt_setTask(1056,40)
end

function Uworld1056_zfz6()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function Uworld1056_zfz4()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function Uworld1056_zfz5()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
	ex_add_zl_level40();
end

function Uworld1057_zfz1()
	Uworld1057 = nt_getTask(1057) --正派50-60级之间的支线任务变量
	Uworld1002 = nt_getTask(1002) --正派主线任务变量
	local name = GetName()
	if ( Uworld1002 >= 190 ) and ( GetLevel() >= 50 ) and ( GetLevel() <  60 ) and ((  Uworld1057 == 0 ) or ( Uworld1057 == 10 ))  then
			nt_setTask(1057,10)
			Describe(DescLink_LiuNanYun.."<#>:...Ngày ta và ngươi bên nhau sắp hết.<enter>"
			..name.."<#>:  Tại sao tự nhiên lại nói những lời này?<enter> Làm sát thủ không thể làm cả đời. Trên tay nhuốm nhiều máu cũng không phải là chuyện tốt.<enter>"
			..name.."<#>:  Ông muốn ta rửa tay gác kiếm?<enter> Đúng vậy! Ta đã chuẩn bị một số tiền đủ để ngươi sống những ngày còn lại.<enter>"
			..name.."<#>:......Cũng tốt.<enter>  Trước khi đi, Ta muốn ngươi giúp ta lần cuối.<enter>"
			..name.."<#>:  Liễu Đại ca xin cứ nói. <enter>Ngươi hãy đến Chiến trường Tống Kim, lấy 200 điểm tích lũy. Đừng hỏi ta nguyên nhân.<enter>",
			1,"Kết thúc đối thoại/Uworld1057_zfz2")
	elseif ( GetLevel() < 50 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của ngươi chưa đạt yêu cầu của nhiệm vụ, đợi đến cấp 50, sau khi tiếp nhận nhiệm vụ Chính tuyến tương ứng mới đến tìm ta.")
	elseif ( GetLevel() >= 60 ) then
		Talk(1,"","Xin lỗi! Đẳng cấp của bạn vượt quá yêu cầu của nhiệm vụ, không thể tiếp nhận nhiệm vụ.")
	elseif ( Uworld1002 < 190 ) then
		Talk(1,"","Xin lỗi! Bạn chưa làm nhiệm vụ Chính tuyến phe Trung tương ứng với đẳng cấp, hãy đến <color=red>Biện Kinh<color>tìm Phó Nam Băng.")
	else
		Talk(1,"","Đời người có rất điều kỳ diệu mà ta nằm mơ cũng nghĩ không ra!")
	end
end

function Uworld1057_zfz2()
	Uworld1012 = nt_getTask(1012)
	AddOwnExp(60000)
	nt_setTask(1012,10)
	nt_setTask(1057,20) 
	Msg2Player("Liễu Nam Vân bảo bạn tham gia Đại chiến Tống Kim, lấy 200 điểm thưởng về, xem ra có nhiệm vụ quan trọng đang chờ bạn.")	
end

function Uworld1057_zfz3()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function Uworld1057_zfz4()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
end

function Uworld1057_zfz5()
	AddSkillState( 509, 1, 0, 180);
	branchprize()
	ex_add_zl_level50();
end

function Uworld1000_zhfz1()
	AddOwnExp(1000)
	nt_setTask(1000,320) --环节16end 
	Msg2Player("Liễu Nam Vân bảo bạn vào thành nghỉ ngơi rồi hãy đến tìm hắn.")	
end

function Uworld1000_zhfz2()
	AddOwnExp(1000)
	nt_setTask(1000,340) --环节17end 
	Msg2Player("Liễu Nam Vân bảo bạn đi tìm Võ Lâm Truyền Nhân.")	
	seteducationnpcpos()
end

function Uworld1000_zhfz3()
	AddItem(6,1,131,1,0,0,0)  --增加龙五的包袱
	AddOwnExp(20000)
	nt_setTask(186,10)
	nt_setTask(1000,440) --环节22end
	Msg2Player("Bạn được1 túi thư, Liễu Nam Vân bảo bạn mau mở túi thư, lấy thư trong đó tìm người cần tìm.")	
end

function Uworld1000_zhfz4()
	AddItem(6,1,131,1,0,0,0)  --增加龙五的包袱
	nt_setTask(186,10)
	Msg2Player("Bạn được1 túi thư, Liễu Nam Vân bảo bạn mau mở túi thư, lấy thư trong đó tìm người cần tìm.")	
end

function Uworld1000_zhfz5()
	Talk(1,"","Ngươi hãy đi các Tân Thủ Thôn tìm Long Ngũ. Nhớ giữ kỹ thư của hắn! Nếu mất thư tiến dẫn thì sẽ không ai tin ngươi đâu!")
	Msg2Player("Liễu Nam Vân bảo bạn đi vào Tân Thủ thôn tìm Long Ngũ, sẽ có nhiệm vụ mới!")		
end

function Uworld1000_no2()
	Talk(1,"","Trên giang hồ chẳng lúc sóng yên gió lặng, ngươi phải bảo trọng. Sau sẽ quay lại đây ta có vài nhiệm giao cho ngươi.")
end

function allprize_zhongli()
	Uworld197 = nt_getTask(197) --正派全奖励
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
	if ( Uworld1054 == 1000 ) and ( GetBit(GetTask(197),1) ~= 1 ) then
		AddGoldItem(0,179)
		SetTask(197,SetBit(GetTask(197),1,1))
	Msg2Player("Chúc mừng bạn nhận được 1  Kim Phong Trạc Liên Quang")
	elseif ( Uworld1055 == 1000 ) and ( GetBit(GetTask(197),2) ~= 1) then
		AddGoldItem(0,180)
		SetTask(197,SetBit(GetTask(197),2,1))
	Msg2Player("Chúc mừng bạn đạt được 1  Kim Phong Công Cẩn Tam Thán.")
	elseif ( Uworld1056 == 1000 ) and ( GetBit(GetTask(197),3) ~= 1 ) then
		AddGoldItem(0,183)
		SetTask(197,SetBit(GetTask(197),3,1))
	Msg2Player("Chúc mừng bạn nhận được 1  Kim Phong Lan Đình Ngọc")
	elseif ( Uworld1057 == 1000 ) and ( GetBit(GetTask(197),4) ~= 1 ) then
		AddGoldItem(0,185)
		SetTask(197,SetBit(GetTask(197),4,1))
	Msg2Player("Chúc mừng bạn nhận được 1 Kim Phong Đồng Tước Xuân Thâm.")
	end	
	Msg2Player("Bạn đã hoàn thành nhiệm vụ của đẳng cấp này.")
end

function Uworld1000_finishzhongli()
	Uworld1000 = nt_getTask(1000)
	nt_setTask(1000,1000)
	Msg2Player("Bạn đã hoàn thành nhiệm vụ sơ nhập.")
end

function no()
end