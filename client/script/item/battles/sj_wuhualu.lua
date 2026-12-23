IncludeLib("BATTLE")
Include("\\script\\battles\\battlehead.lua")
Include("\\script\\item\\battles\\addmarshalpoint.lua")

function add471()
		level = random(2,10);
		AddSkillState(471, level, 0, 12 )	--增加玩家血量和内力
		Msg2Player("<#> Bạn nhận được <color=0xB5FDD7> hồi phục sinh lực trong nửa giây"..(level*500).."<#> điểm và hồi phục nội lực trong nửa giây"..(level*500).."<#> điểm")	
end

function add472()
		level = random(1,10);
		AddSkillState(472, level, 0, 540 )	--增加玩家血量和内力持续恢复
		Msg2Player("<#> Bạn nhận được <color=0xB5FDD7> 30 giây hồi phục sinh lực, hồi phục mỗi nửa giây"..(level*100).."<#> điểm và 30 giây hồi phục nội lực, hồi phục mỗi nửa giây"..(level*100).."<#> điểm")	
end

function add490()
		level = random(10,20);
		AddSkillState(490, level, 0, 540 )	--增加玩家血量和内力上限
		Msg2Player("<#> Bạn nhận được <color=0xB5FDD7> mức sinh lực 30 giây tăng:"..(level*100).."<#> điểm và trong 30 giây mức nội lực tăng:"..(level*100).."<#> điểm")	
end

Tab={add471,add472,add490}

function IsPickable( nItemIndex, nPlayerIndex )
	return 1;
end

function PickUp( nItemIndex, nPlayerIndex )
	if( IsMyItem( nItemIndex ) ) then
		i = random(getn(Tab))
		Tab[i]();
		BT_SetData(PL_GETITEM, BT_GetData(PL_GETITEM) + 1);
		bt_addtotalpoint(BT_GetTypeBonus(PL_GETITEM, GetCurCamp()))
		checkbattlerule(BT_GetTypeBonus(PL_GETITEM, GetCurCamp()))
		BT_SortLadder();
		BT_BroadSelf();
		return 0;	-- 删除物品
	end
end

