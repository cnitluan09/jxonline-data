-- 大理　路人　段思成
-- byÊºDan_Deng(2003-09-16)
-- update by xiaoyang(2004\4\22) 翠烟90级任务

Include("\\script\\global\\repute_head.lua")
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main()
	if allbrother_0801_CheckIsDialog(14) == 1 then
		allbrother_0801_FindNpcTaskDialog(14)
		return 0;
	end
	Uworld126 = GetTask(126)
	Uworld36 = GetByte(GetTask(36),2)
	if (Uworld126 < 10) and (GetLevel() >= 90) and (Uworld36 == 127) and (GetReputeLevel(GetRepute()) >= 5) and (GetFaction() ~="cuiyan") then
		Talk(6,"Uworld126_get","Hừ.....","Công tử vì sao phải thở ngắn thở dài như vậy?","Tuổi trẻ phải nuôi chí lớn, y như Bạch hạc, Thu Thủy qua rồi.","Chẳng lẽ ý trung nhân của Các hạ đã mất.","Nàng sống mà tim như đã chết.","Chỉ cần người thành tâm, chuyện gì cũng thành. Các hạ có gì khó khăn, xin cứ nói ra.")
	elseif (Uworld126 == 10) and (HaveItem(391) == 0) then
		AddEventItem(391)
		Msg2Player("Nhận lại thư của Đoàn Tư Thành ")
		if (GetSex() == 0) then
			Talk(1,"","Muốn gặp mỹ nhân cũng không cần phải gấp như thế? Thư còn chưa cầm mà.")
		else
			Talk(1,"","Cô nương ấy quên mang thư về.")
		end
	elseif (Uworld126 == 40) then
		SetTask(126,45)
		Talk(8,"Uworld126_jump","Không cần nói nữa!","Đoàn công tử! Người đã cho Lệ Thu Thủy cuộc sống giàu sang phú quý tận hưởng không hết, loại đàn bà dữ dằn như thế có thể tìm thêm 10 hay 100 người khác nữa, sao lại chuốc khổ vào thân.","Ngươi nói như thế nào cũng vô dụng, xin các hạ hãy mau rời khỏi đây đi.","Đoàn Tư Thành! Ngươi rượu mời không uống mà uống rượu phạt, lão không còn nhẫn nại nữa, nếu ngươi vẫn không trả lời, thì hãy để mạng lại đây.","Hừ! ","Hay cho tên tiểu tử nhà ngươi! ","A.....","Đoàn công tử!")
	elseif (Uworld126 == 45) then			-- 没打完的
		Talk(1,"Uworld126_jump","Hừ! Ngươi thoát khỏi tay Hòa Thượng thì cũng không thoát khỏi miếu này! Xem chiêu!")
	elseif (Uworld126 == 50) then
		Talk(8,"Uworld126_set","Đoàn công tử người không phải là đối thủ của ông ta!","May nhờ Các hạ đến kịp thời, tại hạ còn đỡ nổi.","Đối phuơng từ đâu đến?","Không rõ nữa! Có lẽ là kẻ thù của Thu Thuỷ trong giang hồ.",".....Có rồi! Ta sẽ nối dối với Lệ cô nương là người bị trọng thương.","Vậy hình như là không hay lắm.","Hạnh phúc cả đời, lẽ nào khó khăn này không thể vượt qua.","Đoàn Tư Thành:.....Được! Các hạ muốn thế nào cũng được Đoàn mỗ xin nghe theo.")
	elseif (Uworld126 == 70) then
		Talk(3,"U126_70","Thế nào! Lệ cô nương có đến thăm huynh không?","Cô ấy có ghé thăm, chúng ta nói chuyện rất vui, người đã giúp ta nhiều rồi, xin cảm ơn!","Hà tất phải bận tâm, chỉ cần 2 người hạnh phúc, chuyện nhỏ này có đáng là gì.")
	elseif (Uworld126 > 10) and (Uworld126 < 50)then
		Talk(1,"","Trước đây là do ta sai! Thật không biết lấy gì cảm ơn ngươi!...")
	else
		Talk(2,"","Đại Lý chúng ta và Tống quốc, mỗi năm đều cống nạp cho Thiên triều trâu, lụa là, ngựa, xạ hương, bò vàng.","Bọn người Kim tham lam tộ cùng, có cống cho họ cả đời cũng chưa làm vừa lòng họ!")
   end
end;

function Uworld126_get()
	if (GetCamp() == 0) and (GetTask(75) < 255) then		-- 白名未学野球拳的，不允许接任务
		if (GetSex() == 0) then
			Talk(1,"","Hảo ý của Huynh đài, Tư Thành xin ghi nhớ!")
		else
			Talk(1,"","Hảo ý của Huynh đài, Tư Thành xin ghi nhớ!")
		end
	else
		Say("Thật không dám giấu! Năm xưa Tại hạ đã phụ cô ta, nay nghĩ lại hối hận đã muộn. Ta có một bức thư, hy vọng Các hạ có thể tận tay giao cho Thúy Yên môn Hải Đường Sứ Giả Lệ Thu Thủy?",2,"Việc này có khó gì! /Uworld126_yes","Tại hạ vẫn còn có việc, các hạ hãy đi tìm người khác đi! /Uworld126_no")
	end
end

function Uworld126_yes()
	AddEventItem(391)
	SetTask(126,10)
	Msg2Player("Nhận được thư của Đoàn Tư Thành, đến Thuý Yên Môn Hải Thường Sứ Giả Lệ Thu Thuỷ ")
	AddNote("Nhận được thư của Đoàn Tư Thành, đến Thuý Yên Môn Hải Thường Sứ Giả Lệ Thu Thuỷ ")
end

function Uworld126_no()
end

function Uworld126_jump()
	SetFightState(1)
	NewWorld(230,1613,3175)
end

function Uworld126_set()
	SetTask(126,60)
	Msg2Player("Lập mưu lừa Thu Thủy đến thăm Đoàn Tư Thành ")
	AddNote("Lập mưu lừa Thu Thủy đến thăm Đoàn Tư Thành ")
end

function U126_70()
	Talk(1,"","Đúng rồi! Thu Thủy nói Doãn Chưởng môn muốn gặp ngươi, không biết là chuyện gì?")
	SetTask(126,80)
	Msg2Player("Nghe được Đoàn và Lệ nói chuyện với nhau, thì rất vui. Người hãy đi xem thử Doãn Hàm Yên có việc gì mà tìm người ")
end
