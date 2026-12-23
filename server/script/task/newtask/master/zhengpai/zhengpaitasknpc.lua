-------------------------------------------------------------------------
-- FileName		:	路人_莫愁.lua
-- Author		:	xiaoyang
-- CreateTime	:	2004-12-27 22:53:08
-- Desc			:	
-------------------------------------------------------------------------

Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\master\\master_head.lua")
Include("\\script\\task\\newtask\\master\\nexttask.lua")
Include("\\script\\task\\newtask\\master\\newtaskprize.lua")

function mochou()
	Uworld1001 = nt_getTask(1001)  --正派
	local name = GetName()  
	if ( Uworld1001 == 10 ) or ( Uworld1001 == 20 )then
		nt_setTask(1001,20) 
		Describe(name.."<#>: Xin hỏi người có phải là."..DescLink_MoChou.."<#>? <enter>Vị đây là...?<enter>"
				..name.."<#>: Ta có bức thư này, người xem qua sẽ biết. <enter>Mạc Sầu nhận thư.  Trong thư có độc! <enter>"
				..name.."<#>: Cái gì? <enter>Ngươi.Ngươi thật ác độc! Nói! Ai phái ngươi đến? <enter>"
				..name.."<#>: Ta không muốn tiết lộ danh tính người đó! <enter> Tốt! Ngươi không nói, hôm nay đừng hòng rời khỏi đây! <enter>"
				..name.."<#>: Cho dù có bỏ mạng nơi đây ta cũng không tiết lộ danh tính hắn. <enter> Ta ở bến tàu ngoài thành đợi ngươi! Có bản lĩnh hãy đến đó! <enter>",
				1,"Kết thúc đối thoại/Uworld1001_finish1")
	elseif ( Uworld1001 == 40 ) or ( Uworld1001 == 50 )then
		nt_setTask(1001,50)
		Describe(name.."<#>: Không ngờ võ nghệ ngươi thật cao cường. <enter>"
				..DescLink_MoChou.."<#>: Ngươi còn không nói, ta sẽ phế võ công của ngươi, có nói hay không?<enter>"
				..name.."<#>: Không nói.<enter>Mạc Sầu:......<enter>"
				..name.."<#>:  Ngươi giết ta đi. <enter> Thật không ngờ, thủ hạ của Long Ngũ lại gan dạ như vậy. <enter>"
				..name.."<#>: Ngươi tưởng đe dọa là ta sợ ư? <enter>ái chà! Bằng hữu! Ta đây chỉ thử ngươi mà thôi. Không tin ngươi tự xem thư đi sẽ rõ. <enter>"
				..name.."<#>:......Rốt cuộc là chuyện gì vậy? <enter>Vì muốn xem Các hạ có phải là người đáng để giao phó chuyện lớn không. <enter>"
				..name.."<#>: Chuyện lớn?<enter>Đúng vậy, nói ra dài lắm. Gần đây Thiên Hoàng Long Khí mất tích đã lâu đã tái xuất giang hồ. Đó là một bộ áo giáp tuyệt thế. Năm xưa tần Thủy Hoàng tấn công Lục quốc, triệu tập thợ rèn bảy nước đúc thành ở Hàm Dương. <enter>"
				..name.."<#>: Có loại bảo vật thế sao? Ta không biết gì cả. <enter> Tin này từ hoàng cung truyền ra. Bộ áo giáp này ứng với thiên mệnh, ai cũng muốn có nó, thật không biết còn chuyện gì xảy ra nữa? <enter>"
				..name.."<#>: Nhưng ngay sau khi đúc thành công thì Tần triều lập tức bị diệt vong, xem ra vật này cũng chnẳg tốt làmh gì! <enter>Mạc Sầu: Nói cũng có lý! <enter>"
				..name.."<#>: Còn muốn giải thích gì nữa? <enter> Ta không biết nhiều đâu! Chỉ biết rằng vì bảo khí này mà Kim quốc đã phái rất nhiều cao thủ đến Trung Nguyên.<enter>"
				..name.."<#>: Không biết vật chết người này có gì đặc biệt không? <enter> Có nó rồi mới trả lời được <enter>"
				..name.."<#>: Việc này liên quan gì đến ta? <enter> Ta muốn ngươi giúp ta. <enter>"
				..name.."<#>: Giúp thế nào?<enter> Ta muốn giúp 1 người, cứu 1 người. <enter>"
				..name.."<#>: Giúp ai?Cứu ai? <enter>Ngươi bây giờ công lực còn yếu, chờ ngươi khá hơn, ta sẽ tự tìm ngươi. <enter>"
				..name.."<#>: Cô đã là bạn của Ngũ Gia, ta nhất định giúp. <enter>Lúc rảnh có thể đến tìm Ngạo Vân Tông, ông ta là thủ lĩnh Tầm Long Hội, có thể sẽ chỉ dạy nhiều cho ngươi! <enter>"
				..name.."<#>: Được! Vậy tại hạ xin cáo từ. <enter>Khoan đã, đây là Mạc Xảo Nhi em ta, vừa xuống núi học nghệ, sau này hai ngươi hãy thường xuyên liên lạc. <enter>",
				1, "Đối thoại với Mạc Xảo Nhi/Uworld1001_talk")
	elseif (( Uworld1001 == 60 ) or ( Uworld1001 == 70 )) and ( GetLevel() >= 30 ) then
		Talk(1, "mastertask", "Cố gắng lên")
	elseif ( Uworld1001 == 110 ) or ( Uworld1001 == 120 ) then
		nt_setTask(1001,120)
		Talk(1, "Uworld1001_finish3", "<#> Đây không phải là Hoàng Kim Lân sao?"..name.."<#> Bản lĩnh của ngươi cũng không tệ.")
	elseif (( Uworld1001 == 130 ) or ( Uworld1001 == 140 )) and ( GetLevel() >= 40 ) then
		Talk(1, "mastertask", "Cố gắng lên")
	elseif ( Uworld1001 == 180 ) or ( Uworld1001 == 190 )then
		nt_setTask(1001,190)
		Talk(1, "Uworld1001_finish4", "<#> Cửu Hiện Chi Chỉ!"..name.."<#>, ta quả nhiên không nhìn lầm người.")
	elseif (( Uworld1001 == 200 ) or ( Uworld1001 == 210 )) and ( GetLevel() >= 50 ) then
		Talk(1, "mastertask","Cố gắng lên")
	elseif ( Uworld1001 == 300 ) or ( Uworld1001 == 310 ) then
		nt_setTask(1001,310)
		Describe(name.."<#>: Không có gì để nói! Giao Mạc Sầu ra đây! <enter>"
				..DescLink_ShenMiRen.."<#>: Ngươi cho rằng ta bắt Mạc Sầu đi? <enter>"
				..name.."<#>: Chẳng lẽ không phải sao! <enter>Ai chà! Ngươi hiểu lầm rồi. <enter>"
				..name.."<#>: ý của ngươi là...? <enter> Ta là chủ nhân của Tầm Long Hội, Mạc Sầu được ta giải cứu,  nay đang ở Tương Dương trị thương. <enter>"
				..name.."<#>: Còn muốn nói nhảm nữa? <enter>"
				..name.."<#> Không được vô lễ! Vị này là Chủ nhân Tầm Long hội--Nam Cung Phi Vân! <enter>",
				1, "Đối thoại với Mạc Sầu/Uworld1001_talk5")
	else
		Describe(DescLink_MoChou.."<#>: Giang hồ là gì? Ngày mai sẽ ra sao? Cuối cùng ta tranh hùng tranh bá, tay nhuốm bao nhiêu máu là vì cái gì?", 
				1, "Kết thúc đối thoại/no")
	end
