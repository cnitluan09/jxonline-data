Include([[\script\event\springfestival07\head.lua]]);

GOODSNAME = "Phong pháo đại đặc biệt";
FREECELLCOUNT = 0;
EXPVALUE = 3000;
TAB_GOODS = {
{"Huyền Tinh Khoáng Thạch cấp 5",5,	147	,	0.674	},
{"Huyền Tinh Khoáng Thạch cấp 6",6,	147	,	0.12	},
{"Huyền Tinh Khoáng Thạch cấp 7",7,	147	,	0.005	},
{"Lam Thủy Tinh",1,	238	,	0.06	},
{"Lục Thủy Tinh",1,	240	,	0.06	},
{"Tử Thủy Tinh",1,	239	,	0.06	},
{"Định Quốc Thanh Sa Trường Sam",2,	159	,	0.003	},
{"Định Quốc Ô Sa Phát Quán",2,	160	,	0.003	},
{"Định Quốc Xích Quyên Nhuyễn Ngoa",2,	161	,	0.003	},
{"Định Quốc Tử Đằng Hộ uyển",2,	162	,	0.003	},
{"Định Quốc Ngân Tàm Yêu đái",2,	163	,	0.003	},
{"An Bang Băng Tinh Thạch Hạng Liên",2,	164	,	0.0015	},
{"An Bang Cúc Hoa Thạch Chỉ hoàn",2,	165	,	0.0015	},
{"An Bang Điền Hoàng Thạch Ngọc Bội",2,	166	,	0.0015	},
{"An Bang Kê Huyết Thạch Giới Chỉ ",2,	167	,	0.0015	},
};

function main()
	if (sf07_isgoodsactive() == 0) then
		Say("Vật phẩm này chỉ sử dụng trong dịp Tết.", 0);
		return 1;
	end;
	if (sf07_isrightuser() ~= 1) then
		Say("<color=yellow>Chỉ có người chơi cấp trên 50 đã nạp thẻ<color> mới có thể sử dụng pháo.", 0);
		return 1;
	end;
	if (CalcFreeItemCellCount() < FREECELLCOUNT) then
		Say("Xin hãy sắp xếp lại hành trang trước đã!", 0);
		return 1;
	end;
	
	local nExp = EXPVALUE * UNIT_WAN;
	local nRemained = EXP_MAXIMUM - GetTask(TASKID_TOTALEXP);
	if (nExp > nRemained) then
		nExp = nRemained;
	end;
	local str = "Bạn đã mở một <color=yellow>"..GOODSNAME.."<color>?";
	if (nExp <= 0) then
		Say("Bạn đã nhận được <color=yellow>"..EXP_MAXIMUM.."<color> điểm kinh nghiệm, không thể sử dụng pháo nữa!", 0);
		return 1;
	end;
	AddOwnExp(nExp);
	str = str.."Bạn nhận được<color=yellow>"..nExp.."<color> điểm kinh nghiệm.";
	SetTask(TASKID_TOTALEXP, GetTask(TASKID_TOTALEXP) + nExp);
	
	local nSeed = random(1, 10000);
	local nSum = 0;
	for i = 1, getn(TAB_GOODS) do
		nSum = nSum + TAB_GOODS[i][4] * 10000;
		if (nSum >= nSeed) then
			if (TAB_GOODS[i][2] == 1) then
				AddItem(4, TAB_GOODS[i][3], 1, 1,0,0,0);
			elseif (TAB_GOODS[i][2] == 2) then
				AddGoldItem(0, TAB_GOODS[i][3]);
			else
				AddItem(6, 1, TAB_GOODS[i][3], TAB_GOODS[i][2],0,0,0);
			end;
			str = str.."Nhận được 1 <color=yellow>"..TAB_GOODS[i][1].."<color>.";
			break;
		end;
	end;
	CastSkill(764, 3);
	Msg2Player(str);
end;