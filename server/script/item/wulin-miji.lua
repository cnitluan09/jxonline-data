--Create by yfeng 2004-3-9
--Modified by fangjieying 2003-5-16
--武林秘籍，作用80级以上的玩家使用之后，可以加1点技能点
--包括出师，不包括转门派以前的
--该物品最多只能使用15次
--任务变量80低4位表示使用该物品的次数
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
function main(sel) 
	times = GetTask(80)
	str={
		"Bạn cầm quyển Võ Lâm Mật Tịch nghiên cứu cả nửa ngày, kết quả cũng không lĩnh ngộ được gì. ",
		"Bạn cầm quyển Võ Lâm Mật Tịch nghiên cứu cả nửa ngày, kết quả lĩnh ngộ được chút ít. ",
		"Bạn cầm quyển Võ Lâm Mật Tịch nghiên cứu cả nửa ngày, kết quả cũng thu được một vài điều tâm đắc liên quan đến võ công ",
		"Bạn đã nghiền ngẫm kỹ quyển Võ Lâm Mật Tịch, nhưng không thu được điều gì tâm đắc "
		}
	if(times >GioiHanVLMT) then                -- 使用次数已达到上限
		Msg2Player("Sử dụng lần thứ: "..times.." - "..str[4])
		return 1
	elseif (GetLevel() < 80) then     -- 等级小于80
		Msg2Player(str[2])
		return 1
	else                            	-- 奖励1点技能点
		AddMagicPoint(1)
		SetTask(80,times+1)
		Msg2Player(str[3])
		return 0
	end
end