end

---------------------------------------莫巧儿------------------------------------------------
function moqiaoer()
	Uworld1001 = nt_getTask(1001)  --正派
	local name = GetName()  
	if ( Uworld1001 == 10 ) or ( Uworld1001 == 20 )then
		nt_setTask(1001,20) 
		Describe(name.."<#>: Xin hỏi người có phải là."
			..DescLink_MoChou.."<#>? <enter>Vị đây là...?<enter>"
			..name.."<#>: Ta có bức thư này, người xem qua sẽ biết. <enter>Mạc Sầu nhận thư.  Trong thư có độc! <enter>"
			..name.."<#>: Cái gì? <enter>Ngươi.Ngươi thật ác độc! Nói! Ai phái ngươi đến? <enter>"
			..name.."<#>: Ta không muốn tiết lộ danh tính người đó! <enter> Tốt! Ngươi không nói, hôm nay đừng hòng rời khỏi đây! <enter>"
			..name.."<#>: Cho dù có bỏ mạng nơi đây ta cũng không tiết lộ danh tính hắn. <enter> Ta ở bến tàu ngoài thành đợi ngươi! Có bản lĩnh hãy đến đó! <enter>",
			1,"Kết thúc đối thoại/Uworld1001_finish1")
	elseif ( Uworld1001 == 40 ) or ( Uworld1001 == 50 )then
		nt_setTask(1001,50)
		Describe(name.."<#>: Không ngờ võ nghệ ngươi thật cao cường. <enter>"
			..DescLink_MoChou.."<#>: Ngươi còn không nói, ta sẽ phế võ công của ngươi, có nói hay không?<enter>"..name.."<#>: Không nói.<enter>Mạc Sầu:......<enter>"
			..name.."<#>:  Ngươi giết ta đi. <enter> Thật không ngờ, thủ hạ của Long Ngũ lại gan dạ như vậy. <enter>"
			..name.."<#>: Ngươi tưởng đe dọa là ta sợ ư? <enter>ái chà! Bằng hữu! Ta đây chỉ thử ngươi mà thôi. Không tin ngươi tự xem thư đi sẽ rõ. <enter>"
			..name.."<#>:......Rốt cuộc là chuyện gì vậy? <enter>Vì muốn xem Các hạ có phải là người đáng để giao phó chuyện lớn không. <enter>"
			..name.."<#>: Chuyện lớn?<enter>Đúng vậy, nói ra dài lắm. Gần đây Thiên Hoàng Long Khí mất tích đã lâu đã tái xuất giang hồ. Đó là một bộ áo giáp tuyệt thế. Năm xưa tần Thủy Hoàng tấn công Lục quốc, triệu tập thợ rèn bảy nước đúc thành ở Hàm Dương. <enter>"
			..name.."<#>: Có loại bảo vật thế sao? Ta không biết gì cả. <enter> Tin này từ hoàng cung truyền ra. Bộ áo giáp này ứng với thiên mệnh, ai cũng muốn có nó, thật không biết còn chuyện gì xảy ra nữa? <enter>"..name.."<#>: Nhưng ngay sau khi đúc thành công thì Tần triều lập tức bị diệt vong, xem ra vật này cũng chnẳg tốt làmh gì! <enter>Mạc Sầu: Nói cũng có lý! <enter>"
			..name.."<#>: Còn muốn giải thích gì nữa? <enter> Ta không biết nhiều đâu! Chỉ biết rằng vì bảo khí này mà Kim quốc đã phái rất nhiều cao thủ đến Trung Nguyên.<enter>"..name.."<#>: Không biết vật chết người này có gì đặc biệt không? <enter> Có nó rồi mới trả lời được <enter>"
			..name.."<#>: Việc này liên quan gì đến ta? <enter> Ta muốn ngươi giúp ta. <enter>"
			..name.."<#>: Giúp thế nào?<enter> Ta muốn giúp 1 người, cứu 1 người. <enter>"
			..name.."<#>: Giúp ai?Cứu ai? <enter>Ngươi bây giờ công lực còn yếu, chờ ngươi khá hơn, ta sẽ tự tìm ngươi. <enter>"
			..name.."<#>: Cô đã là bạn của Ngũ Gia, ta nhất định giúp. <enter>Lúc rảnh có thể đến tìm Ngạo Vân Tông, ông ta là thủ lĩnh Tầm Long Hội, có thể sẽ chỉ dạy nhiều cho ngươi! <enter>"..name.."<#>: Được! Vậy tại hạ xin cáo từ. <enter>Khoan đã, đây là Mạc Xảo Nhi em ta, vừa xuống núi học nghệ, sau này hai ngươi hãy thường xuyên liên lạc. <enter>",1,"Đối thoại với Mạc Xảo Nhi/Uworld1001_talk")
	elseif (( Uworld1001 == 60 ) or ( Uworld1001 == 70 )) and ( GetLevel() >= 30 ) then
		Talk(1, "mastertask", "Cố gắng lên")
	elseif ( Uworld1001 == 110 ) or ( Uworld1001 == 120 ) then
		nt_setTask(1001, 120)
		Talk(1, "Uworld1001_finish3", "<#> Đây không phải là Hoàng Kim Lân sao?"..name.."<#> Bản lĩnh của ngươi cũng không tệ.")
	elseif (( Uworld1001 == 130 ) or ( Uworld1001 == 140 )) and ( GetLevel() >= 40 ) then
		Talk(1,"mastertask","Cố gắng lên")
	elseif ( Uworld1001 == 180 ) or ( Uworld1001 == 190 )then
		nt_setTask(1001,190)
		Talk(1,"Uworld1001_finish4","Cửu Hiện Chi Chỉ!<#> "..name.."<#>, ta quả nhiên không nhìn lầm người.")
	elseif (( Uworld1001 == 200 ) or ( Uworld1001 == 210 )) and ( GetLevel() >= 50 ) then
		Talk(1,"mastertask","Cố gắng lên")
	elseif ( Uworld1001 == 300 ) then
		nt_setTask(1001,310)
		Describe(name.."<#>: Không có gì để nói! Giao Mạc Sầu ra đây! <enter>"
			..DescLink_ShenMiRen.."<#>: Ngươi cho rằng ta bắt Mạc Sầu đi? <enter>"
			..name.."<#>: Chẳng lẽ không phải sao! <enter>Ai chà! Ngươi hiểu lầm rồi. <enter>"
			..name.."<#>: ý của ngươi là...? <enter> Ta là chủ nhân của Tầm Long Hội, Mạc Sầu được ta giải cứu,  nay đang ở Tương Dương trị thương. <enter>"
			..name.."<#>: Còn muốn nói nhảm nữa? <enter>"
			..name.."<#> Không được vô lễ! Vị này là Chủ nhân Tầm Long hội--Nam Cung Phi Vân! <enter>",
			1, "Đối thoại với Mạc Sầu/Uworld1001_talk5")
	else
		Describe(DescLink_MoQiaoEr.."<#>: Thật tội cho Mạc tỷ tỷ, chính tỷ đã nuôi ta khôn lớn. Ta biết tỷ yêu một người, nhưng tỷ chưa từng nhắc đến tên người đó.",1,"Kết thúc đối thoại/no")
	end
