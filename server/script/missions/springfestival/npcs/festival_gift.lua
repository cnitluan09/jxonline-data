Include([[\script\missions\springfestival\head.lua]]);

ITEM_DROPRATE_TABLE = {
						{	{6,1,978,1,1,1,1},0.020, "Gia Tốc hoàn"	},
						{	{6,1,981,1,1,1,1},0.010, "Huyễn Huân Hãm Tĩnh"	},
						{	{6,1,982,1,1,1,1},0.005, "Huyền Thiên Hãm Tĩnh"	},
						{	{6,1,983,1,1,1,1},0.020, "Sương Giáng Hãm Tĩnh"	},
						{	{6,1,984,1,1,1,1},0.010, "Băng Phong Hãm Tĩnh"	},
						{	{6,1,994,1,1,1,1},0.016, "Hàn Phong Ngọc"	},
						{	{6,1,989,1,1,1,1},0.010, "Kinh nghiệm phù "	},
						{	{6,1,988,1,1,1,1},0.005, "Kinh nghiệm phù (cao cấp) "	},
						{	{6,1,985,1,1,1,1},0.005, "Càn Khôn Na Di phù "	},
						{	{6,1,986,1,1,1,1},0.005, "Di Hình Hoán ảnh phù "	},
						{	{6,1,979,1,1,1,1},0.010, "Băng Sương Hiệu giác "	},
						{	1000,0.15},
						{	2000,0.15},
						{	5000,0.15},
						{	10000,0.15},
						{	20000,0.1189},
						{	50000,0.015},
						{	100000,0.0001},
						{	{6,1,71,1,1,1,1},0.030, "Tiên Thảo Lộ "},
					}


function gift_true()
	
	add_dropitem()
	
	CastSkill(358, 1); --放一个技能；
	
	Msg2Player("Bạn nhận được 1 "..CO_GIFTNAME);
end;

function add_dropitem()
	local nSum = 0
	local nRandNum = random(1, 10000)
	
	for i =1, getn(ITEM_DROPRATE_TABLE) do
		nSum = nSum + ITEM_DROPRATE_TABLE[i][2] * 10000
		if (nSum >= nRandNum) then
			if (type( ITEM_DROPRATE_TABLE[i][1] ) == "table") then
				AddItem(ITEM_DROPRATE_TABLE[i][1][1], ITEM_DROPRATE_TABLE[i][1][2], ITEM_DROPRATE_TABLE[i][1][3], ITEM_DROPRATE_TABLE[i][1][4], ITEM_DROPRATE_TABLE[i][1][5], ITEM_DROPRATE_TABLE[i][1][6], ITEM_DROPRATE_TABLE[i][1][7])
				Msg2Player("Bạn được 1 cái<color=0xB5FDD7>"..ITEM_DROPRATE_TABLE[i][3]);
			elseif (type( ITEM_DROPRATE_TABLE[i][1] ) == "number") then
			    local nExp = ITEM_DROPRATE_TABLE[i][1] * festival_get_exptimes();
				AddOwnExp(nExp);
				Msg2Player("Bạn nhận được <color=0xB5FDD7>"..nExp.."điểm kinh nghiệm.");
			end
			break
		end
	end
	
	
end

function IsPickable( nItemIndex, nPlayerIndex )
    if (0 == GetItemParam(nItemIndex, 2)) then
       return 1;
    end
	if (GetTask(TK_CO_GROUPID) > CO_SMALLMAPCOUNT) then
        return 0;
    else
        return 1;
    end;
end

function PickUp( nItemIndex, nPlayerIndex )
    SetSpecItemParam(nItemIndex, 2, 0);
    local bFaked = GetItemParam(nItemIndex, 1);
    if (1 == bFaked) then
        gift_true(nPlayerIndex);
    elseif(2 == bFaked) then
        gift_fake(nPlayerIndex);
    end;
    return 0;
end

function gift_fake(nPlayerIndex)    --假的礼盒
    if (GetTask(TK_CO_GROUPID) > CO_SMALLMAPCOUNT) then
        return
    end;
    AddSkillState(673, 20, 0, 15 * 18)
	Msg2Player("Ngươi nhặt được 'Hộp lễ vật giả' của Ông ba mươi, bị <color=yellow> choáng trong 15 giây<color>!");
end;
