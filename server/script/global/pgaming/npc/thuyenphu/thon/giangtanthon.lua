--西南北区 江津村 码头船夫对话
--suyu
--200306015
-- Update: Dan_Deng(2003-08-21) 降低出村等级要求为5级

CurWharf = 2;
Include("\\script\\global\\station.lua")
---------------------------------------------------------------
function main(sel)

if (GetLevel() >= 5) then		--等级达到十级
	Say("Muốn ngồi thuyền đi đâu vậy?", 2, "Ngồi thuyền/WharfFun", "Không ngồi/OnCancel");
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
   Say("Không tiền không thể lên thuyền! ",0)
end;

---------------------------------------------------------------
