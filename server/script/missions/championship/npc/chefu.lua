-- 武林大会车夫
-- 2005-4-11 lixin 

CurStation = 7
Include("\\script\\global\\station.lua")

function main(sel)
	DisabledUseTownP(0)	--恢复其使用回城符
	CityStationCommon("<#> Chào mừng các vị tham gia liên đấu Võ lâm kiệt xuất, ta là xa phu độc quyền của cuộc thi này - Xa phu Lâm An. Muốn ngồi xe xin nói!");
end;
