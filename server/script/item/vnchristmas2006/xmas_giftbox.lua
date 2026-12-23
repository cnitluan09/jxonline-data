-- Created by Danielsun 2006-12-07
-- 圣诞礼盒
-- 按几率获得圣诞礼物材料

TB_Giftbox = {
 --1.物品名	    2.物品ID	3.掉落几率
	{"Hoa tuyết", 			1312,		20	},
	{"Cà rốt",		1313,		15	},
	{"Cành thông",	1314,		15	},
	{"Nón giáng sinh",		1315,		15	},
	{"Khăn choàng (xanh)",	1316,		15	},
	{"Khăn choàng (đỏ)",	1317,		15		},
--	{"Cây thông ",		1318,		25		},
}

function main()
	
	local PItem = 0;
	local PGetItem = random();
	local PGetItem = PGetItem * 100;
	for ngift,mgift in TB_Giftbox do
		PItem = PItem + TB_Giftbox[ngift][3];
		if(PGetItem < PItem) then
			AddItem(6,1,TB_Giftbox[ngift][2],1,0,0,0);
			Msg2Player("Bạn nhặt được nguyên liệu giáng sinh:"..TB_Giftbox[ngift][1]);
			return
		end
	end
	return 1;
end
