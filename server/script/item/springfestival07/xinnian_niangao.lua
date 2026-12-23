-- script viet hoa By http://tranhba.com  năm mới năm cao 
-- script viet hoa By http://tranhba.com p=1342 liên dong thập cẩm năm cao 100w kinh nghiệm 
-- script viet hoa By http://tranhba.com p=1343 hoa quế trăm quả năm cao 200w kinh nghiệm 
-- script viet hoa By http://tranhba.com p=1344 lý mùi cá thước năm cao 500w kinh nghiệm 
-- script viet hoa By http://tranhba.com  chặn tới nhật kỳ 2007-3-6 

Include("\\script\\item\\springfestival07\\xinnian_head.lua")

function main(nItemIdx) 
if (isTakeXinNianItem(nItemIdx) ~= 1) then 
return 1; 
end; 

local _, _, np = GetItemProp(nItemIdx); 
local nCurExp = GetTask(TSK_XINNIANNIANGAO_MAXEXP); 
if (nCurExp >= XINNIAN_MAXEXP) then 
Say("Ngươi chịu không ít năm cao , lại nhìn thấy năm cao một chút cũng không muốn ăn rồi . ", 0); 
return 1; 
end; 

if (np == 1342) then 
nAddExp = 1000000; 
elseif (np == 1343) then 
nAddExp = 2000000; 
elseif (np == 1344) then 
nAddExp = 5000000; 
else 
return 1; 
end; 

local szmsg = format("Ngươi thu được %d kinh nghiệm trị giá ",nAddExp); 
	if (nCurExp + nAddExp > XINNIAN_MAXEXP) then
nAddExp = XINNIAN_MAXEXP - nCurExp; 
szmsg = format("Ngươi thu được %d kinh nghiệm trị giá , cũng nữa không muốn ăn năm cao liễu ",nAddExp); 
end; 

AddOwnExp(nAddExp); 
	SetTask(TSK_XINNIANNIANGAO_MAXEXP, nCurExp+nAddExp);
Msg2Player(szmsg); 
WriteLog(format("[ năm mới năm cao ]\t%s\tName:%s\tAccount:%s\t sử dụng một %s đạt được %d kinh nghiệm ",GetLocalDate("%Y-%m-%d %H:%M:%S"), GetName(), GetAccount(), GetItemName(nItemIdx),nAddExp)); 
end;
