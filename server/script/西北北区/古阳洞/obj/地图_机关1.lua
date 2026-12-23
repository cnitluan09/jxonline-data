-- 龙门镇-古阳洞-机关1(世界任务“救小娟”)
-- byÊºDan_Deng(2004-03-03)

function main(sel)
	Uworld41 = GetTask(41)
	if (GetByte(Uworld41,1) == 30) and (HaveItem(352) == 1) then		-- 任务中，有“机关钥匙”，人未救出
		if (GetBit(Uworld41,9) == 0) then				-- 机关当前为关闭
			Say("Hiện giờ cơ quan đã bị khóa, bạn có muốn mở nó ra không?",2,"Mở ra /Turn_On","Cứ tiếp tục đóng cửa /Turn_Off")
		else
			Say("Hiện giờ cơ quan đã mở, bạn có muốn đóng nó lại không?",2,"Tiếp tục mở cửa /Turn_On","Đóng/Turn_Off")
		end
	end
end

function Turn_On()
--	Talk(1,"","机关打开了。")
	Msg2Player("Cơ quan đã mở ra")
	Cur_Switchs = SetBit(GetTask(41),9,1)
	SetTask(41,Cur_Switchs)
	Check_Switch()
end

function Turn_Off()
--	Talk(1,"","机关关闭了。")
	Msg2Player("Cơ quan đã khóa lại")
	Cur_Switchs = SetBit(GetTask(41),9,0)
	SetTask(41,Cur_Switchs)
	Check_Switch()
end

function Check_Switch()
	Cur_Switchs = GetByte(GetTask(41),2)
	Set_Switchs = GetByte(GetTask(41),3)
	if (Cur_Switchs == Set_Switchs) then			-- 能够一致，救出小娟
		Uworld41 = SetByte(GetTask(41),1,100)
		SetTask(41,Uworld41)
		DelItem(352)						-- 成功后则删除钥匙
		Talk(1,"","Mở được cơ quan! Cứu thành công Tiểu Quyên")
		Msg2Player("Bạn mở được cơ quan, cứu thành công Tiểu Quyên ")
		AddNote("Bạn đã phá được Cơ quan, cứu được Tiểu Quyên ")
	else
		Msg2Player("Nhưng khi bạn trở lại Hắc lao đẩy cánh cửa thì nó vẫn không hề động đậy ")
	end
end
