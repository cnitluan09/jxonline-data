-- 临安 路人NPC 张浚（丐帮50级任务）
-- byÊºDan_Deng(2003-07-28)
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main(sel)
	if allbrother_0801_CheckIsDialog(3) == 1 then
		allbrother_0801_FindNpcTaskDialog(3)
		return 0;
	end
	UTask_gb = GetTask(8)
	Uworld75 = GetTask(75)
	U75_sub5 = GetTask(56)
	if (UTask_gb == 50*256+20) and (HaveItem(139) == 0) then		--带着50级任务
		Talk(5,"L50_Step1","Trương đại nhân! Chúng ta lại gặp nhau","Lần trước may nhờ có quý bang hiệp nghĩa giúp đỡ! Không biết lần này tại hạ có thể giúp được gì?","Bang chủ phái ta mang bức địa đồ của Trung Nguyên giao đến cho Hoàng Thượng. Nhưng không có lệnh bài nên không thể vào được Hoàng cung","Vậy không lo! ở đây ta có lệnh bài. Xin cứ cầm lấy mà dùng","Đa tạ Trương đại nhân!")
	elseif (UTask_gb == 50*256+30) then
		Talk(5,"L50_Step2","Trương đại nhân! Đây là lệnh bài thông hành! Xin gửi lại cho ngài!","Sao rồi! Đã gặp được Hoàng thượng chưa?","Hoàng thượng thì chưa gặp. Nhưng mà có gặp một vị là Tào công công, ông ta là người thân tín của Hoàng thượng. Ta đã giao cho ông ấy!","Ai da! Đại sự không thành rồi! Ngươi còn có điều chưa biết, gã Tào công công này vốn có quan hệ mật thiết với bọn Kim quốc. Hoàng thượng đã không còn tin dùng ông ta nữa. Bây giờ địa đồ lại rơi vào tay ông ta. E rằng sẽ lại sắp có đại họa","Thật không ngờ! Đã vào đến hoàng cung rồi vậy mà lại còn bị lừa! Trương đại nhân đừng lo! Ta sẽ đi đoạt lại bức địa đồ đó!")
	elseif (UTask_gb == 50*256+50) then		--此处不再检测两样物品是否存在，个人觉得不是很有意义，而且也省了不少工作量
		Talk(3,"L50_Step3","Ta đã đoạt lại bức địa đồ này. Lần này xin giao lại cho Trương đại nhân! Khi nào Hoàng thượng lâm triều xin hãy giao tận tay cho Hoàng Thượng","Cũng được. Lần này ta sẽ vì sự thịnh trị của triều đình mà hành động","Là người Tống Quốc,cần phải như vậy! Tại hạ cáo từ! ")
	elseif (UTask_gb >= 50*256+20) and (UTask_gb < 50*256+40) and (HaveItem(139) == 0) then
		AddEventItem(139)
		Msg2Player("Lại nhận được lệnh bài đi vào Hoàng cung ")
		Talk(1,"","Lệnh bài thông hành bị mất rồi? Không sao! Ta vẫn còn một cái. ")
	elseif (Uworld75 == 10) and (U75_sub5 < 10) then		-- 拳倾天下任务中，接取子任务
		if (HaveItem(384) == 1) then
			SetTask(56,10)
			AddNote("Nhận nhiệm vụ tiếp theo: Giúp Trương Tuấn tìm 5 miếng Ngân Lượng khoáng ")
			Msg2Player("Nhận nhiệm vụ tiếp theo: Giúp Trương Tuấn tìm 5 miếng Ngân Lượng khoáng ")
			Talk(1,"","Ta cũng không muốn làm khó ngươi. Đúng lúc ta cũng đang định chế tạo một chiếc áo giáp mới. Ngươi hãy đi tìm giúp ta 5 miếng Lượng Ngân Khoáng")
		else
		 	Talk(1,"","Đến cả một bức thư tín cũng không có,chỉ là nói miệng.Ta làm sao có thể tin ngươi?")
		end
	elseif (Uworld75 == 10) and (U75_sub5 == 10) then		-- 子任务完成判断
		if (GetItemCount(118) >= 5) then
			DelItem(118)
			DelItem(118)
			DelItem(118)
			DelItem(118)
			DelItem(118)
			SetTask(56,20)
			AddNote("Tìm được 5 miếng Ngân Lượng khoáng: Đã hoàn thành nhiệm vụ ")
			Msg2Player("Tìm được 5 miếng Ngân Lượng khoáng: Đã hoàn thành nhiệm vụ ")
			Talk(1,"","Tiểu bằng hữu làm việc thật có năng lực. Tiền đồ sẽ rộng mở ")
		else
			Talk(1,"","Hình như khoáng thạch vẫn còn thiếu! Cố lên! Cố lên!")
		end
	else
		Talk(1,"","Thật hiếm có được cơ hội để thể hiện hết sức mình như vậy, nhưng mà cũng cảm thấy gân cốt rã rời!ầy!")
	end
end;

function L50_Step1()
	AddEventItem(139)
	AddNote("Lại nhận được lệnh bài đi vào Hoàng cung ")
	Msg2Player("Lại nhận được lệnh bài đi vào Hoàng cung ")
end

function L50_Step2()
	DelItem(139)
	SetTask(8,50*256+40)
	AddNote("Lập tức đi lấy lại bức địa đồ Trung Nguyên ")
	Msg2Player("Lập tức đi lấy lại bức địa đồ Trung Nguyên ")
end

function L50_Step3()
	SetTask(8,50*256+60)
	DelItem(199)
	AddNote("Đã giao bức địa đồ Trung Nguyên đó cho Trương Tuấn rồi! ")
	Msg2Player("Đã giao bức địa đồ Trung Nguyên đó cho Trương Tuấn rồi! ")
end
