-- 天山雪莲
-- By: Feimingzhi(2007-05-08)
-- Content:90级以下玩家使用天山雪莲直接升到120级。

IncludeLib("SETTING");
Include("\\script\\task\\task_addplayerexp.lua")  --给玩家累加经验的公共函数
Include("\\script\\lib\\pay.lua")


function main( nItemIndex )
    
    local nPLev = GetLevel()
    if nPLev > 90  or nPLev < 50 or IsCharged() < 1 then
        Say("Chỉ có nhân vật cấp độ từ 50 đến 90 (bao gồm cấp 50 và 90) mới có thể sử dụng.", 0)
        return 1
    end
	
    tl_addPlayerExp(1433042000)	--90级0%升到120级0%的总经验值
	nPLev = GetLevel()
	Msg2Player(format("Chúc mừng bạn, đẳng cấp hiện tại của bạn là %d.",nPLev))
	WriteLog(format("[Sử dụng Thiên Sơn Tuyết Liên]\t%s\tName:%s\tAccount:%s\t vừa ăn được 1 Thiên Sơn Tuyết Liên.",
			GetLocalDate("%Y-%m-%d %H:%M"),GetName(), GetAccount()));
end
--
