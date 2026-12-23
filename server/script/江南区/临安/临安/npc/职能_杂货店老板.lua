-- 临安　职能　杂货店老板
-- byÊºDan_Deng(2003-09-16)

--========脚本修改==================================--
--修改者：yfeng
--修改日期：2005-1-28
--修改原因：春节市场活动
--
--
--==================================================--
Include "/script/event/chinesenewyear/eventhead.lua"
Include("\\script\\global\\global_zahuodian.lua");


--if CHINESENEWYEAR then
--	tinsert(Buttons,1,"购买节日道具/BuyNewyearItem")
--end 
	
function main()
local Buttons = store_sel_extend();
	local nDate = tonumber(GetLocalDate("%Y%m%d%H"));
	if (nDate >= 2006122200 and nDate <= 2007011424) then
		tinsert(Buttons,1,"Mua Thiệp/BuyVnXasCard")
	end;
	Say("Bổn tiệm xưng danh là 'tạp hóa nam bắc'. Hàng hóa đông tây nam bắc đều có đủ cả. Sơn Hồ ở Đông Hải, mũ lạc đà ở Gobi, Khổng tước Linh ở Lĩnh Nam, da chồn tím ở núi Trường Bạch, bất kể là thứ ngươi đã nhìn thấy hay chưa từng thấy qua, ở đây ta đều có cả ",
			getn(Buttons),
			Buttons)
end;

function yes()
	Sale(2);  				--弹出交易框
end;

function no()
end;

function BuyNewyearItem()
	Sale(101)
	return
end

function BuyChristmasCard()
	Sale(97);
end

function BuyVnXasCard()
	Sale(147)
end;