end

----------------------------------------公子笑-----------------------------------------------
function gongzixiao()
	Uworld1001 = nt_getTask(1001)
	local name = GetName()  
	if ( Uworld1001 == 80 ) or ( Uworld1001 == 90 ) then
		nt_setTask(1001,90)
		Describe(name.."<#>: Tiếu Công Tử.<enter>"
				..DescLink_GongZiXiao.."<#>:Xin lỗi! Tại hạ phải ở bên linh cữu của vong thê, bất luận thế nào chờ qua tang kỳ hãy nói. <enter>"
				..name.."<#>: Đừng quá đau buồn, nhưng chuyện này rất hệ trọng, nói xong ta sẽ đi ngay.<enter> Lời ta nói sẽ không thay đổi, ngươi về đi! <enter>"
				..name.."<#>: Công Tử! Tại hạ đến đây vì Hoàng Kim Lân! <enter>Ha ha ha ha.......<enter>"
				..name.."<#>: Công Tử......<enter> Hoàng Kim Lân, lại là Hoàng Kim Lân. Chính vì nó mà ta tán gia bại sản, th6n bại danh liệt hư thế này! <enter>"
				..name.."<#>: Công Tử......<enter> Hoàng Kim Lân ta đã đưa cho thủ hạ Giới Lưu Phong giữ. Y đang ở tầng 1 Dược Vương động, nếu có thể đánh thắng hắn, Hoàng Kim Lân tùy ngươi lấy. <enter>"
				..name.."<#>: Đa tạ Công tử! Xin đừng quá đau buồn! <enter> Bạn trẻ! Vì thứ này mà ta phải mất đi một mgười thân! Sau này ngươi sẽ hiểu! <enter>",
				1,"Kết thúc đối thoại/taskfinish2")
	else 
		Describe(DescLink_GongZiXiao.."<#>: Giang hồ tranh danh đoạt lợi. Để có chút danh tiếng ai cũng phải trả một cái giá. Tiếc thay cái giá mà ta phải trả chính là vợ của ta! Ôi! ái thê ơi...!",1,"Kết thúc đối thoại/no")
	end
