
local tbItemMagic = 
{
	--详细ID且只能是magicscript.txt下的物品
	[2795] =  {nId = 668, nLevel = 5, szName = "Huyễn Huân Hãm Tĩnh"},
	[2796] =  {nId = 669, nLevel = 10, szName = "Bẫy làm chậm"},
}


function main(nItemIndex)
	--需要检查使用的地图

	local _,_,nId = GetItemProp(nItemIndex)
	local tbSkill = %tbItemMagic[nId]
	CastSkill(tbSkill.nId, tbSkill.nLevel)
	Msg2Player(format("Đại hiệp đã %s 1 <color=0xB5FDD7>%s<color>", tbSkill.szDo or "sắp xếp", tbSkill.szName))
	
end