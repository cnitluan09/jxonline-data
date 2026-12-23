--2007中秋节活动
--by 小浪多多
--2007-09-06

DA_ZHONGQIU2007_START = 0709220000	--开始时间
DA_ZHONGQIU2007_END 	= 0710142400	--结束时间
NZHONGQIU2007_LIHE_MAX = 400000000	--礼盒经验上限
NZHONGQIU2007_MAX = 400000000				--月饼经验上限
TSK_ZHONGQIU2007_LIHE = 1844				--礼盒经验上限变量
TSK_ZHONGQIU2007 = 1843							--月饼经验上限变量
ZHONGQIU_LEVEL = 50		--等级限制
SZYUEBING = ""				--存取类别名
TSK_TEMP = 51					--类别临时变量

tb_content =
{
	sztalk1 = "Thợ làm bánh: Thật thoải mái, ta đang nghỉ ngơi vài ngày.",
	sztalk2 = "Thợ làm bánh: Lại đến Trung Thu nữa rồi, tay nghề làm bánh của ta ai cũng biết đến, mỗi năm có không ít nhân sỹ đến tìm ta giúp làm bánh, khách quan cần gì ạ?",
	szgetlvdou = "Ta muốn làm 1 cái bánh đậu xanh/#makeyuebing(1)",
	szgetlianzi = "Ta muốn làm 1 cái bánh hạt sen/#makeyuebing(2)",
	szgetkaoji = "Ta muốn làm 1 cái bánh Trung Thu gà nướng/#makeyuebing(3)",
	szkaozhu = "Ta muốn làm 1 cái bánh Trung Thu heo quay/#makeyuebing(4)",
	szlihe = "Ta muốn làm 1 hộp bánh Trung Thu/#makeyuebing(5)",
	szno = "Nhân tiện ghé qua thôi/NoChoice",
	szmakeItemUI = "Đúng vậy, ta muốn làm bánh Trung Thu/makeItemUI",
	szlevel = "Thật đáng tiếc, đẳng cấp không đủ 50, không thể tham gia hoạt động này.",
	szmoney = "Thật đáng tiếc, ngân lượng mang theo không đủ.",
	szpay = "Thật đáng tiếc, người chơi chưa nạp thẻ, không thể dùng bánh Trung Thu.",
	szremake = "Trở lại/main",
	
}

--礼盒获得材料和几率
tb_Mareial_LIHE = 	
{
	100000,
	{
		{G=6,D=1,P=1207,nrate=0.0125	,szname="Mảnh tranh Vân Du"},
		{G=6,D=1,P=1208,nrate=0.0125	,szname="Mảnh tranh Vân Du"},
		{G=6,D=1,P=1209,nrate=0.0125	,szname="Mảnh tranh Vân Du"},
		{G=6,D=1,P=1210,nrate=0.0125	,szname="Mảnh tranh Vân Du"},
		{G=6,D=1,P=1211,nrate=0.0125	,szname="Mảnh tranh Vân Du"},
		{G=6,D=1,P=1212,nrate=0.0125	,szname="Mảnh tranh Vân Du"},
		{G=6,D=1,P=1213,nrate=0.0125	,szname="Mảnh tranh Tiên Vũ"},
		{G=6,D=1,P=1214,nrate=0.0125	,szname="Mảnh tranh Tiên Vũ"},
		{G=6,D=1,P=1215,nrate=0.0125	,szname="Mảnh tranh Tiên Vũ"},
		{G=6,D=1,P=1216,nrate=0.0125	,szname="Mảnh tranh Tiên Vũ"},
		{G=6,D=1,P=1217,nrate=0.0125	,szname="Mảnh tranh Tiên Vũ"},
		{G=6,D=1,P=1218,nrate=0.0125	,szname="Mảnh tranh Tiên Vũ"}
	}
}

--月饼制作需要材料
tb_Mareial =
{
	szlvdou = {
		{G=6,D=1,P=1510,szname="Bánh đậu xanh",num=1,nMoney=50000},
		{G=6,D=1,P=1503,szname="Túi bột",num=2},
		{G=6,D=1,P=1504,szname="Túi đường",num=2},
		{G=6,D=1,P=1505,szname="Túi trứng",num=2},
		{G=6,D=1,P=1506,szname="Túi đậu xanh",num=1},
		},
	szlianzi = {
		{G=6,D=1,P=1511,szname="Bánh hạt sen",num=1,nMoney=100000},
		{G=6,D=1,P=1503,szname="Túi bột",num=2},
		{G=6,D=1,P=1504,szname="Túi đường",num=2},
		{G=6,D=1,P=1505,szname="Túi trứng",num=2},
		{G=6,D=1,P=1507,szname="Túi hạt sen",num=1},
		},
	szkaoji = {
		{G=6,D=1,P=1512,szname="Bánh Trung Thu gà nướng",num=1,nMoney=150000},
		{G=6,D=1,P=1503,szname="Túi bột",num=3},
		{G=6,D=1,P=1504,szname="Túi đường",num=3},
		{G=6,D=1,P=1505,szname="Túi trứng",num=3},
		{G=6,D=1,P=1508,szname="Túi thịt gà",num=1},
		},
	szkaozhu = {
		{G=6,D=1,P=1513,szname="Bánh Trung Thu heo quay",num=1,nMoney=200000},
		{G=6,D=1,P=1503,szname="Túi bột",num=4},
		{G=6,D=1,P=1504,szname="Túi đường",num=4},
		{G=6,D=1,P=1505,szname="Túi trứng",num=4},
		{G=6,D=1,P=1509,szname="Túi thịt heo",num=1},
		},
	szlihe = {
		{G=6,D=1,P=1514,szname="Hộp bánh Trung Thu",num=1,nMoney=300000},
		{G=6,D=1,P=1510,szname="Bánh đậu xanh",num=1},
		{G=6,D=1,P=1511,szname="Bánh hạt sen",num=1},
		{G=6,D=1,P=1512,szname="Bánh Trung Thu gà nướng",num=1},
		{G=6,D=1,P=1513,szname="Bánh Trung Thu heo quay",num=1},
		},		
}

