--江南区 临安府 长江码头船夫对话
--suyu
--20031029

CurWharf = 11;
Include("\\script\\global\\station.lua")
Include("\\script\\missions\\autohang\\function.lua")

function main(sel)
	--if (GetLevel() >= 50) then
	--	Say("Thuyền của ta không phải tầm thường! Từng chở qua đại thần tể tướng của triều đình! Muốn đi đâu phải đặt trước!", 3, "Ngồi thuyền/WharfFun", "Không ngồi/OnCancel", "<#> Đi Đào Hoa đảo (1) ["..AEXP_TICKET.."<#> Lượng]/go_thd");
	--else
	--	Say("Thuyền của ta không phải tầm thường! Từng chở qua đại thần tể tướng của triều đình! Muốn đi đâu phải đặt trước!", 2, "Ngồi thuyền/WharfFun", "Không ngồi/OnCancel")
	--end
end;

function  OnCancel()
   Talk(1,"","Không tiền không thể ngồi thuyền! ")
end;

function go_thd()
	nRet = aexp_gotothd(235);
	-- if (nRet == 1) then
	--	Msg2Player("船夫：最近去桃花岛的人可真多。好吧，你坐好喽！")
	if (nRet == -1) then
		Talk(1,"","<#> Phí đi Đào Hoa đảo"..AEXP_TICKET.."<#> ngân lượng, ngươi trả nổi không?")
	end
end
