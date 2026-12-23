--莫愁女
--by xiaoyang (2004\12\15)
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\master\\lib_setmembertask.lua")

function OnDeath()
Uworld1001 = nt_getTask(1001)
	if (Uworld1001 == 30) then
		SetMemberTask(1001,30,40,newtask1) --环节3end
	end
end

function newtask1()
	AddOwnExp(20000)
	AddExp_Skill_Extend(20000)
	Msg2Player("Mạc Sầu bảo bạn về thành nói chuyện")
	Talk(1,"","Đừng tưởng ngươi đánh ngất được ta, nếu ta không trúng độc thì ngươi đâu phải là đối thủ. Về thành rồi nói chuyện!")
end
		
