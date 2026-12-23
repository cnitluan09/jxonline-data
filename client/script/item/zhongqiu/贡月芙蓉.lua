--Create by mengfan ,2004-9-14
--贡月芙蓉
--作用：中秋高级月饼之一，作用同洗髓经，80级以上玩家使用，增加5点潜能点。
--获得条件：集齐获得此物品所需要的所有单字。
--限制说明：该物品要求人物等级80级时使用有效，每人最多使用3次。
--任务变量701低4位表示使用该物品的次数



function main(sel)
	times = GetTask(701)
        str ={
		"<#> Bạn cắn thử một miếng Cống Nguyệt Phù Dung, kết quả không có chuyện gì xảy ra.: (",
		"<#> Bạn cắn một miếng Cống Nguyệt Phù Dung, cảm thấy cơ thể khỏe hẳn, kinh mạch lưu thông.",
		"<#> Bạn đã ăn 3 cái Cống Nguyệt Phù Dung, không thể dùng tiếp."
	        }
	level = GetLevel()
	if(level < 80) then     --等级太低，不让使用
		Msg2Player(str[1])
		return 1
	end
	if(times > 2) then      --使用超过次数
		Msg2Player(str[3])
		return 1
	end
	AddProp(5)              --潜能点增加5点
	time=date("%m%d%H%M%S")
        name=GetName()
	WriteLog("Người chơi"..name.."Tại"..time.."Ăn hết một cái Bánh Trung thu Cống Nguyệt Phù Dung")
	SetTask(701,times+1)
	Msg2Player(str[2])
	return 0
end	