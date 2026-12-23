function OnDeath()
	if (GetTask(126) == 45) then
		SetTask(126,50)
		Msg2Player("Giết chết kẻ thần bí, giải cứu Đoàn Tư Thành ")
		AddNote("Giết chết kẻ thần bí, giải cứu Đoàn Tư Thành ")
		Talk(1,"Uworld126_kill","Sẽ có người đến tìm ngươi báo thù cho ta. ")
	end
end

function Uworld126_kill()
	SetFightState(0)
	NewWorld(162,1531,3157)
end
