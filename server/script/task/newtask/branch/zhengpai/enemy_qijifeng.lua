-------------------------------------------------------------------------
-- FileName		:	enemy_qijifeng.lua
-- Author		:	xiaoyang
-- CreateTime	:	2005-1-5 15:04:14
-- Desc			:	战斗_齐即风
-------------------------------------------------------------------------
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\lib_setmembertask.lua")

function OnDeath()
Uworld1053 = nt_getTask(1053)
	if ( Uworld1053 == 60 ) then
		SetMemberTask(1053,60,70,zhengbranch4) 
	end
end

function zhengbranch4()
	AddOwnExp(600000)
	AddExp_Skill_Extend(600000)
	Msg2Player("Bạn đã đánh bại Tề Tức Phong, trước khi lâm chung nói một câu rất khó hiểu. Bạn cảm thấy nên quay về hỏi Ngạo Vân Tông.")
	Talk(1,"","Ha ha! Ngươi tưởng là Nhạc Phi do ta giết sao? Ta cho ngươi biết đừng hòng tìm ra thủ phạm......")
end
