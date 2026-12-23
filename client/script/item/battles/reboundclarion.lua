Include( "\\script\\item\\checkmapid.lua" )

function EatMedicine()
	CastSkill( 510, 1);		-- 3分钟内，减少附近敌方玩家伤害反弹20%
	Msg2Player("Bạn sử dụng 1 Kháng đạn chi giác");
end