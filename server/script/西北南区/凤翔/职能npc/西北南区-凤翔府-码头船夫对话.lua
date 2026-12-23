--西北南区 凤翔府 码头船夫对话
--suyu
--200306015

CurWharf = 1;
Include("\\script\\global\\station.lua")
Include("\\script\\missions\\autohang\\function.lua")
---------------------------------------------------------------
function main(sel)
	--if (GetLevel() >= 50) then
	--	Say("Hoàng hà chín khúc uốn quanh, em bờ bên ấy còn anh bên này....", 3, "Ngồi thuyền/WharfFun", "Không ngồi/OnCancel", "Đi Đào Hoa đảo (7) /go_thd");
	--else
	--	Say("Hoàng hà chín khúc uốn quanh, em bờ bên ấy còn anh bên này....", 2, "Ngồi thuyền/WharfFun", "Không ngồi/OnCancel");
	--end

end;

---------------------------------------------------------------
function  OnCancel()

   Say("Không tiền không thể lên thuyền! ",0)

end;

---------------------------------------------------------------
function go_thd()
	nRet = aexp_gotothd(241);
	-- if (nRet == 1) then
	--	Msg2Player("船夫：最近去桃花岛的人可真多。好吧，你坐好喽！")
	if (nRet == -1) then
		Talk(1,"","Phí đi thuyền đến Đào Hoa Đảo "..AEXP_TICKET.."Lượng, ngươi có đủ không? ")
	end
end
---------------------------------------------------------------
