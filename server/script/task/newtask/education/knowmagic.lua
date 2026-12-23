-- 各门派武功路线（无需入门便可了解）
-- BY:xiaoyang (2004-11-30)
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\branch\\branch_head.lua")

function Uworld1000_knowmagic()
	Describe(DescLink_GeDaMenPaiSkills.."<#>:  Võ học không có cảnh giới tối cao. Thật ra võ công các môn phái quan trọng nhất vẫn là siêng năng luyện tập.",11,
	"Nga My phái/Uworld1000_emei",
	"Đường Môn/Uworld1000_tangmen",
	"Thiên Vương Bang/Uworld1000_tianwang",
	"Thiên Nhẫn Giáo/Uworld1000_tianren",
	"Võ Đang phái/Uworld1000_wudang",
	"Thúy Yên môn/Uworld1000_cuiyan",
	"Thiếu Lâm phái/Uworld1000_shaolin",
	"Cái Bang/Uworld1000_gaibang",
	"Côn Lôn phái/Uworld1000_kunlun",
	"Ngũ Độc Giáo/Uworld1000_wudu",
	"Sau sẽ hỏi tiếp/no")
end

function Uworld1000_emei()
	Describe(DescLink_GeDaMenPaiSkills.."<#>:Nga Mi là môn phái do nữ nhi sáng lập.'Nga Mi' vừa là tên gọi của vị sư tổ sáng lập môn phái vừa là thánh địa núi Nga Mi ",4,
	"Kiếm Tông/Uworld1000_emeijianzong",
	"Khí Tông/Uworld1000_emeiqizong",
	"Hỗ trợ /Uworld1000_emeifuzhu",
	"Sau sẽ hỏi tiếp/no")
end

function Uworld1000_tangmen()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Đường môn hùng cứ Xuyên Thục, ám khí và hỏa khí đã lừng danh thiên hạ. Người trong giang hồ nghe đến Đường môn thảy đều biến sắc.",5,
	"Phi Đao/Uworld1000_tangmenfeidao",
	"Nỏ tiễn/Uworld1000_tangmennujian",
	"Phi Tiêu/Uworld1000_tangmenfeibiao",
	"Cạm bẫy/Uworld1000_tangmenxianjing",
	"Sau sẽ hỏi tiếp/no")
end

function Uworld1000_tianwang()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Ngày trước Sở Vương Chung Tương khởi binh tại Động Đình hồ, kháng Kim chống Tống! Về sau Sở Vương bị sát hại, nghĩa quân tôn Dương Yêu làm thủ lĩnh, xưng là Đại Thánh Thiên Vương! Nghĩa quân phát triển thần tốc. Về sau bị Nhạc Phi tiêu diệt. Sau này con gái Dương yêu là Dương Anh trở lại nơi đây, chiêu tập nghĩa quân, nối tiếp nghiệp lớn!",5,
	"Đao Thiên Vương/Uworld1000_daotianwang",
	"Thương Thiên Vương/Uworld1000_qiangtianwang",
	"Chùy Thiên Vương/Uworld1000_chuitianwang",
	"Hỗ trợ /Uworld1000_fuzhutianwang",
	"Sau sẽ hỏi tiếp/no")
end

function Uworld1000_tianren()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Thiên Nhẫn Giáo là tổ chức của Kim Quốc nhằm đối phó với Võ Lâm Nhân sĩ của Tống Quốc, được phong là Tát Mãn Giáo Quốc giáo của Đại Kim, giáo chủ là Kim Quốc Quốc sư Hoàn Nhan Hùng Liệt, cao thủ trong giáo nhiều vô số, còn chiêu mộ thêm phản đồ Chính phái và Tà phái của Tống Quốc",4,
	"Chiến Nhẫn/Uworld1000_zhanren",
	"Ma Nhẫn/Uworld1000_moren",
	"Chú Nhẫn/Uworld1000_zuzhouren",
	"Sau sẽ hỏi tiếp/no")
end

