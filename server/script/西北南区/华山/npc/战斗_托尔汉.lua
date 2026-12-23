-- \script\西北南区\华山\npc\战斗_金国将领托尔汉.lua
-- by xiaoyang (2004\4\15) 少林90级任务

function OnDeath()
Uworld122 = GetTask(122)
	if (Uworld122 == 55) then				-- 状态中，此处不检查令牌
		Talk(1,"","Ngươi lại phá hỏng đại sự của Kim quốc! Kim chủ nhất định không buông tha ngươi!")
		SetTask(122,60)  -- 设置任务变量为60
		Msg2Player("Giết chết tướng Thác Nhĩ Hán nước Kim, tiến thẳng vào doanh trại cứu Thường Bách Lí và Lý Địch Phong. ")
		AddNote("Giết chết tướng Thác Nhĩ Hán nước Kim, tiến thẳng vào doanh trại cứu Thường Bách Lí và Lý Địch Phong. ")
	end
end
