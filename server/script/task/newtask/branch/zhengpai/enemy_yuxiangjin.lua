-------------------------------------------------------------------------
-- FileName		:	enemy_yuxiangjin.lua
-- Author		:	xiaoyang
-- CreateTime	:	2004-12-25 15:04:14
-- Desc			:	战斗_渝湘津
-------------------------------------------------------------------------
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\lib_setmembertask.lua")
Include("\\script\\task\\newtask\\branch\\branch_prize.lua")
function OnDeath()
Uworld1052 = nt_getTask(1052)
Uworld1056 = nt_getTask(1056)
name = GetName()
	if ( Uworld1052 == 100 ) then
		SetMemberTask(1052,100,110,zhengbranch3) 
	elseif ( Uworld1056 == 60 ) then
		SetMemberTask(1056,60,70,zhengbranch4) 
	end
end

function zhengbranch3()
	AddOwnExp(260000)
	AddExp_Skill_Extend(260000)
	Msg2Player("Bạn tha cho Du Sương Tân, hoàn thành nhiệm vụ. Quay về tìm Ngạo Vân Tông.")
	Talk(1,"",name..":Du Sương Tân, hôm nay ta không giết ngươi. Hy vọng ngươi hãy trốn thật xa đừng bao giờ ló diện nữa.")
end

function zhengbranch4()
	AddOwnExp(260000)
	AddExp_Skill_Extend(260000)
	Msg2Player("Bạn đã khuất phục Du Sương Tân, hoàn thành nhiệm vụ. Quay về gặp Liễu Nam Vân phục mệnh.")
	Talk(1,"",name..":Du Sương Tân, hãy đi đi.")
end

