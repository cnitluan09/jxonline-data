-- 临安 路人NPC 小太监（丐帮50级任务）
-- byÊºDan_Deng(2003-07-28)

function main()
	UTask_gb = GetTask(8)
	if (UTask_gb == 50*256+40) then				--带着50级任务
		Talk(2,"L50_pay","Ngươi là ai?","Ta là người thân thích của Tào đại nhân! Có chút lễ vật ở cố hương muốn biếu cho Tào gia! Xin nhờ ngài thông báo giúp cho!")
	else
		Talk(1,"","Đi ra! Đi ra! Đừng có đi tới đi lui trước cửa Hoàng Cung")
	end
end;

function L50_pay()
	Say("Thân thích! Thân thích cái gì? Đã đến đây để biếu xén mà lại không biết tiền lệ?",2,"Hối lộ 3000 lạng ngân lượng! /L50_pay_yes","Không cho! /L50_pay_no")
end;

function L50_pay_yes()
	if (GetCash() >= 3000) then
		Pay(3000)
		Talk(1,"after_pay","Biết rồi! Đây có 3000 lượng, xin biếu tôn huynh uống rượu!")
	else
		Talk(1,"","Thật là keo kiệt! Mau đi đi!")
	end
end;

function after_pay()
	NewWorld(177, 1569, 3169)
	Msg2Player("Hối lộ 3000 cho Tiểu Thái giám, hắn sẽ dễ dàng để cho bạn đi vào Ngự Hoa Viên ")
	Talk(1,"","Như vầy cũng tạm được! Tào công công đang ở trong ngự hoa viên. Ngươi hãy vào trong đó mà tìm!")
end

function L50_pay_no()
end;
