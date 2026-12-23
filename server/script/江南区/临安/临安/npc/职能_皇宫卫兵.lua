-- 临安　职能　皇宫卫兵（两名）（丐帮50级任务）
-- byÊºDan_Deng(2003-09-16)

function main()
		UTask_gb = GetTask(8)
	if ((UTask_gb >= 50*256+30) and (UTask_gb <60)) then		-- （第三次）
		Talk(3,"","Tào công công có lệnh! Không có phận sự không được nhập cung! Đi đi!",":Ta có Lệnh bài thông hành","Có lệnh bài thông hành cũng không được vào! ")
--		SetTask(8,50*256+40)
	elseif (UTask_gb == 50*256+20) and (HaveItem(139) == 1) then	-- （第二次）
		Msg2Player("Kiểm tra lệnh bài không sai, tiến vào Hoàng cung. ")
		NewWorld(177, 1569, 3169)
	elseif (UTask_gb == 50*256+10) then		--带着50级任务（第一步）
		Talk(3,"","Đứng lại! Đứng lại! Ngươi chán sống hay sau mà chạy lung tung nơi đây?","Tại hạ là đệ tử Cái Bang, có một thứ cực kỳ quan trọng phải dâng cho Hoàng thượng","Có phải ai cũng được gặp Hoàng thượng đâu? Không có lệnh bài thông hành của Khu mật sứ Trương đại nhân, ai cũng không được vào! ")
		SetTask(8,50*256+20)
	else
		i = random(0,2)
		if (i == 0) then
			Talk(1,"","Đứng lại! Đứng lại! Ngươi chán sống hay sau mà chạy lung tung nơi đây?")
		elseif (i == 1) then
			Talk(1,"","Hoàng cung cấm địa! Mau đi đi! ")
		else
			Talk(1,"","Đứng lại! Đứng lại! Ngươi chán sống hay sau mà chạy lung tung nơi đây?")
		end
	end
end;
