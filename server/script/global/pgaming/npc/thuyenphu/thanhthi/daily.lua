--西南南区 大理府 长江码头船夫对话
--suyu
--20031029

CurWharf = 9;
Include("\\script\\global\\station.lua")
Include("\\script\\missions\\autohang\\function.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
---------------------------------------------------------------
function main(sel)
	if (GetLevel() >= 50) then
		Say("Sông Hoàng Hà uốn lượn chín khúc cong, em ở vùng biển anh trên núi, cách nhau Thương Sơn Nhĩ Hải, muốn gặp cũng không được.", 3, "Ngồi thuyền/WharfFun", "Không ngồi/OnCancel", "Đi Đào Hoa đảo (5) /go_thd")
	else
		Say("Sông Hoàng Hà uốn lượn chín khúc cong, em ở vùng biển anh trên núi, cách nhau Thương Sơn Nhĩ Hải, muốn gặp cũng không được.", 2, "Ngồi thuyền/WharfFun", "Không ngồi/OnCancel")
	end

	if (GetLevel() >= 50) and CauCa == 1 then
		Say("Sông Hoàng Hà uốn lượn chín khúc cong, em ở vùng biển anh trên núi, cách nhau Thương Sơn Nhĩ Hải, muốn gặp cũng không được.", 4,"Đưa ta đến địa điểm câu cá/dendiadiemcauca", "Ngồi thuyền/WharfFun", "Không ngồi/OnCancel", "Đi Đào Hoa đảo (5) /go_thd")
	end
end;

function  OnCancel()
   Talk(1,"","Không tiền không thể ngồi thuyền! ")
end;

---------------------------------------------------------------
function go_thd()
	nRet = aexp_gotothd(239);
	-- if (nRet == 1) then
	--	Msg2Player("船夫：最近去桃花岛的人可真多。好吧，你坐好喽！")
	if (nRet == -1) then
		Talk(1,"","Phí đi thuyền đến Đào Hoa Đảo "..AEXP_TICKET.."Lượng, ngươi có đủ không? ")
	end
end
---------------------------------------------------------------
