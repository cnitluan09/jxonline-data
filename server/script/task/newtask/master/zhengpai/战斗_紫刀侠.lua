-------------------------------------------------------------------------
-- FileName		:	战斗_紫刀侠.lua
-- Author		:	xiaoyang
-- CreateTime	:	2004-12-15 14:35:34
-- Desc			:	紫刀侠
-------------------------------------------------------------------------
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\master\\lib_setmembertask.lua")

function OnDeath()
	Uworld1001 = nt_getTask(1001)
	if ( Uworld1001 == 170 ) then
		SetMemberTask(1001,170,180,newtask3)
	end
end

function newtask3()
	AddOwnExp(100000)
	AddExp_Skill_Extend(100000)
	Msg2Player("Bạn đã lấy được Cửu Hiện Chi Chỉ, quay về Đại Lý gặp Mạc Sầu phục mệnh.")
	Talk(1,"","Ta bại dưới tay ngươi, đã phụ lòng huynh đệ phó thác. Chỉ có thể lấy cái chết để báo đáp, ngươi đã lấy được nó rồi, hãy biến đi.")
end
