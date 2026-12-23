--西南北区 成都 船夫对话

CurWharf = 9;
Include("\\script\\global\\station.lua")
Include("\\script\\missions\\autohang\\function.lua")
---------------------------------------------------------------
function main(sel)
	if (GetLevel() >= 50) then
		Say("ở đây tuy không có bếu tàu nhưng ta cũng có cách đưa ngươi đi!", 2, "Đi Đào Hoa đảo (6) /go_thd", "Không ngồi/OnCancel")
	else
		Talk(1, "", "Không biết bao giờ ở đây mới có một bến tàu!")
	end
end;

function  OnCancel()
   Talk(1,"","Không tiền không thể ngồi thuyền! ")
end;

---------------------------------------------------------------
function go_thd()
	nRet = aexp_gotothd(240);
	-- if (nRet == 1) then
	--	Msg2Player("船夫：最近去桃花岛的人可真多。好吧，你坐好喽！")
	if (nRet == -1) then
		Talk(1,"","Phí đi thuyền đến Đào Hoa Đảo "..AEXP_TICKET.."Lượng, ngươi có đủ không? ")
	end
end
---------------------------------------------------------------
