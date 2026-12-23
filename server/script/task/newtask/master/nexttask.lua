-------------------------------------------------------------------------
-- FileName		:	nexttask.lua
-- Author		:	xiaoyang
-- CreateTime	:	2004-12-25 21:46:30
-- Desc			:	新任务系统正派，中立主线下一个任务的触发
-------------------------------------------------------------------------
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\master\\master_head.lua")

-----------------------------------------正派主线---------------------------------
function mastertask()
	Uworld1001 = nt_getTask(1001)
	name = GetName()
	if (( Uworld1001 == 60 ) or ( Uworld1001 == 70 )) and ( GetLevel() >= 30 ) then
		nt_setTask(1001,70)
		Describe(DescLink_MoChou.."<#>: Lâu ngày không gặp, ta nghe nói ngươi trên giang hồ cũng có chút thành tựu. <enter>"
				..name.."<#>: A! Là Mạc Sầu <enter>Mấy ngày nay ta rất bận điều tra tung tích của 'Thiên Hoàng Long Khí', cuối cùng cũng tìm được. <enter>"
				..name.."<#>: Muốn ta làm chuyện gì? <enter> Tín Tướng Tự ở Thành Đô gần đây có nhiều khách hành hương, trong đó có người tên Công Tử Tiếu. Theo sự điều tra của ta,hắn chính là Công tử Tiếu nổi danh năm xưa ở Ba Thục. Người này rất giàu có và phóng khoáng,thủ hạ môn đồ hơn ngàn người, năm đó được Tứ Công Tử di phong. <enter>Có một năm, trong vòng một tháng y đã cầm cố hết gia sản, gần đây đột nhiên xuất hiện ở  Tín Tướng Tự, nghe nói là để niệm kinh siêu độ cho cho người vợ quá cố. Thám tử của ta hồi báo, mấy năm nay Công Tử Tiếu hắn thu thập Thiên Hoàng Long Khí, trong đó Hộ UyểnHoàng Kim Lân đang nằm trong tay hắn. <enter>"
				..name.."<#>: Lại có chuyện như thế à? <enter>Công Tử Tiếu là người trượng nghĩa. Lần này ngươi đi không thể dùng sức cưỡng ép. Nếu như huynh ấy một mực cự tuyệt thì quay lại tìm cách khác. <enter>",
				1, "Kết thúc đối thoại/taskfinish1") 
	elseif (( Uworld1001 == 130 ) or ( Uworld1001 == 140 )) and ( GetLevel() >= 40 ) then
		nt_setTask(1001,140)
		Describe(DescLink_MoChou.."<#>: Ai da! Không biết nên nói thế nào với ngươi. <enter>"
				..name.."<#>: Thế nào rồi Mạc Sầu cô nương? Có gì xin cứ nói.<enter> Đây là ngày cuối cùng đánh chim ưng, lại bị nó làm mù mắt. <enter>"
				..name.."<#>: Lâu ngày không gặp ngươi lại ủ rũ như thế. <enter>Bên trong Tầm Long Hội có một mạng lưới tình báo phức tạp cả vùng Dương Châu do Hạ Vô Thả phụ trách. <enter>"
				..name.."<#>: Chẳng lẽ hắn đã xảy ra chuyện gì? <enter>Không sai.<enter>Gần đây nhận được tin 'Cửu Hiện Chi Chỉ' trong 'Thiên Hoàng Long Khí' đã xuất hiện ở Dương Châu. Nhưng Hạ Vô Thả không báo lại, chỉ nói không có manh mối, với năng lực của hắn thật đáng nghi ngờ. <enter>"
				..name.."<#>: Cô muốn ta làm thế nào? <enter>Đi Dương Châu, điều tra chân tướng đây là Lệnh bài của ta, thấy Lệnh bài như thấy người. <enter>",
				1,"Kết thúc đối thoại/taskfinish3") 
	elseif (( Uworld1001 == 200 ) or ( Uworld1001 == 210 )) and ( GetLevel() >= 50 ) then
		nt_setTask(1001,210)
		Describe(DescLink_MoQiaoEr.."<#>: Đại sự chẳng lành!<enter>"
				..name.."<#>: Thế nào rồi? <enter> Tỷ tỷ ta bị một Hắc Y nhân bắt đi. <enter>"
				..name.."<#>: Cái gì! Tỷ tỷ ngươi sao lại bị người ta phát hiện? <enter> Ta cũng không biết,bây giờ trong đầu ta rất bối rối. Cho nên mới đến tìm đại hiệp. <enter>"
				..name.."<#>: Vậy Hắc Y nhân đó có đặc điểm gì? Hoặc là có để lại dấu vết gì không.<enter> Hắn cao to trông rất khiếp, chỉ một chiêu đã khống chế được Mạc tỷ. Lúc ta chạy đến chỉ còn thấy cái bóng áo đen mà thôi. <enter>"
				..name.."<#>: Từ lúc nào trên giang hồ lại xuất hiện 1 đám cao thủ vậy? Chuyện này quả nhiên không đơn giản, có thể liên quan đến Thiên Hoàng Long Khí. <enter> Đúng vậy! Ta vội quá quên cho ngươi biết Hoàng Kim Lân và Cửu Hiện Chi Chỉ đều đã mất tích. <enter>"..name..": Việc này quá đột ngột, không chút manh mối, nhất thời không biết đều tra từ đâu.Cô nhớ lại xem, Tỷ tỷ cô trước khi bị bắt đi có nói qua gì không.<enter> Đúng rồi,Tỷ tỷ từng nói,nếu như tỷ mất tích, thì đến Lâm An tìm  Mạnh Phàm. <enter>"
				..name.."<#>: Có manh mối này quả là rất tốt. Cô chờ ở đây, ta sẽ đi tìm hắn. <enter> Được.<enter>",
				1,"Kết thúc đối thoại/taskfinish5")
	elseif (( Uworld1001 == 270 ) or ( Uworld1001 == 280 )) and ( GetLevel() >= 60 ) then
		nt_setTask(1001,280)
		Describe(DescLink_MengFan.."<#>: Ta đã thám thính được tung tích của Sầu nhi.<enter>"
				..name.."<#>: ở đâu?<enter>là 1 nơi không thể nào tin được.<enter>"
				..name.."<#>:......<enter>Mật đạo Nha Môn Tương Dương!<enter>"
				..name.."<#>: Cái gì? ở chỗ Quan phủ à? Chẳng lẽ Triều đình cũng có liên quan.<enter>Việc này ta cũng không biết. Ta biết được tung tích của Long Khí xuất hiện bên hồ Bà Dương, phải qua bên đó xem mới được. Ngươi hãy đến Tương Dương tùy cơ hành động!<enter>"
				..name.."<#>:Mạnh Đại thúc ông yên tâm! Ta sẽ có cách.<enter> Thế ngươi đi đâu?<enter>",
				1,"Kết thúc đối thoại/taskfinish9")
	end 
