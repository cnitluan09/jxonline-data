--暗道守卫
function main()
	Say("Đây là mật đạo dùng để bí mật ra khỏi thành tập kích quân địch! Bạn muốn dùng mật đạo này không?", 2, "Muốn /OnGo", "Không muốn /OnCancel");
end

function OnGo()
	local mapid = 221
	local i = random(0,1);
	
	if (i == 0) then
		NewWorld(mapid,1739,3513)
	else
		NewWorld(mapid,1836,3405)
	end
	
	SetFightState(1);
end

function OnCancel()
end
