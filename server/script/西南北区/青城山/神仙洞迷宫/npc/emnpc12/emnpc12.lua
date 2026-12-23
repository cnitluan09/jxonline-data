--description: 峨嵋派高人 
--author: yuanlan	
--date: 2003/3/5
-- Update: Dan_Deng(2003-08-12)
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main()
	
	if allbrother_0801_CheckIsDialog(1) == 1 then
		allbrother_0801_FindNpcTaskDialog(1)
		return 0;
	end
	
	
	UTask_em = GetTask(1)
	if (UTask_em == 40*256+10) then
		Talk(1,"","Có chuyện gì? Hãy đánh bại <color=Red>Linh thú<color> của ta rồi hãy nói.")
		AddNote("Tìm được một cao nhân ẩn cư, muốn nhận được sự giúp đỡ của ông ta thì phải đánh bại được Linh thú do ông ta nuôi ")
	elseif (UTask_em == 40*256+20) then
		Say("Muốn có Khúc Phổ thì cần phải mang <color=red>Phù dung cầm kê<color> đến đổi. Bức tranh đó hiện đang nằm trong tay 1 tiêu cục ở phủ Thái Bình, nếu có bản lĩnh thì đến đó lấy rồi mang về đây đổi ")
		SetTask(1, 40*256+40)
		AddNote("Đánh bại được linh thú, nhận nhiệm vụ đến tiêu cục mang bức tranh Phù dung cẩm kê về ")
		Msg2Player("Cao nhân yêu cầu mang bức tranh Phù dung cẩm kê về đổi Khúc phổ Bách Điểu Triều Phụng ")
	elseif ((UTask_em == 40*256+60) and (HaveItem(21) == 1)) then						--得到芙蓉锦鸡图
		Talk(6, "select", "Đây là 'Phù Dung Cẩm Kê Đồ' mà ngươi cần.", "Đây quả là bản gốc của tiền nhân. Ha ha haTa ngày đêm tìm kiếm, cuối cùng mới có được!", "Hiện giờ tiên sinh có thể đưa khúc phổ 'Bách Điểu Triều Phụng' cho ta không?", "Cái này...", "Tiên sinh là cao nhân tiền bối, nói phải giữ lời, nếu không sẽ bị thiên hạ chê cười.", "Ta không nói là không đưa. Này là khúc phổ, ngươi cầm lấy đi!")
	elseif ((UTask_em == 40*256+80) and (HaveItem(22) == 0)) then
		AddEventItem(22)
		Talk(3,"","Không thấy Khúc phổ ư? Tại ngươi không tự lấy, không thể trách ta được ","Tiền bối cao nhân mà lại lường gạt đồ của hậu bối như vậy, nếu tin này mà lan truyền ra ngoài thì thanh danh người sẽ. ","Thôi được rồi, ta sợ ngươi rồi, mau cầm Khúc Phổ rồi đi mau ")
	elseif (UTask_em >= 40*256+40) and (UTask_em < 40*256+80) then
		Talk(1,"","Muốn lấy khúc phổ à? Mang <color=Red>'Phù Dung Cẩm Kê đồ'<color> tới đổi.")
	elseif (UTask_em >= 40*256+80) then
		Talk(1,"","Phù Dung Cẩm Kê Đồ quả thật trác tuyệt! Xem cả đời cũng không chán.")
	else
		Talk(1,"","Kẻ nhàn cư đừng đến quấy rầy ta!")
	end
end;

function select()
	DelItem(21)
	AddEventItem(22)
	SetTask(1, 40*256+80)
	AddNote("Dùng Phù Dung Kê Cẩm Đào' đến Cao Nhân đổi lấy bản nhạc 'Bách Điểu Triều Phụng'. ")
	Msg2Player("Nhận được bản nhạc 'Bách Điểu Triều Phụng ")
end; 