end

----------------------------------------夏无且--------------------------------------------------

function xiawuqie()
	Uworld1001 = nt_getTask(1001)
	local name = GetName()  
	if ( Uworld1001 == 150 ) or ( Uworld1001 == 160 ) then
		nt_setTask(1001,160)
		Describe(name.."<#>: Người là Hạ Vô Thả?<enter>"..DescLink_XiaWunQie.."<#>: Chính ta.<enter>"
				..name.."<#>: Ta là người của Tầm Long Hội. <enter> Tại sao ta chưa thấy qua ngươi. <enter>"
				..name.."<#>: Không cần thấy ta, chỉ cần biết nó là được. <enter>lệnh bài đã mất<enter> Ngươi là người của Mạc Sầu? <enter>"
				..name.."<#>: Tại sao ta đến Hạ tiên sinh chắc đã rõ. <enter>Ta biết. Dương Châu mọi thứ bình thường! Mời ngồi! Ta đã chuẩn bị thức ăn. <enter>"
				..name.."<#>: Hạ tiên sinh đừng quanh co nữa, ông biết Thiên Hoàng Long Khí chứ?<enter> Đương nhiên biết.<enter>"
				..name.."<#>: Xuất hiện ở Dương Châu ông tại sao lại không biết chứ? <enter>  Vậy à, ta chưa nghe qua tin này. <enter>"
				..name.."<#>: Hạ tiên sinh không cần che giấu, ta đã sớm biết 'Cửu Hiện Chi Chỉ' trên tay ông! Giao ra đây đi. <enter> Sầu cô nương đã biết việc này rồi. <enter>"
				..name.."<#>: Hạ tiên sinh, ta cho ông một con đường sống. Nếu bây giờ giao ra thì còn kịp đấy. <enter> Nếu ta không nói thì sao? <enter>Hạ Vô Thả bị bạn đánh gục.<enter>"
				..name.."<#>: Nói đi.<enter> Thôi rồi! Là Hạ mỗ bất nghĩa trước, ngươi lên tầng 3 Điểm Thương Sơn đi, ta đã đưa cho huynh đệ ta Tử Đao Hiệp giữ rồi. <enter>"
				..name.."<#>: Hạ tiên sinh, hôm nay người chức cao quyền trọng, ta không biết tại sao ngươi thấy lợi quên nghĩa. <enter> Ha ha ha ha! Ngươi quá xem thường Hạ mỗ rồi. <enter>",
				1, "Kết thúc đối thoại/taskfinish4")
	else
		Describe(DescLink_XiaWunQie.."<#>: Chuyện mà cả đời người muốn làm chỉ có vài chuyện làm được, làm không thành có một số người tự nguyện bỏ đi, ta thì không!", 1, "Kết thúc đối thoại/no")
	end
