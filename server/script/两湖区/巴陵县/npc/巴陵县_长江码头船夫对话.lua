--两湖区 巴陵县 长江码头船夫对话
--suyu
--200306015
-- Update: Dan_Deng(2003-08-21) 降低出村等级要求为5级

CurWharf = 5;
Include("\\script\\global\\station.lua")

function main(sel)
	--if (GetLevel() >= 5) then		--等级达到五级
	--	Say("Ta có biệt hiệu là 'Lãng Lý Bạch Điều', ba đời đều sống dựa vào sông nước! Khắp Ba Lăng huyện này không có ai là đối thủ! Khách quan muốn đi đâu!", 2, "Ngồi thuyền/WharfFun", "Không ngồi/OnCancel")
	--else		
	--	Talk(1,"","Bên ngoài loạn lạc, xem ngươi trói gà không chặt! Ra ngoài thôn ta e không giữ được mạng đâu!")
	--end
end;

function  OnCancel()
   Talk(1,"","Không tiền không thể ngồi thuyền! ")
end;
