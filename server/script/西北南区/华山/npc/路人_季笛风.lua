-- \script\西北南区\华山\npc\路人_uworld122_季笛风.lua
-- by xiaoyang(2004\4\15) 少林90级任务

Include("\\script\\global\\repute_head.lua")

function main()
	Uworld122 = GetTask(122)
	Uworld38 = GetByte(GetTask(38),2)
	if(Uworld122 < 10) and (GetLevel() >= 90) and (Uworld38 == 127) and (GetReputeLevel(GetRepute()) >= 5) and (GetFaction() ~="shaolin" ) then
		Talk(8,"U122_get","Lý huynh! Luận về văn thì đệ không bằng huynh, nhưng tập võ không như đọc sách, còn cần phải có công phu","Thường huynh! Sách ở Tàng kinh các có ngàn vạn, nếu như ai cũng như huynh không chịu đọc sách thì Phật pháp Thiếu Lâm đã sớm không tồn tại trên thế gian.","Phật đạo là phải tự nhiên, tu hành không nhất thiết phải theo sách vở. Huống chi Thường mỗ tuy chưa từng đọc sách nhưng đâu phải không biết chữ. Võ công của huynh không như ta, lại muốn học võ công thượng thừa","Như thế là không hợp lý. Chùa của ta truớc khi học võ phải nghiên cứu Phật điển và giải bỏ tội lỗi đi, nếu không sẽ chết sớm, ta chỉ muốn tốt cho huynh thôi.","Nói như vậy, đành phải so tài một trận. Thiếu Lâm nghiêm cấm đồng môn tương tàn, chúng ta lên lôi đài Hoa Sơn công bằng so tài, sinh tử do trời định.","Đấu thì đấu! Đệ khuyên huynh chứ không phải là đệ sợ huynh!","Ha! Ha! Hai vị! Tại hạ đứng bên ngoài nghe hết cả. Thiếu Lâm là võ lâm bắc đẩu. Hai vị không nên sát thương tính mệnh nhau","Vị này...tại hạ cũng là bất đắc dĩ thôi!")
	elseif(Uworld122 > 10) and (Uworld122 < 50) then
		Talk(2,"","Lý huynh không nhường cho thì tại hạ cũng không khách khí đâu.","Tại hạ có ưu thế rõ ràng, Thường huynh chớ làm khó!")
	elseif (Uworld122 == 60) then
		Talk(4,"Uworld122_ashamed","Thường huynh! Lý huynh! Hai vị đừng thế nữa!","Cảm tạ ân cứu mạng của các hạ!","Đồng môn tương tranh, hậu quả khó lường,hối hận cũng không kịp!","Thiếu Lâm là rường cột của võ lâm, tại hạ có thể giúp đỡ được hai vị, thật vinh hạnh! Mọi việc đã xử lý xong! Ta phải quay về Thiếu Lâm phục mệnh.")
   elseif (Uworld122 == 50) and (HaveItem(392) == 1) then
   	Talk(4,"U122_step","Thiếu Lâm Tăng Chúng lệnh ở đây! Đệ tử Thiếu Lâm lập tức nghe lệnh!","Chính thực là Thiếu Lâm Tăng Chúng lệnh! Ta xin tuân theo hiệu lệnh!","Các hạ cứ sai khiến!","Hiện tại quân Kim đang ẩn nấp trong núi Hoa Sơn, đã bao vây chúng ta. Chúng ta thừa lúc chúng đang bố trí, chia ra đánh giải vây, sau đó tập hợp lại.")
   elseif (Uworld122 == 50) then			-- 状态正确，但没有令牌
   	Talk(1,"","Ngươi là ai? Dựa vào cái gì mà can thiệp vào chuyện của chúng ta?")
   elseif (Uworld122 == 55) then			-- 任务中的缺省对话
   	Talk(2,"","Nhiệm vụ của ta đã hoàn thành, bên huynh thế nào?","Ta thật không yên tâm, các huynh quay lại xem thử, đợi ta một lát!.")
   elseif (Uworld122 == 65) and (HaveItem(392) == 0) then		-- 重新取回令牌
   	Talk(1,"","Đa tạ ân cứu mạng của các hạ, đây là lệnh bài xin gửi lại!")
   	AddEventItem(389)
   	Msg2Player("Lấy lệnh bài Thiếu Lâm về ")
   elseif (Uworld122 >= 240) then		-- 任务已完成
   	Talk(1,"","Lần trước nhất thời hồ đồ, nếu không có các hạ tương trợ thì quả thật hậu quả khó lường!")
   else
   	Talk(1,"","Thường huynh! Lần này ta tỷ võ cá nhân, nếu sư phụ biết nhất định sẽ trách mắng đúng không?")
   end
end

function U122_get()
	if (GetCamp() == 0) and (GetTask(75) < 255) then		-- 白名未学野球拳的，不允许接任务
		Talk(1,"","Xem huynh có vẻ không khoẻ, hay là đứng cách xa trận chiến để tránh bị sát thương.")
	else
		Say("Nói như vậy, nếu huynh chịu nhường danh hiệu, tại hạ quyết không làm khó khăn!",2,"Xem ra thì khuyên hai người không xong, ta đành lên Thiếu Lâm một chuyến, hỏi rõ căn nguyên. /Uworld122_yes","Các huynh đánh thì cứ đánh, không liên can đến ta, khuyên rồi mà các huynh không nghe, bị thiệt thòi là các huynh. /Uworld122_no")
	end
end

function Uworld122_yes()
	Msg2Player("Đệ tử Thiếu Lâm Thường Bách Lí và Lý Địch Phong vì tranh học võ công thượng thừa mà quyết đấu sống chết. Bạn định lên Thiếu Lâm tìm sư phụ của họ để khuyên ngăn. ")
	AddNote("Đệ tử Thiếu Lâm Thường Bách Lí và Lý Địch Phong vì tranh học võ công thượng thừa mà quyết đấu sống chết. Bạn định lên Thiếu Lâm tìm sư phụ của họ để khuyên ngăn. ")
	SetTask(122,10) --少林任务启动
end

function Uworld122_no()
end

function U122_step()
	DelItem(392)
	SetTask(122,55)			-- 插入变量中
	Msg2Player("Tìm ra chỗ quân Kim, giết tướng lĩnh sau đó lại tập hợp. ")
end

function Uworld122_ashamed()
	SetTask(122,65)  --设置任务变量为60
  	AddEventItem(392)		-- 此处再取回令牌
	Msg2Player("Cứu Thường Bách Lí và Lý Địch Phong, mang lệnh bài Thiếu Lâm về Thiếu Lâm báo tin. ")
	AddNote("Cứu Thường Bách Lí và Lý Địch Phong, về Thiếu Lâm báo tin. ")
end
