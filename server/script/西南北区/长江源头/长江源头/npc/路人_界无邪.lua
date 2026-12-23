-- 长江源头 路人_界无邪.lua　丐帮90级技能任务
-- ByÊºXiaoYang(2004-04-29)
-- UpdateÊºdan_deng(2004-05-20)

Include("\\script\\global\\repute_head.lua")
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main()
	if allbrother_0801_CheckIsDialog(2) == 1 then
		allbrother_0801_FindNpcTaskDialog(2)
		return 0;
	end
	
	Uworld128 = GetTask(128)
	Uworld30 = GetByte(GetTask(30),2)
	if (Uworld128 < 10) and (GetReputeLevel(GetRepute()) >= 5) and (GetLevel() >= 90) and (GetFaction() ~="gaibang") and (Uworld30 ==127) then
		Talk(8,"Uworld128_get","Trường Giang nguyên đầu. Bạn nhìn thấy một thanh niên tuấn tú, đang thổi sáo. Tiếng sáo rất não nuột","Tiếng sáo của các hạ sao nghe thê lương,dường như đang có tâm sự?","Quốc gia chi nạn, thất phu hữu trách. Huynh đệ gia viên đang bị quân kim chà đạp tàn sát, tại hạ làm sao có thể vui được?","Quan sơn vạn lý, không biết bao nhiêu hận thù. Chỉ tiếc thế nhân ngu muội sai lầm lấy khói hoa để đổi lấy sự phồn vinh","Tại hạ là Giới Vô Tà ở Cái Bang, hôm nay gặp được anh hùng, mang rượu ra uống mừng!","Trong thiên hạ anh hùng có mấy người ","Cạn ly ","Cạn ly ")
   elseif (Uworld128 == 10) and (HaveItem(76) == 1) then
   	Talk(11,"Uworld128_envelop","Huynh đài quả là người có chữ tín","Tri kỷ tương phùng thiên bôi thiểu. Hôm nay nhất định phải uống cho say ","Trong thiên hạ anh hùng có mấy người ","Các hạ không biết đó thôi, nhiều khi chính thời thế tạo anh hùng!","Tại sao nói vậy?","Tại hạ tuy nhập môn không lâu nhưng đã trải qua không ít trận quyết chiến, nhiều người không nên chết cũng đã chết rồi, tại hạ vẫn còn sống đây, bọn họ ai cũng có cha mẹ, vợ và con thơ không lẽ nào lại muốn chết,? Chỉ tại thời thế dồn vào đường cùng không thể không làm vậy","Đáng tiếc, những người như thế rất hiếm!","Có lẽ vậy! Đến lượt ta rồi! Không nói những chuyện không vui nữa! Nào uống rượu đi!","Giới đại ca hình như có chuyện gì khó nói? Nếu đại ca có gì cần dặn dò cứ nói với đệ!","Ta và ngươi bèo nước gặp nhau nhưng vừa gặp như đã quen từ lâu! Được! Giới mỗ ở đây có một bức thư nhờ ngươi mang giúp bức thư này đến Cái bang giao cho trưởng lão La Khuông Sinh!","Được!")
   elseif (Uworld128 == 40) then
   	Talk(7,"Uworld128_kill","G iới đại ca! Huynh không có việc gì chứ!","Yên tâm! Ta kkhông sao!","Huynh làm sao biết có người sắp giết hại huynh!","Chuyện này liên quan đến nội bộ Cái bang, nếu ta không có tin tình báo chính xác thì cũng không dám bịa đặt ra đâu","Vậy huynh phải nên cẩn thận, đệ phải đi báo với La trưởng lão!","Bằng hữu! Giới mỗ không có gì báo đáp! Sau này nếu có cần việc gì thì Giới mỗ dù làm trâu ngựa cũng quyết làm!","Đại ca không nên nói như vậy, nếu không tại hạ thấy rất ấy náy")
   elseif (Uworld128 == 10) then
   	Talk(1,"","Đường từ đây tới Dương Châu rất nguy hiểm, trên đường đi nhớ cẩn thận!")
   elseif (Uworld128 == 30) then
   	Talk(2,"","Giới đại ca cũng cẩn thận kẻo bị ám hại","Đến thật đúng lúc! Hãy cùng nhau giết sạch lũ giặc này!")
   elseif (Uworld128 == 20) and (HaveItem(390) == 0) then
   	AddEventItem(390)
   	Msg2Player("Lại nhận được bức thư của Giới Vô Tà ")
   	Talk(1,"","Sự việc rất trọng đại, nhờ ngươi cấp tốc mang bức thư này đến bổn bang giao cho La trưởng lão")
   else
   	Talk(1,"","Uống rượu ca hát!Nhân sinh tri kỷ hữu kỷ nhân?")
   end
end

function Uworld128_get()
	if (GetCamp() == 0) and (GetTask(75) < 255) then		-- 白名未学野球拳的，不允许接任务
		Talk(1,"","Hôm nay ta và các hạ phải uống rượu đàm đạo tới tối! Sáng mai xin kíp lên đường!")
	else
		Say("Đáng tiếc là hôm nay tại hạ không biết sẽ gặp được tri âm nên chưa kịp chuẩn bị rượu ngon",2,"Tại hạ biết ở Dương Châu có một tửu lầu bán rượu Tuệ Tuyền rất ngon, để tại hạ lập tức đi mua. /Uworld128_wait","Huynh đệ ta bèo nước gặp nhau, tại hạ không biết con đường phía trước rồi sẽ về đâu /Uworld128_no")
	end
end

function Uworld128_wait()
	SetTask(128,10)
--	Uworld135 = GetGameTime()
   Msg2Player("Bạn và Giới Vô Tà có giao ước đến Dương Châu thưởng thức rượu ngon ")
   AddNote("Bạn và Giới Vô Tà có giao ước đến Dương Châu thưởng thức rượu ngon ")
end

function Uworld128_no()
end

function Uworld128_envelop()
	DelItem(76)
	AddEventItem(390)
	Msg2Player("Nhận được bức thư của Giới Vô Tà đến Cái bang tìm La trưởng lão ")
	AddNote("Nhận được bức thư của Giới Vô Tà đến Cái bang tìm La trưởng lão ")
	SetTask(128,20)
end

function Uworld128_kill()
	SetTask(128,50)
	Msg2Player("Cứu thoát Giới Vô Tà, trở về hồi báo La trưởng lão ")
	AddNote("Cứu thoát Giới Vô Tà, trở về hồi báo La trưởng lão ")
end
