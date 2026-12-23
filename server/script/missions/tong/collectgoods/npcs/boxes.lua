Include([[\script\missions\tong\collectgoods\head.lua]]);

ITEM_DROPRATE_TABLE828 = {
--						{	{4,970,1,1,1,1,1},0, "红枣"	},
--						{	{4,971,1,1,1,1,1},0, "板栗"	},
--						{	{4,974,1,1,1,1,1},0, "普通的肉"	},
--						{	{4,972,1,1,1,1,1},0, "粽叶"	},
--						{	{4,973,1,1,1,1,1},0, "稻米"	},
						{	{6,1,978,1,1,1,1},0.025, "Gia Tốc hoàn"	},
						{	{6,1,981,1,1,1,1},0.025, "Huyễn Huân Hãm Tĩnh"	},
						{	{6,1,983,1,1,1,1},0.025, "Sương Giáng Hãm Tĩnh"	},
						{	{6,1,991,1,1,1,1},0.025, "Thiên Lôi Ngọc"	},
						{	{6,1,994,1,1,1,1},0.025, "Hàn Phong Ngọc"	},
						{	{6,1,987,1,1,1,1},0.025, "Độn Địa phù "	},
						{	{6,1,1009,1,1,1,1},0.018, "Ma Túy Hiệu giác"	},
						{	{6,1,990,1,1,1,1},0.005, "Lôi Tốc hoàn"	},
						{	{6,1,982,1,1,1,1},0.005, "Huyền Thiên Hãm Tĩnh"	},
						{	{6,1,984,1,1,1,1},0.005, "Băng Phong Hãm Tĩnh"	},
						{	{6,1,993,1,1,1,1},0.005, "Lôi Thần Ngọc"	},
						{	{6,1,992,1,1,1,1},0.005, "Huyền Băng Ngọc"	},
						{	{6,1,1010,1,1,1,1},0.005, "Cấp Đông Hiệu giác"	},
						{	{6,1,980,1,1,1,1},0.002, "Bạo Lôi Hiệu giác"	},
						{	{6,1,979,1,1,1,1},0.002, "Băng Sương Hiệu giác "	},
						{	{6,1,986,1,1,1,1},0.003, "Di Hình Hoán ảnh phù "	},
						{	{6,1,985,1,1,1,1},0.002, "Càn Khôn Na Di phù "	},
						{	1000,0.08},
						{	2000,0.10},
						{	5000,0.10},
						{	10000,0.20},
						{	20000,0.138},
						{	50000,0.11},
						{	100000,0.06},
						{	{6,1,402,1,1,1,1},0.005, "Thần bí Đại Hồng Bao"},
					}


function gift_true828()
	SetTask(COLLG_COUNT_ONETIME, GetTask(COLLG_COUNT_ONETIME) + 1);
	Msg2Player("Bạn tìm được <color=red>1<color> túi hàng hóa.");
	add_dropitem828()
	
	CastSkill(358, 1); --放一个技能；
	Msg2Player("Bạn tìm được tất cả <color=yellow>"..GetTask(COLLG_COUNT_ONETIME).."<color> túi hàng hóa.");
end;

function add_dropitem828()
	local sum = 0
	for i = 1, getn(ITEM_DROPRATE_TABLE828) do
		sum = sum + ITEM_DROPRATE_TABLE828[i][2] * 1000
	end
	
	local nRandNum = random(sum)
	local nSum = 0
	for i =1, getn(ITEM_DROPRATE_TABLE828) do
		nSum = nSum + ITEM_DROPRATE_TABLE828[i][2] * 1000
		if (nSum >= nRandNum) then
			if (type( ITEM_DROPRATE_TABLE828[i][1] ) == "table") then
				AddItem(ITEM_DROPRATE_TABLE828[i][1][1], ITEM_DROPRATE_TABLE828[i][1][2], ITEM_DROPRATE_TABLE828[i][1][3], ITEM_DROPRATE_TABLE828[i][1][4], ITEM_DROPRATE_TABLE828[i][1][5], ITEM_DROPRATE_TABLE828[i][1][6], ITEM_DROPRATE_TABLE828[i][1][7])
				Msg2Player("Bạn được 1 cái<color=0xB5FDD7>"..ITEM_DROPRATE_TABLE828[i][3]);
			elseif (type( ITEM_DROPRATE_TABLE828[i][1] ) == "number") then
			    local nExp = ITEM_DROPRATE_TABLE828[i][1];
				AddOwnExp(nExp);
				Msg2Player("Bạn nhận được <color=0xB5FDD7>"..nExp.."điểm kinh nghiệm.");
			end
			break
		end
	end
	
	
end

function IsPickable828( nItemIndex, nPlayerIndex )
    if (0 == GetItemParam(nItemIndex, 2)) then
       return 1;
    end
    
	if (GetTask(TK_GROUPID) > COLLG_SMALLMAPCOUNT) then
        return 0;
    else
        return 1;
    end;
end

function PickUp828( nItemIndex, nPlayerIndex )
    SetSpecItemParam(nItemIndex, 2, 0);
    gift_true828(nPlayerIndex);
    return 0;
end
