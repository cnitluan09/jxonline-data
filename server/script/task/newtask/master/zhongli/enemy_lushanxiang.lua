-------------------------------------------------------------------------
-- FileName		:	enemy_lushanxiang.lua
-- Author		:	xiaoyang
-- CreateTime	:	2004-12-25 15:06:22
-- Desc			:	战斗_宁将军？
-------------------------------------------------------------------------
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\master\\lib_setmembertask.lua")

function OnDeath()
Uworld1002 = nt_getTask(1002)
	if (Uworld1002 == 80 ) then
		SetMemberTask(1002,80,90,zhongtask2) 
	end
end

function zhongtask2()
	AddOwnExp(50000)
	AddExp_Skill_Extend(50000)
	Msg2Player("Bạn hãy quay về tìm Phó Nam Băng.")
	Talk(1,"","Ta cứ tưởng mình là Thiên hạ đệ nhất khoái thủ, không ngờ ngươi còn nhanh hơn ta.")
end

		