function Uworld1000_wudang()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Võ Đang sơn còn gọi là Thái Hòa sơn, được mệnh danh là:'Trung Quốc đạo giáo danh sơn'. Võ Đang phái được phong là 'Huyền Thiên Trấn Võ Đại Đế'. Võ Đang phái đã có lịch sử lâu đời. Sáng lập môn phái là tổ sư 'Lạp Tháp đạo nhân' Trương Tam Phong",4,
	"Kiếm Tông/Uworld1000_wudangjianzong",
	"Khí Tông/Uworld1000_wudangqizong",
	"Hỗ trợ /Uworld1000_wudangfuzhu",
	"Sau sẽ hỏi tiếp/no")
end

function Uworld1000_cuiyan()
	Describe(DescLink_GeDaMenPaiSkills.."<#>:Là 1 môn phái thần bí ở Vân Nam, tương truyền Tổ sư lập phái là 1 vị nữ hiệp bị tình nhân phụ rẫy, bỏ đi ẩn cư để quên hết sự đời?đã đến vùng núi biên thùy Vân Nam xa xôi hẻo lánh,trên đường đi Người gặp nhiều cô nhi bị bỏ rơi đem về nuôi dưỡng và truyền thụ võ công.Thúy Yên môn và Đường Môn cùng xưng là 'Võ Lâm Nhị Môn', chỉ tiếc là hành tung thần bí nên xưa nay ít Nam tử hán nào được thỏa niềm mong ước.Thúy Yên môn cuối cùng là Thiên đường hay Địa ngục.",4,
	"Đơn Đao/Uworld1000_cuiyandandao",
	"Song đao/Uworld1000_cuiyanshuangdao",
	"Hỗ trợ /Uworld1000_cuiyanfuzhu",
	"Để ta suy nghĩ lại!/no")
end

function Uworld1000_shaolin()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Thiếu Lâm Tự sáng lập từ thời Bắc Ngụy Hiếu Văn Đế Năm Thái Hòa thứ 19 (Công Nguyên năm 495) ",5,
	"Quyền Thiếu Lâm/Uworld1000_quanshaolin",
	"Côn Thiếu Lâm/Uworld1000_gunshaolin",
	"Đao Thiếu Lâm/Uworld1000_daoshaolin",
	"Hỗ trợ /Uworld1000_shaolinfuzhu",
	"Để ta suy nghĩ lại!/no")
end

function Uworld1000_gaibang()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Lịch sử của Cái Bang nói ra rất dài, được mệnh danh Thiên Hạ Đệ Nhất Bang. Cái Bang bang chúng như Ngọa hổ tàng long nhân tài vô số.",4,
	"Chưởng Cái/Uworld1000_zhanggai",
	"Côn Cái/Uworld1000_gungai",
	"Hỗ trợ /Uworld1000_gaibangfuzhu",
	"Để ta suy nghĩ lại!/no")
end

function Uworld1000_kunlun()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Côn Lôn phái ở tận Tây Vực, tuy được sáng lập đã lâu nhưng sau khi Sư Tổ khai phái qua đời, trong phái không có ai là xuất chúng. Mãi cho đến hơn trăm năm trước, Côn Luân phái xuất hiện một vị kỳ nhân. Người này không những tạo được uy danh lừng lẫy trong võ lâm Trung Nguyên mà còn giúp tên tuổi của Côn Luân bắt đầu lan rộng khắp võ lâm.",5,
	"Đao Côn Lôn/Uworld1000_daokunlun",
	"Kiếm Côn Lôn/Uworld1000_jiankunlun",
	"Bùa chú /Uworld1000_zuzhoukunlun",
	"Hỗ trợ /Uworld1000_kunlunfuzhu",
	"Để ta suy nghĩ lại!/no")
end

function Uworld1000_wudu()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Bổn giáo chỉ mới thành lập vài năm nay nhưng phát triển rất mạnh. Ngũ Độc giáo tổ chức nghiêm ngặt, Giáo chủ sáng lập phái Hắc Diện Lang Quân. Ngũ Độc giáo là 1 tổ chức thần bí, người trong giang hồ nghe đến đều biến sắc. Tôn chỉ của Ngũ Độc giáo là 'Lợi ích quyết định bạn thù', có lợi mới làm, không quản bất kể chuyện thị phi chính tà. Ngũ Độc giáo còn có 1 điều là 'Kẻ đắc tội với Ngũ Độc giáo, sẽ chết không toàn thây'.",5,
	"Chưởng độc/Uworld1000_zhangdu",
	"Đao độc/Uworld1000_daodu",
	"Bùa chú /Uworld1000_zuzhouwudu",
	"Hỗ trợ /Uworld1000_wudufuzhu",
	"Để ta suy nghĩ lại!/no")