end 

function taskfinish1()
		AddOwnExp(10000)
		nt_setTask(1001,80)
		Msg2Player("Mạc Sầu bảo bạn đi Thành Đô Tín Tướng Tự tìm Công Tử Tiếu điều tra tung tích của Hoàng Kim Lân.")
end

function taskfinish3()
		AddOwnExp(15000)
		nt_setTask(1001,150)
		Msg2Player("Mạc Sầu bảo bạn đi Dương Châu tìm  Hạ Vô Thả điều tra tung tích của Cửu Hiện Chi Chỉ.")
end

function taskfinish5()
		AddOwnExp(30000)
		nt_setTask(1001,220)
		Msg2Player("Mạc Xảo Nhi bảo bạn đi Lâm An tìm  Mạnh Phàm, ông ta biết tung tích của Mạc Sầu.")
end

function taskfinish9()
		AddOwnExp(50000)
		nt_setTask(1001,290)
		Msg2Player("Mạnh Phàm bảo bạn đi Mật đạo Tương Dương, Mạc Sầu bị 1 người thần bí bắt đến đó.")
end

-------------------------------------中立主线----------------------------------------------

function middletask()
	Uworld1002 = nt_getTask(1002)
	name = GetName()
	if (( Uworld1002 == 60 ) or ( Uworld1002 == 70 )) and ( GetLevel() >= 30 ) then
		nt_setTask(1002,70)
		Describe(DescLink_FuNanBin.."<#>: Chỉ mới một thời gian ngắn nhưng bản lĩnh của bạn đã tỏ ra vượt trội. <enter>"..name..": Có tin tức gì? <enter> Trên giang hồ có 3 người không thể giết. <enter>"..name..": Ba người nào? <enter>Nhạc Võ Mục, là Võ thánh nhân, dân chúng bái Phục, không thể giết được. <enter>Võ Lâm Minh Chủ Độc Cô Kiếm, một kiếm trong tay, tung hoành thiên hạ. <enter>Lư Thiện Tượng, võ công cái thế. <enter>"..name..": Hai người trước ta không đụng đến. <enter> Ta muốn ngươi đi khuất phục Lư Thiện tượng. Tên này làm nhiều chuyện ác, có người bỏ số tiền lớn mua mạng hắn. <enter>"..name..": ở đâu? Lúc nào?<enter> Khoái Hoạt Lâm, nội trong 10 ngày. <enter>"..name..": Người chỉ có một cơ hội duy nhất! <enter> Còn mạng thì quay về gặp ta. <enter>",1,"Kết thúc đối thoại/middlegoon1")
	elseif (( Uworld1002 == 110 ) or ( Uworld1002 == 120 )) and ( GetLevel() >= 40 ) then
		nt_setTask(1002,120)
		Describe(DescLink_FuNanBin.."<#>: Thời cơ đến rồi! <enter>"..name..": Thời cơ gì?<enter> Lâm Uyên Nhai đã bắt đầu hành động. <enter>"..name..": Ông nói rõ chút đi. <enter> Tin tức trong Lâm Uyên Nhai đều là liên lạc một chiều, ta chỉ biết  bảo ngươi đi Thúy Yên môn tìm Đại sư tỷ Lệ Thu Thủy. Cô ta sẽ chỉ  cho ngươi bước tiếp theo. <enter>"..name..": Thúy Yên môn? <enter> Đúng, sức mạnh chủ yếu của Lâm Uyên Nhai là do tinh anh của mấy đại môn phái tạo thành, Thúy Yên môn là một trong số đó. Bí mật này trên giang hồ rất ít người biết. <enter>"..name..": Vậy được! Ta đi tìm cô ta. <enter>",1,"Kết thúc đối thoại/middlegoon2")
	elseif (( Uworld1002 == 180 ) or ( Uworld1002 == 190 )) and ( GetLevel() >= 50 ) then
		nt_setTask(1002,190)
		Describe(DescLink_FuNanBin.."<#>: Chiến thương 'Long Đoạn' trong 'Thiên Hoàng Bát Khí' từng là Trấn bang chi bảo của Thiên Vương Bang, đáng tiếc sau đó bị kẻ lạ cướp đi. Thiên Vương Bang là 1 phần quan trọng của Lâm Uyên Nhai,hơn nữa Bang chủ Dương Anh là Chủ nhân của Lâm Uyên Nhai. Gần đây nghe nói chuyện này có liên quan đến Hàn Giang Độc Điếu Tẩu. Người này có cống hiến rất nhiều cho Thiên Vương, chủ nhân của họ không muốn đích thân ra tay! Ngươi có thể đảm nhận việc này không? <enter>",1,"Kết thúc đối thoại/middlegoon3")
	elseif (( Uworld1002 == 240 ) or ( Uworld1002 == 250 )) and ( GetLevel() >= 60 ) then
		nt_setTask(1002,250)
		Describe(DescLink_FuNanBin.."<#>: Đại sự chẳng lành, theo mật thám hồi báo, Tổ chức bí mật Chính phái Tầm Long Hội thu thập được 2 Thần khí, nếu để bọn họ có đủ bộ kế hoạch của chúng ta sẽ không có ngày hoàn thành.Vì hy vọng của bá tánh, ngươi nhất định phải đoạt lại Thần khí bị Mạc Sầu đưa cho Không Tịch. Hắn đang ở trong Thiếu Lâm Tự. Hãy tìm hắn đoạt lại bảo khí. Hy vọng của Lâm Uyên Nhai nằm trong tay người! <enter>",1,"Kết thúc đối thoại/middlegoon4")
		end 
end 

function middlegoon1()
	AddOwnExp(10000)
	nt_setTask(1002,80)
	Msg2Player("Phó Nam Băng bảo bạn đi Khoái Hoạt Lâm đánh bại Lư Thiện Tượng.")
end

function middlegoon2()
	AddOwnExp(15000)
	nt_setTask(1002,130)
	Msg2Player("Phó Nam Băng bảo bạn đi Thúy Yên môn tìm Lệ Thu Thủy.")
end

function middlegoon3()
	AddOwnExp(30000)
	nt_setTask(1002,200)
	Msg2Player("Phó Nam Băng bảo bạn đi Thiên Vương Bang tìm Hàn Giang Độc Điếu Tẩu.")
end

function middlegoon4()
	AddOwnExp(50000)
	nt_setTask(1002,260)
	Msg2Player("Phó Nam Băng bảo bạn đi Thiếu Lâm Tự tìm Không Tịch Đại Sư.")
end
