CurWharf = 10;
Include("\\script\\global\\station.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")

function main(sel)
	if (GetLevel() >= 5) then		
		Say("Chúng ta làm công ở trên thuyền này thât là cực khổ! Nắng cháy! Gió quật! Bây giờ lại gặp sóng to gió lớn, e rằng sẽ không ai sống sót!", 2, "Ngồi thuyền/WharfFun", "Không ngồi/OnCancel")
	else		
		Talk(1,"","Bên ngoài loạn lạc, xem ngươi trói gà không chặt! Ra ngoài thôn ta e không giữ được mạng đâu!")
	end
end;

---------------------------------------------------------------
function dendiadiemcauca()
local nRanDom = random(1,2)
if nRanDom == 1 then
NewWorld(1009, 1241, 3081)
SetFightState(0)
else
NewWorld(1009, 1566, 2511)
SetFightState(0)
end
end
---------------------------------------------------------------
function  OnCancel()
   Talk(1,"","Không tiền không thể ngồi thuyền! ")
end;