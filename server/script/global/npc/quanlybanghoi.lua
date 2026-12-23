-- Quản Lý Bang Hội ở các thôn trang - Editor by AloneScript (Linh Em)

Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\playerfunlib.lua")

TB_JiangHuXingBaoDian = {
		[32] = {
			szTitleMsg = "<dec>Đã trải qua biết bao nhiêu ân oán giang hồ, ngươi có phải là đã có một đám huynh đệ tỷ muội đồng cam cộng khổ? Ngươi có muốn lãnh đạo họ, cùng nhau tạo ra một môn võ công Vạn Thế Bất Diệt, cướp đoạt quyền sở hữu 7 thành trì, để họ có thể cùng nhau hưởng vinh hoa phú quý. Vậy thì hãy lập ra Bang Hội riêng cho mình, viết vào đó các ân oán tình thù, nhi nữ tình trường, cướp thuyền, đoạt thành, cướp BOSS.",
			tbOpt = {
				[1] = {"Thành lập Bang Hội", 33},
				[2] = {"Khu vực Bang Hội", 34},
				[3] = {"Kết cấu tổ chức", 35},
				[4] = {"Quỹ của Bang Hội", 36},
				[5] = {"Lợi nhuận của Bang Hội", 37},
				[6] = {"Liên minh Bang Hội", 38},
				[7] = {"Mục tiêu Bang Hội hàng tuần", 39},
				[8] = {"Giải tán Bang Hội", 40}
			},
		},
		[33] = { szTitleMsg = "<dec>Sau khi hội đủ các điều kiện bên dưới, ngươi có thể đến Hoa Sơn (293.218) tìm Tống Kim chưởng môn nhân để thành lập Bang Hội.<enter>1. Nhân vật không thuộc Bang Hội, môn phái nào, hiện lên chữ đỏ.<enter>2. Đẳng cấp 150 trở lên.<enter>3. Điểm danh vọng 450 trở lên, Danh vọng có thể nhận được thông qua làm nhiệm vụ, bao gồm cả nhiệm vụ Tân thủ thôn.<enter>4. Tài lãnh đạo 30 trở lên.<enter>5. Chiến lợi phẩm Tống Kim đại thành: Nhạc Vương Kiếm (Điểm tích lũy Tống Kim có thể dùng để đổi Nhạc Vương Hỗn Thạch tại Quân Nhu Quan, 100 Nhạc Vương Hỗn Thạch có thể đổi được 1 Nhạc Vương Kiếm. Có thể mua trực tiếp Nhạc Vương Kiếm lễ bao tại Kỳ Trân Các mở ra để nhận).<enter>6. Tiền: 100 vạn lượng",tbOpt = {{"Trở về", 32},},},
		[34] = { szTitleMsg = "<dec>Ngươi có thể tới chỗ tế rượu của thất đại thành thị sử dụng đạo cụ 'Thanh đồng đỉnh' để thiết lập một tấm bản đồ độc lập của Bang Hội, đối với 7 thành thị khác nhau thì bản đồ sẽ khác nhau.",tbOpt = {{"Trở về", 32},},},
		[35] = { szTitleMsg = "<dec>Ngươi có thể ra lệnh cho nhiều nhất là 7 Trưởng Lão, nhiều nhất 56 Đội Trưởng, đối với các hệ phái khác nhau có thể đổi nhiều nhất 56 tên, mỗi tên dài nhất là 4 chữ hán. ",tbOpt = {{"Trở về", 32},},},
		[36] = { szTitleMsg = "<dec>Quỹ bang hội là một hệ thống chung, dùng để cất giữ tài sản chung của Bang Hội.",tbOpt = {{"Trở về", 32},},},
		[37] = { szTitleMsg = "<dec>Ngươi có thể thông qua phương thức tiền thưởng để phân chia quỹ cho các thành viên Bang Hội, có thể thông qua giao diện tiền thưởng phân chia phát thưởng cho 3 cấp bậc khác nhau của Bang Hội là: Trưởng Lão, Đội Trưởng và Bang Chúng. ",tbOpt = {{"Trở về", 32},},},
		[38] = { szTitleMsg = "<dec>Ngươi cũng có thể liên kết với các Bang Hội khác lập thành Liên minh Bang Hội, trong mỗi Bang Hội liên minh cần phải có một Bang Hội Minh Chủ, có ít nhất một Bang Hội thành viên, và không vượt quá 7 Bang Hội thành viên.",tbOpt = {{"Trở về", 32},},},
		[39] = { szTitleMsg = "<dec>Do hệ thống chọn ngẫu nhiên một trong các tính năng Tống Kim, Dã Tẩy, Vượt ?i...Chỉ có Bang Hội hoàn thành nhiệm vụ này. Các thành viên Bang Hội đều có thể nhận được những lợi ích phong phú, Bang chủ có thể nhận được lệnh bài BOSS",tbOpt = {{"Trở về", 32},},},
		[40] = { szTitleMsg = "<dec>Khi Bang Hội không đủ 16 người thì sẽ tiến hành vào kỳ khảo nghiệm, nếu như sau 3 ngày số thành viên không đủ 16 người thì Bang Hội sẽ giải tán. Hãy tạo tình đoàn kết giữa các anh em trong Bang. ",tbOpt = {{"Trở về", 32},},},
	};
	
function main()
	local nNpcIndex = GetLastDiagNpc();
	local szNpcName = GetNpcName(nNpcIndex);
	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = "<npc>Vị thiếu hiệp này có muốn gia nhập Bang Hội không?"
	
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog)
	
	tbDailog:AddOptEntry("Xem tin tức hỗ trợ Bang Hội", TongHelp);
	tbDailog:AddOptEntry("Mở giao diện chiêu mộ Bang Hội", NeedOpenTongZhaoMu);
	
	tbDailog:Show()
end

function jianghuxing_showdiag(nidx, nbackidx)
	local tb_dailog = {};
	
	if (not TB_JiangHuXingBaoDian[nidx].szTitleMsg) then
		print("Error!!There Is No Titlemsg!!");
		return
	end
	
	tb_dailog[1] = TB_JiangHuXingBaoDian[nidx].szTitleMsg;
	
	if (TB_JiangHuXingBaoDian[nidx].tbOpt) then
		for nkey, szopp in TB_JiangHuXingBaoDian[nidx].tbOpt do
			tinsert(tb_dailog, format("%s/#jianghuxing_showdiag(%d)", szopp[1], szopp[2]));
		end
	end
	
	tinsert(tb_dailog, "Kết thúc đối thoại/OnCancel");
	
	CreateTaskSay(tb_dailog);
end

function OnCancel()
end

function NeedOpenTongZhaoMu()
	OpenTongZhaoMu()
end

function TongHelp()
	jianghuxing_showdiag(32)
end
