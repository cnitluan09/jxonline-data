MOONCAKE_MAX_EXP = 100000000
function main()
	local tbEXP = {500000, 1000000, 1500000}
	local eatexp = GetTask(1568)
	if (eatexp >= MOONCAKE_MAX_EXP) then
		Msg2Player("<#> Ngài đã ăn nhiều bánh trung thu rồi!")
		return 1
	end
	
	local rannum = random(getn(tbEXP))
	local mooncake_addexp = tbEXP[rannum]
	if ( mooncake_addexp + eatexp > MOONCAKE_MAX_EXP ) then
		mooncake_addexp = MOONCAKE_MAX_EXP - eatexp
	end
	AddOwnExp(mooncake_addexp)
	SetTask(1568, eatexp + mooncake_addexp)
	if(GetTask(1568) >= MOONCAKE_MAX_EXP) then
		Msg2Player("<#> Ngài đã ăn nhiều bánh trung thu rồi!")
	else
		Msg2Player( "<#> Bạn có thể thông qua việc ăn bánh trung thu để nhận<color=yellow>"..(MOONCAKE_MAX_EXP - GetTask(1568)).."<#> <color>điểm kinh nghiệm" )
	end
	WriteLog(date("%y-%m-%d,%H:%M,").."ACCOUNT:"..GetAccount()..",NAME:"..GetName()..", use yuebing_dhlianrong, get "..mooncake_addexp.." experience")
end
