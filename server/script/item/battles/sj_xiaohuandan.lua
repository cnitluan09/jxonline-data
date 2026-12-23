IncludeLib("BATTLE")
Include("\\script\\battles\\battlehead.lua")
Include("\\script\\item\\battles\\addmarshalpoint.lua")

function add463()
		level = random(2,10);
		AddSkillState(463, level, 0, 12 )	--增加玩家内力
		Msg2Player("<#> Bạn nhận được <color=0xB5FDD7> hồi phục nội lực trong nửa giây"..(level*500).."<#> điểm")	
end

function add465()
		level = random(1,10);
		AddSkillState(465, level, 0, 540 )	--增加玩家内力持续回复
		Msg2Player("<#> Bạn nhận được <color=0xB5FDD7> 30 giây hồi phục nội lực, hồi phục mỗi nửa giây"..(level*100).."<#> điểm")	
end

function add489()
		level = random(10,20);
		AddSkillState(489, level, 0, 540 )	--增加玩家内力上限
		Msg2Player("<#> Bạn nhận được <color=0xB5FDD7> 30 giây mức nội lực tăng::"..(level*100).."<#> điểm")	
end

Tab={add463,add465,add489}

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

