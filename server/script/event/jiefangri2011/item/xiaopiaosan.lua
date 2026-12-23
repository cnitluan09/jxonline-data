--Forbid use item in seven city - Modified by DinhHQ - 20110425
-- [stripped post-SHXT] Include("\\script\\vng_feature\\forbiditem\\vngforbidspecialitem.lua")
function main(nIndexItem)
	--Forbid use item in seven city - Modified by DinhHQ - 20110425
	if tbVNGForbidItem:IsForbidMap("Tiêu Diêu Tán", {tbVNGForbidItem.SEVEN_CITY}) == 1 then
		return 1
	end
	if tbVNGForbidItem:IsForbidMap("Tiêu Diêu Tán", {tbVNGForbidItem.VLDNB}) == 1 then
		return 1
	end
	CastSkill(1052, 1)
	Msg2Player("Ngươi đã sử dụng 1 Tiêu Diêu Tán")
	return 0
end
