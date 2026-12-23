-- 临安　职能　铁匠
-- byÊºDan_Deng(2003-09-16)
--update:zhaowenyi(2005-02-20)增加紫色及黄金装备铸造

Include("\\script\\global\\global_tiejiang.lua")


TIEJIANG_DIALOG = "<dec><npc>Gian hàng thợ rèn này là do ông tổ ta truyền lại, tại Lâm An này không người nào không biết, xin hỏi đại hiệp muốn mua món đồ nào?";
function main()
	tiejiang_city(TIEJIANG_DIALOG);
end;


function yes()
	Sale(1);  				--弹出交易框
end;

