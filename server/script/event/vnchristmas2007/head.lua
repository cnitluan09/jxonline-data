xmas2007_findgirl_taskID = 1859		--寻找神秘少女任务变量
xmas2007_findgirl_limit_taskID = 1862		--寻找神秘少女场次
xmas2007_findgirl_gblvalue_taskID = 1245 --全局开启变量
xmas2007_findgirl_exp = 10000000	--寻找神秘少女获得经验

tb_xmas2007_findgirl_item = --寻找神秘少女奖励
{
	100000,--总概率
	{0.00625,{0,143},"Động Sát Bạch Kim Điêu Long Giới"},
	{0.00625,{0,144},"Động Sát Bạch Ngọc Càn Khôn Bội"},
	{0.00625,{0,145},"Động Sát Bạch Kim Tú Phụng Giới"},
	{0.00625,{0,146},"Động Sát Phỉ Thúy Ngọc Hạng Khuyên"},
}

tb_xmas2007_bossmap = 	--随机地图坐标点
{
	[1]=		--凤翔
	{--x,y坐标(神秘圣诞树,阿山,阿雄)
		{1420, 3275},
		{1800, 3069},
		{1810, 3384},
	},
	[37]=		--淀京
	{
		{2021,2821},
		{1600,2817},
		{1801,3411},
	},
	[80]=		--扬州
	{
		{1629, 2868},
		{1549, 3369},
		{1630, 2869},
	},
	[11]=		--成都
	{
		{2964, 4809},
		{2999, 5258},
		{3339, 5157},
	},
	[78]=		-- 襄阳
	{
		{1719, 3355},
		{1690, 3550},
		{1391, 3052},
	},
	[176]=	-- 临安
	{
		{1231,3348},
		{1203,3059},
		{1130,2693},
	},
	[162]=	-- 大理
	{
		{1805,3322},
		{1784,2991},
		{1326,3134},
	},
	[321]=	-- 长白山南
	{
		{1019,2698},
		{1195,2759},
		{1321,2492},
		{1431,3011},
		{1540,2290},
		{1450,3133},
	},
	[322]=  -- 长白山北
	{
		{1609,4101},
		{1603,3509},
		{1705,3541},
		{1795,4054},
		{1831,3411},
		{1976,3586},
		{2049,3598},
	},
}
tb_xmas_city = 		--随机地图
{
	[1] 	= "Phượng Tường",
	[37] 	= "Biện Kinh",
	[80]  = "Dương Châu",
	[11]  = "Thành Đô",
	[78]  = "Tương Dương",
	[176] = "Lâm An",
	[162]	="Đại Lý",
	[321]	="Trường Bạch Sơn Nam",
	[322]	="Trường Bạch Sơn Bắc",
}
tb_xmas_girl = 	--神秘少女
{
	--bossID,等级,五行(-1为随机)
	{1326,95,-1,"Đông Nhi"},
	{1327,95,-1,"Bạch Nhi"},
	{1328,95,-1,"Tuyết Nhi"},
}

tb_xmas_boss = 	--召唤黄金boss
{
	--bossID,等级,五行(-1为随机)
	{1322,95,-1,"Cây giáng sinh thần bí"},
	{1324,95,-1,"A Sơn"},
	{1323,95,-1,"A Hùng"},
}

tbxmas2007_callboss_item =		--召唤黄金boss掉落表
{
	100,--总概率,单件计算
	--概率,{物品ID},数量,名称
	{100,{4,239,1},1,"Tử Thủy Tinh"},
	{100,{4,240,1},1,"Lục Thủy Tinh"},
	{100,{4,238,1},1,"Lam Thủy Tinh"},
	{100,{4,353,1},6,"Tinh Hồng Bảo Thạch"},
	{100,{6,1,1007},1,"Hạt Thủy Tinh"},
	{5,{0,142},1,"Động sát bạch kim điêu long giới"},
	{5,{0,143},1,"Động sát bạch ngọc càn long bội"},
	{5,{0,144},1,"Động sát bạch kim tú phụng giới"},
	{5,{0,145},1,"Động Sát Phỉ Thúy Ngọc Hạng Khuyên"},
}

function xmas2007_sdl_writeLog(sztitle,szevent)	--记录,sztitle=事件名,szevent=事件内容
	WriteLog(format("[%s]\t Date:%s\t Account:%s\t Name:%s\t %s",sztitle,GetLocalDate("%y-%m-%d %H:%M:%S"),GetAccount(),GetName(),szevent));
end

function xmas2007_findgirl_returndate()
	local nmin = tonumber(GetLocalDate("%M"))
	local ntasknim = 0
	if nmin >=0 and nmin < 20 then
		ntasknim = 0
	elseif nmin >=20 and nmin < 40 then
		ntasknim = 20
	elseif nmin >=40 and nmin < 60 then
		ntasknim = 40	
	end	
	local ndate = tonumber(GetLocalDate("%y%m%d%H"))
	local ntaskdate = ndate * 100 + ntasknim
	return ntaskdate
end
