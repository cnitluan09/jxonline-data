-------------------------------------------------------------------------
-- FileName		:	enemy_ruanmingyuan.lua
-- Author		:	xiaoyang
-- CreateTime	:	2004-12-25 15:04:14
-- Desc			:	战斗_阮明远
-------------------------------------------------------------------------
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\lib_setmembertask.lua")

function OnDeath()
Uworld1060 = nt_getTask(1060)
	if ( Uworld1060 == 100 ) then
		SetMemberTask(1060,100,110,zhengbranch2) 
	end
end

function zhengbranch2()
	AddOwnExp(60000)
	AddExp_Skill_Extend(60000)
	Msg2Player("Bạn đã hạ gục Nguyễn Minh Viễn, có thể trở về phục mệnh với Thác Bạt Hoài Xuyên.")
	Talk(1,"","Nghiệp lớn chưa thành, chết không cam tâm.....")
end
