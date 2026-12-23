-------------------------------------------------------------------------
-- FileName		:	enemy_luchangtian.lua
-- Author		:	xiaoyang
-- CreateTime	:	2004-12-25 15:04:14
-- Desc			:	战斗_路长天
-------------------------------------------------------------------------
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\lib_setmembertask.lua")
Include("\\script\\task\\newtask\\branch\\branch_prize.lua")
function OnDeath()
Uworld1054 = nt_getTask(1054)
	if (Uworld1054 == 80 ) then
		SetMemberTask(1054,80,90,Uworld1054_give) 
	end
end

function Uworld1054_give()
	AddOwnExp(15000)
	AddExp_Skill_Extend(15000)
	Msg2Player("Lộ Trường Thiên đã bị bạn khuất phục, nhiệm vụ hoàn thành, bạn có thể về tìm Bảo kê sòng bạc.")
	Talk(1,"","Không ngờ ta suốt đời ngang dọc cuối cùng lại bị bại dưới tay một tiểu tử! Nhục nhã thay!")
end
