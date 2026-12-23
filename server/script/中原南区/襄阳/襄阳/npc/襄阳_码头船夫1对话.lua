--中原南区 襄阳府 码头船夫1对话
--suyu
--200306015

CurWharf = 4;
Include("\\script\\global\\station.lua")
Include("\\script\\missions\\autohang\\function.lua")

---------------------------------------------------------------
function main(sel)
	--if (GetLevel() >= 50) then
	--	Say("Nhà ta mấy đời lênh đênh trên Trường Giang, đừng thấy thuyền ta nhỏ mà xem thường, chở 4,5 người cũng không hề hấn gì!", 3, "Ngồi thuyền/WharfFun", "Không ngồi/OnCancel", "Đi Đào Hoa đảo (3) /go_thd");
	--else
	--	Say("Nhà ta mấy đời lênh đênh trên Trường Giang, đừng thấy thuyền ta nhỏ mà xem thường, chở 4,5 người cũng không hề hấn gì!", 2, "Ngồi thuyền/WharfFun", "Không ngồi/OnCancel");
	--end
end;

---------------------------------------------------------------
function  OnCancel()

   Say("Không có tiền ngồi thuyền thì ngươi đi bộ vậy! ",0)

end;

---------------------------------------------------------------
function go_thd()
	nRet = aexp_gotothd(237);
	-- if (nRet == 1) then
	--	Msg2Player("船夫：最近去桃花岛的人可真多。好吧，你坐好喽！")
	if (nRet == -1) then
		Talk(1,"","Phí đi thuyền đến Đào Hoa Đảo "..AEXP_TICKET.."Lượng, ngươi có đủ không? ")
	end
end
---------------------------------------------------------------
