-- 临安　路人　谢大爷
-- byÊºDan_Deng(2003-09-16)
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main()
	if allbrother_0801_CheckIsDialog(192) == 1 then
		allbrother_0801_FindNpcTaskDialog(192)
		return 0;
	end
	Talk(1,"","Con dâu của ta thật ngoan. Còn hơn cả con ruột. Hôm qua ta bị trúng gió, nó lo lắng cho ta mọi thứ,bây giờ lại đi mua thuốc rồi. ")
end;
