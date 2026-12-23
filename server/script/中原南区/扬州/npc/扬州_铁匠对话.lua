--中原南区 扬州府 铁匠对话

Include("\\script\\global\\global_tiejiang.lua")

TIEJIANG_DIALOG = "<dec><npc>Ngươi có phải là hiệp khách? ở đây có các loại binh khí, ngươi thích loại nào?"

function main(sel)
	tiejiang_city()
end;

function yes()
Sale(4);  			--弹出交易框
end;

