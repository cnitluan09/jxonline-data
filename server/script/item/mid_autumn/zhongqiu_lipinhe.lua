-- 中秋礼品盒脚本
-- lixin 2005-8-31

zq_tab_award = {	--中秋礼品盒可以获得的物品，概率，
	{	"Bột mì cấp 1",	0.43145	,	 528 ,	},
	{	"Bột mì cấp 2 ",	0.05	,	 529 ,	},
	{	"Bột mì cấp 3",	0.015	,	 530 ,	},
	{	"Bột mì cấp 4 ",	0.003	,	 531 ,	},
	{	"Bột mì cấp 5",	0.0005	,	 532 ,	},
	{	"Bột mì cấp 6",	0.00005	,	 533 ,	},
	{	"Bột sen cấp 1",	0.43145	,	 534 ,	},
	{	"Bột sen cấp 2 ",	0.05	,	 535 ,	},
	{	"Bột sen cấp 3 ",	0.015	,	 536 ,	},
	{	"Bột sen cấp 4 ",	0.003	,	 537 ,	},
	{	"Bột sen cấp 5 ",	0.0005	,	 538 ,	},
	{	"Bột sen cấp 6 ",	0.00005	,	 539 ,	},
}

function main()
	local base = 100000
	local sum = 0
	local num = random(1, base)

	for i = 1, getn( zq_tab_award ) do
		sum = sum + zq_tab_award[i][2] * 100000
		if( sum >= num ) then
			zq_award( zq_tab_award[i] )
			break
		end
	end
end

function zq_award( item )
	local name = item[1]
	AddEventItem( item[ 3 ] )
	Msg2Player("Chúc mừng, bạn nhận được 1 "..name)
	Talk(1,"","Lễ Quan: Chúc mừng ngươi nhận được <color=yellow>"..name.."<color>!")
	WriteLog(date("%y-%m-%d,%H:%M").."Account==["..GetAccount().."] RoleName=="..GetName()..", mở hộp quà Trung Thu nhận được "..name)
end