function funmsg()
		SZYUEBING = getTaskItemName()
		szmsg = format("Chúc mừng bạn đã nhận được %d <color=yellow>%s<color>.",
							 tb_Mareial[SZYUEBING][1]["num"],
							 tb_Mareial[SZYUEBING][1]["szname"])
		return szmsg
end

function funtalkmake()
		SZYUEBING = getTaskItemName()
		sztalkmake = format("Thợ làm bánh: Muốn làm %d cái <color=red>%s<color> cần %d <color=red>%s<color>, %d <color=red>%s<color>, %d <color=red>%s<color>, %d <color=red>%s<color> và %d lượng, ngươi đồng ý không?",
							 tb_Mareial[SZYUEBING][1]["num"],
							 tb_Mareial[SZYUEBING][1]["szname"],
							 tb_Mareial[SZYUEBING][2]["num"],
							 tb_Mareial[SZYUEBING][2]["szname"],
							 tb_Mareial[SZYUEBING][3]["num"],
							 tb_Mareial[SZYUEBING][3]["szname"],
							 tb_Mareial[SZYUEBING][4]["num"],
							 tb_Mareial[SZYUEBING][4]["szname"],
							 tb_Mareial[SZYUEBING][5]["num"],
							 tb_Mareial[SZYUEBING][5]["szname"],
							 tb_Mareial[SZYUEBING][1]["nMoney"])
		return sztalkmake
end

function funtalkmlimit()
		SZYUEBING = getTaskItemName()
		sztalkmlimit= format("Thợ làm bánh: Nguyên liệu mang theo không đủ, làm %d <color=red>%s<color> cần %d <color=red>%s<color>, %d <color=red>%s<color>, %d <color=red>%s<color>, %d <color=red>%s<color> và %d lượng.",
							 tb_Mareial[SZYUEBING][1]["num"],
							 tb_Mareial[SZYUEBING][1]["szname"],
							 tb_Mareial[SZYUEBING][2]["num"],
							 tb_Mareial[SZYUEBING][2]["szname"],
							 tb_Mareial[SZYUEBING][3]["num"],
							 tb_Mareial[SZYUEBING][3]["szname"],
							 tb_Mareial[SZYUEBING][4]["num"],
							 tb_Mareial[SZYUEBING][4]["szname"],
							 tb_Mareial[SZYUEBING][5]["num"],
							 tb_Mareial[SZYUEBING][5]["szname"],
							 tb_Mareial[SZYUEBING][1]["nMoney"])
		return sztalkmlimit
end

function fungiveitemui()
		SZYUEBING = getTaskItemName()
		szgiveitemui= format("Thợ làm bánh: Muốn làm %d %s cần %d %s, %d %s, %d %s, %d %s và %d lượng.",
							 tb_Mareial[SZYUEBING][1]["num"],
							 tb_Mareial[SZYUEBING][1]["szname"],
							 tb_Mareial[SZYUEBING][2]["num"],
							 tb_Mareial[SZYUEBING][2]["szname"],
							 tb_Mareial[SZYUEBING][3]["num"],
							 tb_Mareial[SZYUEBING][3]["szname"],
							 tb_Mareial[SZYUEBING][4]["num"],
							 tb_Mareial[SZYUEBING][4]["szname"],
							 tb_Mareial[SZYUEBING][5]["num"],
							 tb_Mareial[SZYUEBING][5]["szname"],
							 tb_Mareial[SZYUEBING][1]["nMoney"])
		return szgiveitemui
end

function check_zhongqiu2007_date()
	local ndate = tonumber(GetLocalDate("%y%m%d%H%M"))
	if ( ( ndate > DA_ZHONGQIU2007_START ) and ( ndate < DA_ZHONGQIU2007_END ) ) then
		return 1
	end
	return 0
end

function check_item(szItemKey)	--判断物品是否存在
	SZYUEBING = getTaskItemName()
	for nkey, tb_item in tb_Mareial[SZYUEBING] do
			local szkey = tb_item["G"]..","..tb_item["D"]..","..tb_item["P"]
			if nkey ~= 1 then
					if szkey == szItemKey then
						return 1
					end
			end
	end
	return 0
end
function check_level()		--判断等级
	if GetLevel() < ZHONGQIU_LEVEL then
		return 0
	end 
	return 1
end

function check_money()		--判断钱
	SZYUEBING = getTaskItemName()
	if GetCash() < tb_Mareial[SZYUEBING][1]["nMoney"]then
		return 0
	end
	return 1
end

function check_pay()		--判断充值用户
	if GetExtPoint(0) <= 0 then
		return 0
	end 
	return 1
end

function pack(...)
	return arg
end

function getTaskItemName()		--获得tb类别名
	if GetTaskTemp(TSK_TEMP) == 1 then
		return "szlvdou"
	end
	if GetTaskTemp(TSK_TEMP) == 2 then
		return "szlianzi"
	end
	if GetTaskTemp(TSK_TEMP) == 3 then
		return "szkaoji"
	end
	if GetTaskTemp(TSK_TEMP) == 4 then
		return "szkaozhu"
	end
	if GetTaskTemp(TSK_TEMP) == 5 then
		return "szlihe"
	end
	return "szlvdou"
end

