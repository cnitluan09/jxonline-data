-------------------------------------------------------------------------
-- FileName		:	战斗_界流风.lua
-- Author		:	xiaoyang
-- CreateTime	:	2004-12-15 14:29:59
-- Desc			:	界流风
-------------------------------------------------------------------------
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\master\\lib_setmembertask.lua")

function OnDeath()
Uworld1001 = nt_getTask(1001)
	if (Uworld1001 == 100 ) then
		SetMemberTask(1001, 100, 110, newtask2)
	end
end

function newtask2()
	AddOwnExp(50000)
	AddExp_Skill_Extend(50000)
	Msg2Player("Bạn lấy được Hoàng Kim Lân.")
	Msg2Player("Bạn có thể về Đại Lý gặp Mạc Sầu.")
	Talk(1, "", "Hoàng Kim Lân ở đây! Ngươi cầm đi! Thứ này hại cả đời Công tử ta! Đây là ma vật, ngươi hãy cẩn thận!")
end
