Include("\\script\\global\\login_head.lua")
function main(nItemIdx)
dofile("script/item/goldbag.lua")
local nDate = tonumber(GetLocalDate("%d"))
if ( GetTask(DAY) ~= nDate ) then
		SetTask(DAY, nDate);
		SetTask(352,0);
	if (GetTask(352) <= 10) then
local k = random(1,120)
SetTask(352,GetTask(352) + 1)
		if (k <= 6) then 
	AddStackItem(1,4,417,1,1,0,0,0)
	AddGlobalNews("Đại hiệp <color=green>"..GetName().."<color> mở túi Hoàng Kim , may mắn nhận được <color=gold>Tiền Đồng<color> !")
	Msg2Player("Mở cẩm nang Hoàng Kim, nhận được  Tiền Đồng")
		elseif (k >= 53) and (k <= 54) then
	Earn(1000)
	AddGlobalNews("Đại hiệp <color=green>"..GetName().."<color> mở túi Hoàng Kim , may mắn nhận được <color=gold> 1000 Lượng<color> !")
	Msg2Player("Mở cẩm nang Hoàng Kim, nhận được  1000 Lượng")
		elseif (k >= 113) then
		local x = random(1,12)
			if x == 2 then
 	Earn(10000)
	AddGlobalNews("Đại hiệp <color=green>"..GetName().."<color> mở túi Hoàng Kim , may mắn nhận được <color=green>1 Vạn Lượng<color> !")
	Msg2Player("Mở cẩm nang Hoàng Kim, nhận được  1 Vạn Lượng")
			elseif x == 4 then
	Earn(100000)
	AddGlobalNews("Đại hiệp <color=green>"..GetName().."<color> mở túi Hoàng Kim , may mắn nhận được <color=green>10 Vạn Lượng<color> !")
	Msg2Player("Mở cẩm nang Hoàng Kim, nhận được  10 Vạn Lượng")
			elseif x == 6 then
	Earn(1000000)
	AddGlobalNews("Đại hiệp <color=green>"..GetName().."<color> mở túi Hoàng Kim , may mắn nhận được <color=green>100 Vạn Lượng<color> !")
	Msg2Player("Mở cẩm nang Hoàng Kim, nhận được  100 Vạn Lượng")
			elseif (x == 1) or (x == 7) or (x == 8) then
	AddOwnExp(10000)
	AddGlobalNews("Đại hiệp <color=green>"..GetName().."<color> mở túi Hoàng Kim , may mắn nhận được <color=green>10000 Kinh Nghiệm<color> !")
	Msg2Player("Mở cẩm nang Hoàng Kim, nhận được 10000 Kinh Nghiệm")
			elseif (x == 9) or (x == 10) or (x == 11) then
	AddOwnExp(100000)
	AddGlobalNews("Đại hiệp <color=green>"..GetName().."<color> mở túi Hoàng Kim , may mắn nhận được <color=pink>100.000 Kinh Nghiệm<color> !")
	Msg2Player("Mở cẩm nang Hoàng Kim, nhận được 100.000 Kinh Nghiệm")
			elseif (x == 3) or (x == 12) then
	AddOwnExp(200000)	
	AddGlobalNews("Đại hiệp <color=green>"..GetName().."<color> mở túi Hoàng Kim , may mắn nhận được <color=gold>100.000 Kinh Nghiệm<color> !")
	Msg2Player("Mở cẩm nang Hoàng Kim, nhận được 200.000 Kinh Nghiệm")
			else
	AddOwnExp(1000000)
	AddGlobalNews("Đại hiệp <color=green>"..GetName().."<color> mở túi Hoàng Kim , may mắn nhận được <color=gold>1.000.000 Điểm Kinh Nghiệm<color> !")
	Msg2Player("Mở cẩm nang Hoàng Kim, nhận được 1.000.000 Điểm Kinh Nghiệm")
			end
		elseif (k >=63) and (k <= 112) then
	local m = random (5,45)
	n = GetLevel()
	AddOwnExp(n*m*30)
		else
	local m = random (5,45)
	n = GetLevel()
	Earn(n*m*5)
		end
	else
	Talk(1,"","<color=green>Hôm nay đã mở đủ 10 Cảm nang Hoàng Kim rồi, ngày mai hãy mở tiếp<color>")
	end
end
end 