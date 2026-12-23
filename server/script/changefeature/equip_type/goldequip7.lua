Include("\\script\\changefeature\\equip_tryon.lua")

local tb = tbEquipTryOn:NewTemplate("Vũ Khí Song Đao")

tb.szFile_Male = "\\settings\\changefeature\\goldequipsongdao_male.txt"
tb.szFile_Female = "\\settings\\changefeature\\goldequipsongdao_female.txt"




function tb:TryOn(nNo)
	self:ChangeFeature(-1, -1,nNo,-1)
end

function tb:CheckEquip(nItemIndex)
	
	local nG, nD,nP = GetItemProp(nItemIndex)
	local nQuality = GetItemQuality(nItemIndex)
	--if nQuality ~= 1 and nQuality ~= 4 then
		--Talk(1, "", "Đây không phải là trang bị hoàng kim.")
		--return
	--end
	if nG ~= 0 then
		Talk(1, "", "Đây không phải là trang bị")
		return 
	end
	if nP ~= 5 then
		Talk(1, "", "Vũ khí này không phải là song đao.")
		return 
	end
	return 1
end

tb:LoadFile()