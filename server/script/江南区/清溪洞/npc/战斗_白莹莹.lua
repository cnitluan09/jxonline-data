-- 战斗_白莹莹.lua
-- By: Dan_Deng(2004-04-13)

function OnDeath()
	Uworld50 = GetTask(50)
	if (Uworld50 == 31) then			-- 两个人都打败了，可以得到手谕
		SetTask(50,40)
		AddEventItem(383)
		Msg2Player("Đánh bại Bạch Doanh Doanh ")
		Talk(2,"","Bạch cô nương! Đây chính là lời thề của cô phải không?","Cái tên nhà rỗi thích lo chuyện của người khác, Đại Kim quốc sẽ không tha cho ngươi")
	elseif (Uworld50 == 30) then
		SetTask(50,32)
		Msg2Player("Đánh bại Bạch Doanh Doanh ")
		Talk(1,"","A! Ta bị thương rồi. Mật sứ đại nhân, mau chạy!")
	elseif (Uworld50 == 40) and (HaveItem(383) == 0) then			-- 重新得到手谕
		SetTask(50,40)
		AddEventItem(383)
		Msg2Player("Đánh bại Bạch Doanh Doanh ")
		Talk(2,"","Bạch cô nương! Đây chính là lời thề của cô phải không?","Cái tên nhà rỗi thích lo chuyện của người khác, Đại Kim quốc sẽ không tha cho ngươi")
	end
end
