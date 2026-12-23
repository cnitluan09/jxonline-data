CP_MAXROUND = 40

CP_HELP_FRESHMAN = {
					"Thi đấu <color=yellow>Võ Lâm kiệt xuất<color> mục đích là vì sự tiến bộ của các Tân Thủ trong giang hồ, tạo cơ hội trao đổi võ nghệ với người chơi khác cùng môn phài, nâng cao kỹ năng võ công của Tân Thủ, tạo sự giao lưu giữa các huynh đệ đồng môn, giúp Tân Thủ quen dần với cuộc sống giang hồ.",
					"<color=yellow>Điều kiện báo danh<color>: Đẳng cấp từ 50 đến 90, đến gặp Sứ giả kiệt xuất để báo danh."..CP_MAXROUND.."trận.",
					"<color=yellow>Thời gian thi đấu<color>: Thi đấu Võ lâm kiệt xuất bắt đầu từ từ ngày 1 tháng 6 năm 2005 đến ngày 10 tháng 6 năm 2005 kết thúc. <color=yellow>20:00<color> bắt đầu đến <color=yellow>23:00<color> kết thúc. Mỗi <color=yellow>3<color> giờ có tổng cộng <color=yellow>9<color> trận. Thời gian báo danh thi đấu của mỗi vòng là 5 phút, thời gian thì đấu là 15 phút.",
					"Thi đấu Võ lâm kiệt xuất căn cứ vào điểm để chọn ra 5 hạng. "..CP_MAXROUND.."Trong trường đấu, thắng 1 trận được 3 điểm, hòa được 1 điểm, thua không có điểm. Đến khi kết thúc, sẽ do hệ thống tự xác định chọn ra 5 người chơi cao điểm nhất của 5 môn phái, phong tặng danh hiệu kiệt xuất Môn phái.",
					"Mỗi người chơi tham gia báo danh trong quá trình tham gia nhận được giải thưởng nhất định. Mỗi lần tham gia 1 vòng sẽ đoạt được giải thưởng nhất định, ngoài ra người chơi còn nhận được những vật phẩm như: Pháo hoa, Huyền Tinh Khoáng Thạch, Phúc Duyên lộ, Tiên Thảo Lộ, Thủy Tinh) "
				}

function help_freshmanmatch()
	Talk( 2, "help_freshmanmatch2", CP_HELP_FRESHMAN[ 1 ], CP_HELP_FRESHMAN[ 2 ])
end

function help_freshmanmatch2()
	Talk( 2, "help_freshmanmatch3", CP_HELP_FRESHMAN[ 3 ], CP_HELP_FRESHMAN[ 4 ])
end

function help_freshmanmatch3()
	Talk( 1, "", CP_HELP_FRESHMAN[ 5 ])
end