end

function Uworld1000_emeijianzong()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Kiếm Tông: Nhất Diệp Tri Thu (Nhập môn) , Nga Mi Kiếm Pháp (cấp 10) , Thôi Song Vọng Nguyệt (cấp 30) , Bất Diệt Bất Tuyệt (cấp 60) , Phật Pháp Vô Biên (trấn phái) , Tam Nga Tề Tuyết (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_emeiqizong()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Khí Tông: Phiêu Tuyết Xuyên Vân (Nhập môn) , Nga Mi Chưởng Pháp (cấp 10) , Tứ Tượng Đồng Quy (cấp 30) , Phật Quang Phổ Chiếu (cấp 60) , Phật Pháp Vô Biên (trấn phái) , Phong Sương Toái ảnh (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_emeifuzhu()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Võ công hỗ trợ: Từ Hàng Phổ Độ (cấp 20) , Mộng Điệp (cấp 30) , Lưu Thủy (cấp 40) , Phật Tâm Từ Hữu (cấp 50) , Thanh Âm Phạn Xướng (cấp 60) , Phổ Độ Chúng Sinh (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_tangmenfeidao()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Phi đao: Tích Lịch Đơn (Nhập môn) , Đường Môn ám Khí (cấp 10) , Truy Tâm Tiễn (cấp 30) , Tiểu Lý Phi đao (cấp 60) , Tâm Nhãn (trấn phái) , Nhiếp Hồn Nguyệt ảnh (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_tangmennujian()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Tụ Tiễn: Tích Lịch Đơn (Nhập môn) , Đường Môn ám Khí (cấp 10) , Mạn Thiên Hoa Vũ (cấp 30) , Thiên La Địa Võng (cấp 60) , Tâm Nhãn (trấn phái) , Bạo Vũ Lê Hoa (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_tangmenfeibiao()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Phi Tiêu: Tích Lịch Đơn (Nhập môn) , Đường Môn ám Khí (cấp 10) , Đoạt Hồn Tiêu (cấp 30) , Tản Hoa Tiêu (cấp 60) , Tâm Nhãn (trấn phái) , Cửu Cung Phi Tinh (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_tangmenxianjing()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Cạm bẫy: Địa Diệm Hỏa (cấp 10) , Độc Thích Cốt (cấp 20) , Xuyên Tâm Thích (cấp 30) , Hàn Băng Thích (cấp 40) , Lôi Kích Thuật (cấp 50) , Loạn hoàn Kích (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_daotianwang()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Thiên Vương Đao: Kinh Lôi Trảm (Nhập môn) , Thiên Vương Đao pháp (cấp 10) , Bát Phong Trảm (cấp 30) , Vô Tâm Trảm (cấp 60) , Thiên Vương Chiến ý (trấn phái) , Phá Thiên Trảm (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_qiangtianwang()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Thiên Vương Thương: Hồi Phong Lạc Nhạn (Nhập môn) , Thiên Vương Thương pháp (cấp 10) , Dương Quan Tam Điệp (cấp 30) , Huyết Chiến Bát Phương (cấp 60) , Thiên Vương Chiến ý (trấn phái) , Truy Tinh Trục Nguyệt (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_chuitianwang()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Thiên Vương Chùy: Trảm Long Quyết (Nhập môn) , Thiên Vương Chùy pháp (cấp 10) , Hàng Vân Quyết (cấp 30) , Thừa Long Quyết (cấp 60) , Thiên Vương Chiến ý (trấn phái) , Truy Phong Quyết (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_fuzhutianwang()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Hỗ trợ: Tĩnh Tâm Quyết (cấp 20) , Đoạn Hồn Thích (cấp 40) , Kim Chung Tráo (cấp 50) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_zhanren()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Chiến Nhẫn: Tàn Dương Như Huyết (Nhập môn) , Thiên Nhẫn Mâu Pháp (cấp 10) , Liệt Hỏa Tình Thiên (cấp 30) , Thâu Thiên Hoán Nhật (cấp 60) , Thiên Ma Giải Thể (trấn phái) , Vân Long Kích (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_moren()
	Describe(DescLink_GeDaMenPaiSkills.."<#>:Ma Nhẫn: Đơn Chỉ Liệt Diệm (Nhập môn) , Thiên Nhẫn Đao Pháp (cấp 10) , Thôi Sơn Điền Hải (cấp 30) , Ma Diệm Thất Sát (cấp 60) , Thiên Ma Giải Thể (trấn phái) , Thiên Ngoại Lưu Tinh (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_zuzhouren()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Bùa Chú: Hỏa Liên Phần Hoa (cấp 10) , ảo ảnh Phi Hồ (cấp 20) , Phi Hồng Vô Tích (cấp 30) , Bi Tô Thanh Phong (cấp 40) , Lịch Ma Đoạt Hồn (cấp 50) , Nhiếp Hồn Loạn Tâm (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_wudangjiancong()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Kiếm Tông: Thương Hải Minh Nguyệt (Nhập môn) , Võ Đang Kiếm Pháp (cấp 10) , Kiếm Phi Kinh Thiên (cấp 30) , Tam Hoàn Thao Nguyệt (cấp 60) , Thái Cực Thần Công (trấn phái) , Nhân Kiếm Hợp Nhất (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_wudangqizong()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Khí Tông: Nộ Lôi Chỉ (Nhập môn ) , Võ Đang Quyền Pháp (cấp 10) , Bác Cấp Nhi Phục (cấp 30) , Vô Ngã Vô Kiếm (cấp 60) , Thái Cực Thần Công (trấn phái) , Thiên Địa Vô Cực (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_wudangfuzhu()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Võ công Hỗ trợ:  Thất Tinh Trận (cấp 20) , Thế Vân Tung (cấp 40) , Tọa Vọng Vô Ngã (cấp 50) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_cuiyandandao()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Đơn Đao: Phong Hoa Tuyết Nguyệt (Nhập môn) , Thúy Yên Đao Pháp (cấp 10) , Vũ Đả Lôi Hoa (cấp 30) , Mục Dã Lưu Tinh (cấp 60) , Băng Cốt Tuyết Tâm (trấn phái) , Băng Tung Vô ảnh (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_cuiyanshuangdao()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Song Đao: Phong Quyển Tàn Tuyết (Nhập môn) , Thúy Yên Song Đao (cấp 10) , Phù Vân Tán Tuyết (cấp 30) , Bích Hải Triều Sinh (cấp 60) , Băng Cốt Tuyết Tâm?trấn phái) , Băng Tâm Tiên Tử  cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_cuiyanfuzhu()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Hỗ trợ: Băng Tâm Trái ảnh (cấp 20) , Hộ Thể Hàn Băng (cấp 40) , Tuyết ảnh (cấp 50) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_quanshaolin()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Thiếu Lâm Quyền: Hàng Long Bất Vũ (Nhập môn) , Thiếu Lâm Quyền Pháp (cấp 10) , La Hán Trận (cấp 30) , Long Trảo Hổ Trảo (cấp 50) , Như Lai Thiên Diệp (trấn phái) , Đạt Ma Độ Giang (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_gunshaolin()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Thiếu Lâm Côn: Kim Cang Phục Ma (Nhập môn) , Thiếu Lâm Côn Pháp (cấp 10) , La Hán Trận (cấp 30) , Hoành Tảo Lục Hợp (cấp 50) , Như Lai Thiên Diệp (trấn phái) , Hoành Tảo Thiên Quân (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_daoshaolin()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Thiếu Lâm Đao: Kim Cang Phục Ma (Nhập môn) , Thiếu Lâm Đao Pháp (cấp 10) , La Hán Trận (cấp 30) , Ma Ha Vô Lượng (cấp 50) , Như Lai Thiên Diệp (trấn phái) , Vô Tướng Trảm (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_shaolinfuzhu()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Hỗ trợ: Bất động Minh Vương (cấp 20) , Sư Tử Hống (cấp 40) , Dịch Cân Kinh (cấp 60) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_zhanggai()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Chưởng Cái: Kiến Nhân Thần Thủ (Nhập môn) , Cái Bang Chưởng Pháp (cấp 10) , Giáng Long Chưởng (cấp 30) , Kháng Long Hữu Hối (cấp 50) , Túy Điệp Cuồng Vũ (trấn phái) , Phi Long Tại Thiên (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_gungai()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Côn Cái: Duyên Môn Thác Bát (Nhập môn) , Cái Bang Bổng Pháp (cấp 10) , Đả Cẩu Trận (cấp 30) , Bổng Đả ác Cẩu (cấp 50) , Túy Điệp Cuồng Vũ (trấn phái) , Thiên Hạ Vô Cẩu (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_gaibangfuzhu()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Hỗ trợ: Hóa Hiểm Vi Di (cấp 20) , Hoạt Bất Lưu Thủ (cấp 40) , Tiêu Diêu Công (cấp 60) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_daokunlun()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Đao Côn Lôn: Hô Phong Pháp (Nhập môn) , Đao Côn Lôn pháp (cấp 10) , Nhất Khí Tam Thanh (cấp 30) , Cuồng Phong Sậu Điện (cấp 50) , Sương Ngạo Côn Lôn (trấn phái) , Ngạo Tuyết Tiêu Phong (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_jiankunlun()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Kiếm Côn Lôn: Cuồng Lôi Chấn Địa (Nhập môn) , Kiếm Côn Lôn Pháp (cấp 10) , Thiên Tế Tấn Lôi (cấp 30) , Ngũ Lôi Chính Pháp (cấp 60) , Sương Ngạo Côn Lôn (trấn phái) , Lôi động Cửu Thiên (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_zuzhoukunlun()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Bùa Chú: Thúc Phược Chú (cấp 10) , Ky Bán Phù (cấp 20) , Bắc Minh Đáo Hải (cấp 30) , Khi Hàn Ngạo Tuyết (cấp 40) , Mê Tung ảo ảnh (cấp 50) , Túy Tiên Tá Cốt (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_kunlunfuzhu()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Hỗ trợ: Thanh Phong Phù (cấp 10) , Thiên Thanh Địa Trọc (cấp 30) , Khí Tâm Phù (cấp 40) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_zhangdu()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Chưởng Độc: Độc Sa Chưởng (Nhập môn) , Ngũ Độc Chưởng Pháp (cấp 10) , U Minh Khô Lâu (cấp 30) , Thiên Cương Địa Sát (cấp 60) , Ngũ Độc Kỳ Kinh (trấn phái) , Âm Phong Thực Cốt (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_daodu()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Đao Độc: Huyết Đao Độc Sát (Nhập môn) , Ngũ Độc Đao Pháp (cấp 10) , Bách Độc Xuyên Tâm (cấp 30) , Chu Cáp Thanh Minh (cấp 60) , Ngũ Độc Kỳ Kinh (trấn phái) , Huyền Âm Trảm (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_zuzhouwudu()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Bùa Chú: Cửu Thiên Cuồng Lôi (cấp 10) , Xích Diệm Thực Thiên (cấp 20) , Băng Lam Huyền Tinh (cấp 30) , Xuyên Y Phá Giáp (cấp 40) , Xuyên Tâm Độc Thích (cấp 50) , Đoạn Cân Hủ Cốt (cấp 90) .",1,"Sau sẽ quay lại/no")
end

function Uworld1000_wudufuzhu()
	Describe(DescLink_GeDaMenPaiSkills.."<#>: Võ công Hỗ trợ:  Tạp Nan Dược Kinh (cấp 20) , Vô Hình Độc (cấp 30) , Vạn Độc Thực Tâm (cấp 40) .",1,"Sau sẽ quay lại/no")
end



function no()
end
