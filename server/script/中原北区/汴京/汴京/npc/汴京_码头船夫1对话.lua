--中原北区 汴京府 码头船夫1对话
--suyu
--200306015

CurWharf = 3;
Include("\\script\\global\\station.lua")
Include("\\script\\missions\\autohang\\function.lua")
---------------------------------------------------------------
function main(sel)
	--if (GetLevel() >= 50) then
	--	Say("Sông Hoàng Hà uốn lượn chín khúc, chúng tôi đã quen sống ở đây, biết được những chỗ nguy hiểm. Không biết khách nhân muốn đi đến đoạn nào? Có đi không? ", 3, "Ngồi thuyền/WharfFun", "Không ngồi/OnCancel", "Đi Đào hoa đảo (4) /go_thd");
	--else
	--	Say("Sông Hoàng Hà uốn lượn chín khúc, chúng tôi đã quen sống ở đây, biết được những chỗ nguy hiểm. Không biết khách nhân muốn đi đến đoạn nào? Có đi không? ", 2, "Ngồi thuyền/WharfFun", "Không ngồi/OnCancel");
	--end

end;

---------------------------------------------------------------
function  OnCancel()

   Say("Không tiền không thể lên thuyền! ",0)

end;

---------------------------------------------------------------
function go_thd()
	nRet = aexp_gotothd(238);
	-- if (nRet == 1) then
	--	Msg2Player("船夫：最近去桃花岛的人可真多。好吧，你坐好喽！")
	if (nRet == -1) then
		Talk(1,"","Phí đi thuyền đến Đào Hoa Đảo "..AEXP_TICKET.."Lượng, ngươi có đủ không? ")
	end
end
---------------------------------------------------------------
