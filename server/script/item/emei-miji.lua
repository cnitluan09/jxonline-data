--Create by yfeng 2004-3-9
--Modified by fangjieying 2003-5-16
--峨嵋秘籍，作用80级以上的峨嵋弟子使用之后，可以加1点技能点
--包括出师，不包括转门派以前的
--该物品最多只能使用15次
--任务变量80低4位表示使用该物品的次数
function main(sel)
	times = mod(GetTask(80),16)
	party = GetLastAddFaction()
	str={
		"Bạn cầm quyểnNga Mi Mật Tịchnghiên cứu đã nửa ngày, kết quả không lĩnh ngộ được gì. ",
		"Bạn cầm quyểnNga Mi Mật Tịchnghiên cứu đã nửa ngày, kết quả lĩnh ngộ chút ít. ",
		"Bạn cầm quyểnNga Mi Mật Tịchnghiên cứu đã nửa ngày, kết quả đạt được một vài điều tâm đắc ",
		"Bạn đã đọcNga Mi Mật Tịchrất kỹ, ngộ ra được một vài điều tâm đắc. "
		}
	if(party ~= "emei") then     -- 不是峨嵋派 
		Msg2Player(str[1])
		return 1
	elseif (GetLevel()<80) then    -- 是峨嵋派，但等级小于80
		Msg2Player(str[2])
		return 1
	elseif(times > 14) then        -- 使用次数已达到上限
			Msg2Player(str[4])
		return 1
	else
		AddMagicPoint(1)            -- 加技能点1
		SetTask(80,times+1)
		Msg2Player(str[3])
		return 0
	end
end