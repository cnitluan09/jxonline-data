--by 廖志山 [2006-09-12]
--2006中秋活动：材料函数
--Illustration: 灯笼 -- lightcage au06- -- midautumn2006

tab_material = {
{	"Giấy kiếng vàng (Vật liệu làm lồng đèn)"	,	1221	,	2635	}	,
{	"Giấy kiếng đỏ (Vật liệu làm lồng đèn)"	,	1224	,	50	}	,
{	"Giấy kiếng lục (Vật liệu làm lồng đèn)"	,	1223	,	300	}	,
{	"Giấy kiếng cam (Vật liệu làm lồng đèn)"	,	1225	,	15	}	,
{	"Giấy kiếng lam (Vật liệu làm lồng đèn)"	,	1222	,	1000	}	,
{	"Thanh tre (Vật liệu làm lồng đèn)"	,	1226	,	2000	}	,
{	"Dây cói (Vật liệu làm lồng đèn)"	,	1227	,	2000	}	,
{	"Nến"	,	1228	,	2000	}	,
}

function IsPickable( nItemIndex, nPlayerIndex )
	return 1;
end

function PickUp( nItemIndex, nPlayerIndex )
	local nSeed = random(1, 10000);
	local nSum = 0;
	for i = 1, getn(tab_material) do
		nSum = nSum + tab_material[i][3];
		if (nSeed < nSum) then
			AddItem(6, 1, tab_material[i][2], 1, 0, 0, 0);
			Msg2Player("Bạn nhận được <color=yellow>"..tab_material[i][1]..". <color>");
			return 0;
		end;
	end;
	AddItem(6, 1, tab_material[1][2], 1, 0, 0, 0);
	Msg2Player("Bạn nhận được <color=yellow>"..tab_material[1][1]..". <color>");
    return 0;
end
