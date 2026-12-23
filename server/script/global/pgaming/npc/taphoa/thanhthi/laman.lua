Include("\\script\\lib\\alonelib.lua");
Include "/script/event/chinesenewyear/eventhead.lua"
Include("\\script\\global\\global_zahuodian.lua");
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\taphoa\\alltaphoa.lua")

function main()
if TatNPCTapHoaAllThanh == 1 and ScriptMuaTBTapHoa ~= 1 then
	Talk(1,"","Tính năng này hiện tại đang tạm đóng!")
	return 1
elseif TatNPCTapHoaAllThanh == 1 and ScriptMuaTBTapHoa == 1 then
	local tbOpt = {
		{"Giao Dịch",scripttaphoaall},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua gì?<color>", tbOpt)
else
local Buttons = store_sel_extend();
	local nDate = tonumber(GetLocalDate("%Y%m%d%H"));
	if (nDate >= 2006122200 and nDate <= 2007011424) then
		tinsert(Buttons,1,"Mua Thiệp/BuyVnXasCard")
	end;
	Say("<color=green>Tạp hóa<color>: Bổn tiệm xưng danh là “tạp hóa nam bắc”. Hàng hóa đông tây nam bắc đều có đủ cả. Sơn Hồ ở Đông Hải, mũ lạc đà ở Gobi, Khổng tước Linh ở Lĩnh Nam, da chồn tím ở núi Trường Bạch, bất kể là thứ ngươi đã nhìn thấy hay chưa từng thấy qua, ở đây ta đều có cả."..Note("taphoa_laman"),
			getn(Buttons),
			Buttons)
end
end;

function yes()
	Sale(2);  				
end;

function no()
end;

function BuyNewyearItem() --Mua đạo cụ ngày lễ
	Sale(101)
	return
end

function BuyChristmasCard()
	Sale(97);
end

function BuyVnXasCard()
	Sale(147)
end;