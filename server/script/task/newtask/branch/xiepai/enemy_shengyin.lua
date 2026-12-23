-------------------------------------------------------------------------
-- FileName		:	enemy_shengyin.lua
-- Author		:	xiaoyang
-- CreateTime	:	2004-12-25 15:04:14
-- Desc			:	战斗_盛尹
-------------------------------------------------------------------------
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\lib_setmembertask.lua")

function OnDeath()
Uworld1061 = nt_getTask(1061)
	if ( Uworld1061 == 100 ) then
		SetMemberTask(1061,100,110,zhengbranch2) 
	end
end

function zhengbranch2()
	AddOwnExp(600000)
	AddExp_Skill_Extend(600000)
	Msg2Player("Bạn đã hạ gục Thịnh Doãn, hãy quay về phục mệnh Thác Bạt Hoài Xuyên.")
	Talk(1,"","Kim Cẩu! Giết ta, thành Tương Dương cũng không bị các ngươi phá được! Chỉ cần toàn dân một lòng, không có việc gì không thể!")
end

