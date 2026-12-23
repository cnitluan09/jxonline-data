--Create by mengfan 2004-9-14
--奉月果蓉
--作用：中秋高级月饼之一，作用同武林秘籍，80级以上玩家使用，增加一点武功技能点。
--获得条件：集齐获得此物品所需要的所有单字。
--限制说明：该物品要求人物等级80级时使用有效，每人最多使用2次。
--任务变量700低4位表示使用该物品的次数

function main(sel) 
	times = GetTask(700)
	str={
		"<#> Bạn thử cắn một miếng Phụng Nguyệt Quả Dung, kết quả không có chuyện gì xảy ra.: (",
		"<#> Bạn cắn một miếng Phụng Nguyệt Quả Dung, kết quả phát hiện võ công không có gì thay đổi.",
		"<#> Bạn thử cắn một miếng Phụng Nguyệt Quả Dung, kết quả phát hiện có luồng chân khí trong người đang vận chuyển",
		"<#> Bạn đã ăn 2 cái Phụng Nguyệt Quả Dung, không thể dùng tiếp."
		}
	if(times > 1) then                -- 使用次数已达到上限
		Msg2Player(str[4])
		return 1
	elseif (GetLevel() < 80) then     -- 等级小于80
		Msg2Player(str[2])
		return 1
	else                            	
		AddMagicPoint(1)          -- 奖励1点技能点
		time=date("%m%d%H%M%S")
	        name=GetName()
	    	WriteLog("Người chơi"..name.."Tại"..time.."Ăn hết một cái Bánh Trung thu Phụng Nguyệt Quả Dung")
		SetTask(700,times+1)
		Msg2Player(str[3])
		return 0
	end
end