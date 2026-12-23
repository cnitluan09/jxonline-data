-- 江南区 临安 路人_临安公差.lua （消灭采花贼任务）
-- By: Dan_Deng(2004-05-27)

Include("\\script\\global\\repute_head.lua")

function main(sel)
	Uworld43 = GetTask(43)
	if (Uworld43 < 10) and (GetLevel() >= 70) and (GetReputeLevel(GetRepute()) >= 6) then
				Say(10713 ,2,"Thái Hoa Tặc thật không thể tha thứ, nay để ta biết được, không thể không xen vào/U43_get","Ta không muốn tham gia/no")
	elseif (Uworld43 == 40) and (HaveItem(381) == 1) then
		Talk(6,"U43_40","Quả nhiên không ngoài dự đoán của ta. Đám tặc Thái Hoa này vốn là bọn ở Lôi Vân trại -do Mạc Không Nguyệt cầm đầu","Là cái tên Mạc Không Nguyệt 'Vạn hoa chúng trung quá; phiến diệp bất thiệp thân' đó sao?!","Chính là hắn! Vốn xuát thân từ một 'hào tộc phú quý', tiêu tiền hoang phí. Sau khi người tiền nhiệm của Lôi Vân trại qua đời, hắn tiếp nhận tổ nghiệp. Nhưng không phát huy được, ngược lại còn giải tán sơn trại, làm một 'lữ tặc độc hành'. Khinh công của hắn tuyệt kỹ, trước giờ chưa ai có thể bắt được. Hắn đã hại không biết bao nhiêu người con gái trinh bạch'. ","Nói như vậy, nghĩa là Sai đại nhân đã dò ra được hành tung của hắn rồi?","Nếu đơn giản như vậy thì ta đã không cần đến ngươi giúp sức. Người này đến - đi khó liệu. Chắc chắn hắn đang muốn đi tìm hai chiếc 'Vân, Lôi thược ' (thược: chìa khóa) này để mở cửa lớn! Ngươi đã có trong tay một chiếc 'Lôi thược'rồi! Theo như ta tính toán thì chiếc còn lại hiện đang ở trong tay của trại chủ Vân Bộ Ưng. ","Ta sẽ đi tìm chiếc còn lại. Không trừ người này thì không biết bao nhiêu cô gái nữa sẽ bị làm nhục")
	elseif (Uworld43 == 80) and (HaveItem(382) == 1) then
		Talk(1,"U43_80","Quả nhiên không ngoài dự đoán của ta, Mạc Không Nguyệt hiện đang ẩn nấp ở trong thành Lâm An này. Ngươi hãy chịu khó tìm cho thật kỹ lưỡng. Theo ta ước đoán thì hắn đang ở quanh vùng Tây Hồ ")
	elseif (Uworld43 == 10) then
		Talk(1,"","Lâu như vậy mà vẫn chưa tìm được tông tích gì của bọn Thái Hoa tặc ư?")
	elseif (Uworld43 == 20) then
		Talk(1,"","Không tìm được doanh trại của chúng à? Nếu tìm được chiếc 'Vân thược' thì tất tìm được nơi bọn chúng đang trú ẩn")
	else
		Talk(1,"","Dưới chân Thiên Tử, sao còn dám phản nghịch! Bất cứ kẻ nào làm càn ở thành Lâm An này, tốt nhất là đừng để rơi vào tay ta")
	end
end;

function U43_get()
	Talk(1,"","Tốt! Theo ta điều tra được thì bọn tặc Thái Hoa này tự cho mình là phong lưu, thích sử dụng quạt. Chúng đã từng xuất hiện ở Thục sơn. Nơi đó vốn là sơn trại của bọn kiếp phỉ Lôi Vân. Trước tiên ngươi hãy vào núi Thục sơn để tìm gặp Lôi Bộ Lang chủ. Hắn tất đã biết chuyện này. Có điều, người này vốn nham hiểm, độc ác. Ngươi phải nên cẩn thận đề phòng")
	SetTask(43,10)
	AddNote("Nhận nhiệm vụ do Công Sai thành Lâm An ủy thác: Tiêu diệt bọn tặc Thái Hoa. Đi dò thám tình hình của chúng. Chúng đã gây ra liên tiếp nhiều vụ án gần đây. ")
	Msg2Player("Nhận nhiệm vụ do Công Sai thành Lâm An ủy thác: Tiêu diệt bọn tặc Thái Hoa. Đi dò thám tình hình của chúng. Chúng đã gây ra liên tiếp nhiều vụ án gần đây. ")
end;

function U43_40()
	SetTask(43,50)
	Msg2Player("Sau đó lại đi tìm Vân Bộ ưng chủ để đoạt lấy chiếcVân thược (chìa khóa) ")
end

function U43_80()
	SetTask(43,90)
	Msg2Player("Tìm nơi Mạc Không Nguyệt đang trú ẩn ở Lâm An ")
end

function no()
end;
