--圣诞精灵对话脚本；
Include([[\script\missions\tong\tong_disciple\head.lua]]);
ITEM_DROPRATE_TABLE = {
						{	{6,1,978,1,1,1,1},0.025, "Gia Tốc hoàn"	},
						{	{6,1,981,1,1,1,1},0.025, "Huyễn Huân Hãm Tĩnh"	},
						{	{6,1,983,1,1,1,1},0.025, "Sương Giáng Hãm Tĩnh"	},
						{	{6,1,991,1,1,1,1},0.025, "Thiên Lôi Ngọc"	},
						{	{6,1,994,1,1,1,1},0.025, "Hàn Phong Ngọc"	},
						{	{6,1,987,1,1,1,1},0.025, "Độn Địa phù "	},
						{	{6,1,989,1,1,1,1},0.018, "Kinh nghiệm phù "	},
						{	{6,1,990,1,1,1,1},0.005, "Lôi Tốc hoàn"	},
						{	{6,1,982,1,1,1,1},0.005, "Huyền Thiên Hãm Tĩnh"	},
						{	{6,1,984,1,1,1,1},0.005, "Băng Phong Hãm Tĩnh"	},
						{	{6,1,993,1,1,1,1},0.005, "Lôi Thần Ngọc"	},
						{	{6,1,992,1,1,1,1},0.005, "Huyền Băng Ngọc"	},
						{	{6,1,980,1,1,1,1},0.002, "Bạo Lôi Hiệu giác"	},
						{	{6,1,979,1,1,1,1},0.002, "Băng Sương Hiệu giác "	},
						{	{6,1,985,1,1,1,1},0.005, "Càn Khôn Na Di phù "	},
						{	{6,1,986,1,1,1,1},0.003, "Di Hình Hoán ảnh phù "	},
						{	{6,1,988,1,1,1,1},0.005, "Kinh nghiệm phù (cao cấp) "	},
						{	500,0.08},
						{	1000,0.1},
						{	3000,0.12},
						{	5000,0.18},
						{	10000,0.12},
						{	30000,0.1},
						{	50000,0.05},
						{	100000,0.024},
						{	150000,0.01},
						{	300000,0.005},
						{	{6,1,402,1,1,1,1},0.001, "Thần bí Đại Hồng Bao"},
					}
					
					
function main()
	local nNpcIdx = GetLastDiagNpc();
	if (GetNpcParam(nNpcIdx, 4) == 0 ) then
		return
	end
	SetNpcParam(nNpcIdx,4,0)
	
	local nCount = GetTask(DIS_COUNT_ONETIME) + 1;
	SetTask(DIS_COUNT_ONETIME, nCount);
	DelNpc(nNpcIdx);
	
	add_dropitem()
	
	CastSkill(358, 1); --放一个技能；
	
	Msg2Player("Bạn chiêu mộ được "..nCount.."cái"..DIS_MOUSENAME);
end;

function add_dropitem()
	local sum = 0
	for i = 1, getn(ITEM_DROPRATE_TABLE) do
		sum = sum + ITEM_DROPRATE_TABLE[i][2] * 1000
	end
	
	local nRandNum = random(sum)
	local nSum = 0
	for i =1, getn(ITEM_DROPRATE_TABLE) do
		nSum = nSum + ITEM_DROPRATE_TABLE[i][2] * 1000
		if (nSum >= nRandNum) then
			if (type( ITEM_DROPRATE_TABLE[i][1] ) == "table") then
				AddItem(ITEM_DROPRATE_TABLE[i][1][1], ITEM_DROPRATE_TABLE[i][1][2], ITEM_DROPRATE_TABLE[i][1][3], ITEM_DROPRATE_TABLE[i][1][4], ITEM_DROPRATE_TABLE[i][1][5], ITEM_DROPRATE_TABLE[i][1][6], ITEM_DROPRATE_TABLE[i][1][7])
				Msg2Player("Bạn được 1 cái<color=0xB5FDD7>"..ITEM_DROPRATE_TABLE[i][3])
			elseif (type( ITEM_DROPRATE_TABLE[i][1] ) == "number") then
			    local nExp = ITEM_DROPRATE_TABLE[i][1] * get_exptimes();
				AddOwnExp(nExp);
				Msg2Player("Bạn nhận được <color=0xB5FDD7>"..nExp.."điểm kinh nghiệm.")
			end
			break
		end
	end
	
	
end