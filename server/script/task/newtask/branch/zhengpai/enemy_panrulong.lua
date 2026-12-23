-------------------------------------------------------------------------
-- FileName		:	enemy_panrulong.lua
-- Author		:	xiaoyang
-- CreateTime	:	2004-12-25 15:04:14
-- Desc			:	战斗_潘如龙
-------------------------------------------------------------------------
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\lib_setmembertask.lua")

function OnDeath()
Uworld1050 = nt_getTask(1050)
	if (Uworld1050 == 120 ) then
		SetMemberTask(1050,120,130,zhengbranch1) 
	end
end

function zhengbranch1()
	AddOwnExp(50000)
	AddExp_Skill_Extend(50000)
	Msg2Player("Phan Như Long lúc sắp chết nói, hắn ta không phải là người hành thích Nhạc Phi! Hoàn thành nhiệm vụ.Bạn có thể về gặp Ngạo Vân Tông.")
	Talk(1,"","Phan Như Long: Năm xưa giết Nhạc Phi là kẻ khác, ta chẳng qua là một tên lâu la mà thôi.")
end