end

---------------------------------------孟凡---------------------------------------------------------

function mengfan()
	Uworld1001 = nt_getTask(1001)
	local name = GetName()  
	if ( Uworld1001 == 220 ) or ( Uworld1001 == 230 ) then
		nt_setTask(1001,230)
		Describe(name.."<#>: Người là Mạnh Phàm đại thúc phải không?<enter>"..DescLink_MengFan.."<#>: Vị đây là...? <enter>"
				..name.."<#>: Người của Tầm Long Hội. <enter> Tầm Long Hội là cái gì?<enter>"
				..name.."<#>: Có thể Mạnh Phàm không biết Tầm Long Hội?!"
				..name.."<#>: à, ta đùa chút thôi. Ông chắc biết Mạc Sầu?......<enter> Khoan đã! Tầm Long Hội là cái gì, Mạc Sầu là ai? Các hạ có phải đã nhận lầm người rồi. <enter>"
				..name.."<#>: Mạnh Đại thúc, ông không tin ta à? <enter>Mạnh Phàm: Ta thật sự không biết ngươi đang nói cái gì. <enter>"
				..name.."<#>:Mạc Sầu một đám Hắc Y nhân bắt đi, Thiên Hoàng Long Khí mất tích! Nếu ông không tin, có thể dùng bồ câu truyền tin tìm Xảo Nhi cô nương đối chứng!<enter> Mạc Sầu bị bắt cóc? Xảy ra lúc nào vậy.<enter>"
				..name.."<#>: Mới đây thôi! <enter> Chuyện này xảy ra quá đột ngột, ngươi hãy đến Hưởng Thủy động đánh bại Oán Độc, nếu đem được thủ cấp hắn về ta mới tin. <enter>",
				1, "Kết thúc đối thoại/taskfinish6")
	elseif ( Uworld1001 == 250 ) or ( Uworld1001 == 260 ) then
		nt_setTask(1001,260)
		Describe(name.."<#>: Mạnh đại thúc, thủ cấp ở đây, ông tin chưa, mọi việc không nên chậm trễ.<enter>"
				..DescLink_MengFan.."<#>: Bạn trẻ! Ta đã hiểu lầm. Ta đã phái thuộc hạ đi điều tra. Ta tin chuyện này có liên quan đến Tầm Long Hội. <enter>"
				..name.."<#>: Chủ nhân? Chủ nhân là ai? <enter> Việc này, thứ lỗi ta không thể nói......Ta chỉ có thể cho ngươi biết, hắn là người mà trên giang hồ tưởng rằng đã chết. <enter>"
				..name.."<#>: Đã sớm chết rồi?<enter>Mạnh Phàm: Mọi việc ngươi điều tra rõ rồi báo cho ta biết,chuyện này không nên chậm trễ. <enter>"
				..name.."<#>: Có chuyện gì lập tức báo ta biết.<enter> Nhất định. Xảo Nhi ở đó, ngươi không cần quay về, ta đã sắp xếp ổn thỏa. <enter>",
				1, "Kết thúc đối thoại/taskfinish7")
	elseif ( Uworld1001 == 270 ) or ( Uworld1001 == 280 ) then
		Talk(1,"mastertask","Đẳng cấp của ngươi đã cao thế rồi à?")
	else
		Describe(DescLink_MengFan.."<#>: Ai cũng nói ta rất giỏi, thật ra cũng chẳng có gì. Duy có điều làm ta hài lòng ước mơ lúc trẻ đã thành hiện thực.",1,"Kết thúc đối thoại/no")
	end
