
function add483()
		level = random(10,20);
		AddSkillState(483, level, 0, 1080 )	--增加玩家内雷伤害
		Msg2Player("<#> Bạn nhận được <color=0xB5FDD7> Lôi sát nội công trong 1 phút tăng:"..(level*10).."<#> điểm")	
end

function add499()
		level = random(10,30);
		AddSkillState(499, level, 0, 1080 )	--增加玩家外雷伤害
		Msg2Player("<#> Bạn nhận được <color=0xB5FDD7> Lôi sát ngoại công trong 1 phút tăng:"..(level*10).."<#> điểm")	
end

Tab={add483}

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

