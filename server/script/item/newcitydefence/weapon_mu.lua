
function add480()
		level = random(1,5);
		AddSkillState(480, level, 0, 1080 )	--增加玩家内毒伤害
		Msg2Player("<#> Bạn nhận được <color=0xB5FDD7> Độc sát nội công trong 1 phút tăng:"..(level*10).."<#> điểm")	
end

function add485()
		level = random(1,5);
		AddSkillState(485, level, 0, 1080 )	--增加玩家外毒伤害
		Msg2Player("<#> Bạn nhận được <color=0xB5FDD7> Độc sát ngoại công trong 1 phút tăng:"..(level*10).."<#> điểm")	
end

Tab={add480,add485}

function IsPickable( nItemIndex, nPlayerIndex )
	return 1;
end

function PickUp( nItemIndex, nPlayerIndex )
	if( IsMyItem( nItemIndex ) ) then
		i = random(getn(Tab))
		Tab[i]();
		return 0;	-- 删除物品
	end
end

