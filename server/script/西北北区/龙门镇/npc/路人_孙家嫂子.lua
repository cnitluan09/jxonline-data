-- 龙门镇　路人　孙家嫂子
-- byÊºDan_Deng(2003-09-16)

Include("\\script\\global\\repute_head.lua")

function main()
	Uworld41 = GetByte(GetTask(41),1)
	if (GetLevel() >= 40) and (GetReputeLevel(GetRepute()) >= 5) then		-- 符合任务条件
		if (Uworld41 == 0) or (Uworld41 == 5) then			-- 任务启动
			Talk(4,""," (Khóc than) ","Vị đại tẩu này, có chuyện gì mà đau buồn thế.? "," (Khóc than) ","... ")
			SetTask(41,5)
		elseif (Uworld41 == 10) or (Uworld41 == 30) then	-- 任务进行中
			Talk(1,"","Đại hiệp muốn giúp chúng ta mang Tiểu Quyên về phải không? Vô cùng cảm tạ! ")
		elseif (Uworld41 == 100) then					-- 已经救出小娟，任务未交
			Talk(1,"","Tiểu Quyên! Con đã trở về! Thật khổ cho con quá. Con mau đi gặp cha để người khỏi lo lắng.")
		else		-- 任务已完成
			Talk(1,""," Thật cảm tạ đại hiệp! Ta và mấy người khác sẽ tặng đại hiệp một phương thuốc trường sinh.")
		end
	else
		Talk(1,"","Đàn ông nhà này, từ sáng đến tối cứ mơ tưởng viễn vông, cái gì là chí khí, cái gì là anh hùng? Tòan là đồ bỏ đi, không lo cho cuộc sống thực tại!")
	end
end;
