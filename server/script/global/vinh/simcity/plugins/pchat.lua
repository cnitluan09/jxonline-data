SimCityChat = {}

SimCityChat.chatCollection = {

	"Chà, đông quá nhỉ!",
	"Thèm ăn kẹo hồ lô quá :L",
	"Thằng An thiếu tiền chưa trả",

	"Kỳ này kéo hội đánh nó mới được",
	"Thằng kia có tiền đấy",

	"Trốn đằng nào với ông",

	"Hôm nay trời mát nhỉ",

	"Quán cháo lòng ngon quá :)",
	"Thằng nào đánh lén tao :@",
	"ks = ds",

	"Dang ra! Dang ra!",

	"Không biết quan binh ở đâu",

	"Cô nương kia xinh thật",
	"ủa gì dạ",

	"Hủ tiếu ngon nhỉ",

	"Tương Dương này có gì vui?",

	"Đừng để tao gặp :@",

	"Tôi bị móc túi rồi :L",

	"Hết tiền rồi sao giờ?",

	"Đường xa mệt quá",

	"Tiệm vũ khí ở đâu nhỉ ?",

	"Làm sao luyện skill ta?",

	"Nghe nói Dương Châu đang mưa",

	"Mình bị bệnh rồi",

	"Thành Đô Lâm An Đại Lý ta tìm nàng",

	"Tìm em giữa Dương Châu chiều mưa",

	"Đi đu đưa đi",

	"Con Siêu Quang kia đẹp quá",

	"Bộ HKMP kia vip nhỉ",

	"ép 6 dòng mà xịt hoài :L",

	"Đánh hoài không thắng nổi",

	"Mua võ lâm mật tịch đây!!!!",

	"Ai bán bk NMC ko?",

	"Bán Thủy Tinh đây!!!",

	"Thèm nước mía quá!!!",

	"Nguy hiểm! Chạy lẹ!",

	"Tôi không thể hát live!",
	"Buồn làm chi em ơi !",

	"Ai ve chai dép đứt thao nhôm bán hôn ?",
	"Xin đừng hôn tôi",

	"Tao ghim nó nãy giờ",

	"Hay là mình giật tiền nó nhỉ",

	"Mùa đào năm nay đẹp thật",

	"Lại hết tiền rồi",

	"Nha môn tháng này chưa phát lương",

	"Quán trà Ô Long thật nhạt nhẽo",

	"Đường hôm nay vắng các cô nương nhỉ",

	"Nghe nói Liễu Thanh Thanh đang ở gần đây",

	"Hình như Huyền Giác Đại Sư mới vừa đi qua",

	"Có nên cướp nha môn không nhỉ ?",

	"Tình hình Tống Kim có vẻ căng đây",

	"Giang hồ đồn rằng có kẻ thành lập ác Nhân Cốc",

	"Thèm bánh bao quá",

	"Đau bụng quá",

}

SimCityChat.chatCollectionFight = {
	"Ngon nhào vô!",
	"Đường này do ta mở!",
	"Mau đóng tiền bảo kê!",
	"Cho xin tí bánh mì!",
	"A thằng này láo!",
	"Thằng nào dám đánh tao!",
	"Đứa nào cắn lén ông!",
	"Nguy hiểm! Chạy lẹ!",
	"Mày hả nhóc!",
	"Đứa nào dám qua đây kiếm ăn!",
	"Anh em đâu xông lên !",
	"Hốt nó!"
}	




-- General Helpers
function SimCityChat:getChat()
    return self.chatCollection[random(1, getn(self.chatCollection))]
end
function SimCityChat:getChatFight()
    return self.chatCollectionFight[random(1, getn(self.chatCollectionFight))]
end