end

-------------------------------------------------------------------------------------------------------------
function no()
end


function Uworld1001_finish1()
	DelItem(455)
	AddOwnExp(5000)
	nt_setTask(1001,30)   --环节二end
	Msg2Player("Mạc Sầu bảo bạn ra bến tàu ngoài thành gặp cô ta.")
end

function Uworld1001_finish2()
	AddOwnExp(5000)
	AddSkillState( 509, 1, 0, 180);
	prize()
	ex_add_zl_level20();
	Msg2Player("Mạc Sầu nói sau này sẽ tìm bạn.")
	Talk(1,"mastertask","Cố gắng lên")
end

function Uworld1001_finish3()
	AddOwnExp(10000)
	
	AddSkillState( 509, 1, 0, 180);
	prize()
	ex_add_zl_level30();
	Msg2Player("Mạc Sầu nói sau này sẽ tìm bạn")
	Talk(1,"mastertask","Cố gắng lên")
end

function Uworld1001_finish4()
	AddOwnExp(20000)
	
	AddSkillState( 509, 1, 0, 180);
	prize()
	ex_add_zl_level40();
	Msg2Player("Mạc Sầu nói sau này sẽ tìm bạn. Cô ta sẽ giúp bạn tiến hành tẩy tủy, bây giờ bạn cơ hội sửa điểm kỹ năng. Nếu bạn không thuộc phe chính phái sẽ không được cơ hội này.")
	Talk(1,"mastertask","Cố gắng lên")
end

function Uworld1001_talk()
	local name = GetName()  
	Describe(DescLink_MoQiaoEr.."<#>: Chào!<enter>"
	..name.."<#>: Chào! Sau này mong muội muội giúp đỡ nhiều! <enter> Khách sáo!<enter>"
	..name.."<#>:Ơ!<enter>",1,"Kết thúc đối thoại/Uworld1001_finish2") 
end

