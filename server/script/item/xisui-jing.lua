--Create by yfeng ,2004-3-9
--感悟之书，80级以上玩家使用之后，可以获得1点潜能
--玩家每升2级，可以多一点潜能点，做多获得5点潜能点
--即：89级以上玩家使用可以获得5点潜能点
--该物品同一玩家只能使用15次
--任务变量81低4位表示使用该物品的次数
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
function main(sel)
	times = GetTask(81)
	point= {
		{pot=1,msg="một điểm"},
		{pot=2,msg="một vài"},
		{pot=3,msg="một số"},
		{pot=4,msg="không ít"},
		{pot=5,msg="hơi nhiều"}
	}
	str ={
		"Bạn đã xem kỹ quyển Tẩy Tủy Kinh nhưng không thể hiểu: ( ",
		"Bạn đã đọc Tẩy Tủy Kinh, nhận được %s",
		"Bạn đã xem kỹ quyển Tẩy Tủy Kinh nhưng không thể hiểu: ( "
	}
	level = GetLevel()
	if(level < 80) then  --等级太低，不让使用
		Msg2Player(str[1])
		return 1
	end
	if(times > GioiHanTTK) then --使用超过次数
		Msg2Player("Sử dụng lần thứ: "..times.." - "..str[3])
	return 1
	end
	if(level > 89) then --按等级分配潜能
		level = 89
	end
	index = floor((level -80)/2) +1
	AddProp(point[index].pot)
	SetTask(81,times+1)
	Msg2Player(format(str[2],point[index].msg))
	return 0
end

