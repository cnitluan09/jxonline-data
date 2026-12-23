--西北北区 龙门镇 黄河码头船夫对话
--suyu
--20031029

CurWharf = 10;
Include("\\script\\global\\station.lua")

function main(sel)
	--if (GetLevel() >= 5) then		--等级达到五级
	--	Say("Chúng ta làm công ở trên thuyền này thât là cực khổ! Nắng cháy! Gió quật! Bây giờ lại gặp sóng to gió lớn, e rằng sẽ không ai sống sót!", 2, "Ngồi thuyền/WharfFun", "Không ngồi/OnCancel")
	--else		
	--	Talk(1,"","Bên ngoài loạn lạc, xem ngươi trói gà không chặt! Ra ngoài thôn ta e không giữ được mạng đâu!")
	--end
end;

function  OnCancel()
   Talk(1,"","Không tiền không thể ngồi thuyền! ")
end;