function Uworld1001_talk5()
	local name = GetName()  
	Describe(name.."<#>: Nam Cung......Phi Vân. Là Nam Cung đại hiệp nhiều năm trước bị Thiên Nhẫn Giáo chủ đời trước đánh rơi xuống vực! <enter>"
	..DescLink_MoChou.."<#>: Đúng vậy.<enter>"
	..name.."<#>:<#> Là ta sai. <enter> Không cần áy náy! Ngươi cũng lo lắng cho an nguy của Mạc Sầu. <enter>"
	..name.."<#>: Cám ơn người đã hiểu, Nam Cung Đại Hiệp! <enter> Ta bị đám Hắc Y nhân bắt đi, chính Sư phụ cứu ta.<enter>"
	..name.."<#>: Những người đó là ai? <enter> Ta không rõ, nhưng nghi ngờ là cao thủ của Lâm Uyên Nhai làm. <enter>"
	..name.."<#>: Là tổ chức gì? <enter> Là tổ chức sát thủ giữa trung lập. <enter>"
	..name.."<#>: Bọn họ vì Long Khí? <enter> Đúng, họ muốn thu thập đủ Long Khí, để giải cứu Bang chủ Phu nhân Hoàn Nhan Nhược Tuyết. <enter>"
	..name.."<#>:à! Nhược Tuyết phu nhân năm đó đã......? <enter> à! Phu nhân chưa chết, chỉ bị giam ở một nơi bí mật. Chỉ có tìm đủ Long Khí, lấy được bản đồ nơi đó mới có thể giải cứu Phu nhân. <enter>",
	1,"Đối thoại với Nam Cung Phi Vân/Uworld1001_talk6")
end

function Uworld1001_talk6()
	local name = GetName()  
	Describe(name.."<#>:Nam Cung Đại Hiệp.<enter>"
	..DescLink_NanGongFeiYun.."<#>: Ta đã nghe Sầu Nhi kể ngươi đã giúp Tầm Long Hội. Ta không có gì để báo đáp, cảm thấy rất hổ thẹn. <enter>"
	..name.."<#>:Nam Cung Đại Hiệp đừng lo lắng, ta nhất định tìm được Phu nhân. <enter> Ta mà là Đại hiệp gì? Ngay cả vợ cũng không cứu được. <enter>Chủ nhân, người lại than ngắn thở dài gì vậy. Chúng ta phải đi thôi. <enter>",
	1,"Lại đối thoại với Mạc Sầu/Uworld1001_talk7")
end

function Uworld1001_talk7()
	local name = GetName()  
	Describe(name.."<#>:......Mạc Sầu, có phải cô thích Nam Cung Đại Hiệp. <enter>"
	..DescLink_MoChou.."<#>: Nói bậy, ngươi lại nhiều chuyện nữa, người ta thân với ngươi lắm sao? <enter>"
	..name.."<#>: Ha ha ha.<enter>Ha ha ha, giống y như hắn, hai tên đại ngốc. <enter>"
	..name.."<#>: Ha ha ha.<enter> Ta sẽ cùng Chủ nhân đến  Thiên Long tự một chuyến, ngươi hãy về gặp Long Ngũ. Ta sẽ liên lạc sau. <enter>"
	..name.."<#>: Được! Mong mọi người vui vẻ. <enter> Cám ơn ngươi đã giúp đỡ trong thời gian qua, ta sẽ không quên ngươi. <enter>",
	1,"Kết thúc đối thoại/Uworld1001_finish10")
end

function Uworld1001_finish10()
	AddOwnExp(90000)
	nt_setTask(1001,320)
	AddSkillState( 509, 1, 0, 180);
	ex_add_zl_level60();
	Msg2Player("Mạc Sầu sẽ cùng Nam Cung Phi Vân đến Thiên Long tự giải quyết một số chuyện, bạn hãy về gặp Long Ngũ ")
end

function taskfinish2()
	AddOwnExp(10000)
	nt_setTask(1001,100)
	Msg2Player("Công Tử Tiếu bảo bạn đi tầng 1 Dược Vương động tìm thuộc hạ Giới Lưu Phong.")
end

function taskfinish4()
	AddOwnExp(15000)
	nt_setTask(1001,170)
	Msg2Player("Bạn lên Điểm Thương Sơn tìm Tử Đao Hiệp.")
end

function taskfinish6()
	AddOwnExp(30000)
	nt_setTask(1001,240)
	Msg2Player("Mạnh Phàm bảo bạn đến Hưởng Thủy động tiêu diệt Oán Độc, đem thủ cấp hắn về.")
end

function taskfinish7()
	AddOwnExp(40000)
	
	AddSkillState( 509, 1, 0, 180);
	prize()
	ex_add_zl_level50();
	Msg2Player("Mạnh Phàm bảo bạn luyện tập thêm, y sẽ đi hỏi thăm tung tích Mạc Sầu, khi có tin sẽ báo cho bạn biết.")
	Talk(1,"mastertask","Cố gắng lên")
end
