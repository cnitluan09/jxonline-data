-- 神秘商人 对话脚本
-- Li_Xin(2004-07-20)

--Include("\\script\\global\\systemconfig.lua") -- 系统配置
IncludeLib("ITEM")
IncludeLib("SETTING")

function writeChapManLog(str)
	WriteLog(date("%H%M%S")..": Tài khoản:"..GetAccount()..", nhân vật:"..GetName()..","..str);
end;

function writeChapManGoldLog( str, nPaidGold, nPaidSilver, nPaidCoin, nPaidTicket )
	WriteGoldLog( GetAccount().."("..GetName()..") "..str, -nPaidGold, -nPaidSilver, -nPaidCoin, -nPaidTicket );
end;

function get1()
	str=
	{
		"<#> Đây chính là đồ phổ vũ khí quý báu trong võ lâm. Đồ phổ vũ khí dùng để đúc luyện binh khí, có công dụng tăng đẳng cấp. ngươi có thể dùng Thủy Tinh để trao đổi, có nhu cầu không?",
		"<#> Chỉ xem thôi/no",
		"<#> Lăng Vương Thượng Đoạn Tạo Tàn biên (Thương) /yes1",
		"<#> Huyền Vũ Chùy Chi Đúc Tạo thuật (Chùy) /yes2",
		"<#> Long Ngâm Kiếm Đoạn Tạo đồ (Kiếm) /yes3",
		"<#> Gia Cát Cơ Quát Mật yếu (Cung) /yes4",
		"<#> Liễu Diệp Toái Phong Đao. Tụy Thú biên (Phi đao) /yes5",
		"<#> Huyền Nguyệt đao Tử Kinh bảo lục (Đao) /yes6",
		"<#> Thiên Cơ Côn đồ phổ (Côn) /yes7",
		"<#> ám Khí Tổng phổ. Quyển 1 (Phí tiêu) /yes8",
		"<#> Uyên Ương đao. Khai Quang  biên (Song đao) /yes9"
	};
	Say(str[1],10,str[2],str[3],str[4],str[5],str[6],str[7],str[8],str[9],str[10],str[11])
end;

function get2()
	str=
	{
		"<#> Kỳ trân Bảo vật của ta có thể dùng để chế tạo, khảm nạm, tăng và giảm đẳng cấp trang bị. Khách quan có muốn xem qua không?",
		"<#> Băng tàm Vô Cực tơ (Tăng đẳng cấp) /buy_silk",
		"<#> Nam Minh Chi Tinh (Giảm đẳng cấp) /buy_stone",
		"<#> Chỉ xem thôi/no",
	};
	Say(str[1],3,str[2],str[3],str[4])
end;

function yes1()
	-- 越南版本价格改动：
	--Say("神秘商人：你确定要换<color=red>陵王枪锻造残篇<color>吗？陵王枪锻造残篇需要3颗<color=red>紫水晶<color>、<color=red>2颗绿水晶<color>和<color=red>1颗兰水晶<color>交换。",2,"确定/sure1","取消/no")
	Say("Đại hiệp xác định muốn đổi <color=red>Lăng Vương Thương Đoạn Tạo Tàn Biên<color> chứ? Cần có 1 <color=red>Tử Thủy Tinh<color>, <color=red>1 Lục Thủy Tinh<color> và <color=red>1 Lam Thủy Tinh<color> để đổi!",2,"Xác nhận/sure1","Hủy bỏ /no")
end;

function sure1()
	if ((GetItemCountEx(238)>=1) and (GetItemCountEx(239)>=1) and (GetItemCountEx(240)>=1)) then 
		Talk(1,"","Ha!Ha! Thủy Tinh đẹp quá! Đây là Đồ phổ, bảo đảm có thể giúp Đại hiệp thăng cấp vũ khí.")
	  	DelItemEx(238)
	  	DelItemEx(239)
	  	--DelItemEx(239)
	  	--DelItemEx(239)
	  	DelItemEx(240)
	  	--DelItemEx(240)
	  	AddEventItem(406)
	  	writeChapManLog("Bạn nhận được Lăng Vương Thượng Đoạn Tạo Tàn biên.")
	  	Msg2Player("Bạn nhận được Lăng Vương Thượng Đoạn Tạo Tàn biên.")
	else
	  	Talk(1,"","Lăng Vương Thương Đoạn Tạo Tàn Biên cần phải 1 Tử Thủy Tinh, 1 Lục Thủy Tinh và 1 Lam Thủy Tinh  để đổi. Đại hiệp hình như chưa đủ Thủy Tinh!")
	end
end;

function yes2()
	Say("Đại hiệp xác định muốn đổi <color=red>Huyền Vũ Chùy Đúc Tạo Thuật<color> chứ? Cần có 1 <color=red>Tử Thủy Tinh<color>, 1 <color=red>Lục Thủy Tinh<color> và 1 <color=red>Lam Thủy Tinh<color> để đổi!",2,"Xác nhận/sure2","Hủy bỏ /no")
end;

function sure2()
	if ((GetItemCountEx(238)>=1) and (GetItemCountEx(239)>=1) and (GetItemCountEx(240)>=1)) then 
		Talk(1,"","Ha!Ha! Thủy Tinh đẹp quá! Đây là Đồ phổ, bảo đảm có thể giúp Đại hiệp thăng cấp vũ khí.")
	  	DelItemEx(238)
	  	--DelItemEx(238)
	  	DelItemEx(239)
	  	--DelItemEx(239)
	  	DelItemEx(240)
	  	--DelItemEx(240)
	  	AddEventItem(407)
	  	writeChapManLog("Bạn nhận được Huyền Vũ Chùy Chi Đúc Tạo thuật.")
	  	Msg2Player("Bạn nhận được Huyền Vũ Chùy Chi Đúc Tạo thuật.")
	else
	  	Talk(1,"","Huyền Vũ Chùy Đúc Tạo Thuật cần có 1 Tử Tủy Tinh, 1 Lục Thủy Tinh và 1 Lam Thủy Tinh để đổi.Đại hiệp hình như chưa đủ Thủy Tinh!")
	end
end;

function yes3()
	Say("Đại hiệp xác định muốn đổi <color=red>Long Ngâm Kiếm Đoạn Tạo Đồ<color> chứ? Cần 1 <color=red>Tử Thủy Tinh<color>, 1 <color=red>Lục Thủy Tinh<color> và 1 <color=red>Lam Thủy Tinh<color> để đổi!",2,"Xác nhận/sure3","Hủy bỏ /no")
end;

function sure3()
	if ((GetItemCountEx(238)>=1) and (GetItemCountEx(239)>=1) and (GetItemCountEx(240)>=1)) then 
		Talk(1,"","Ha!Ha! Thủy Tinh đẹp quá! Đây là Đồ phổ, bảo đảm có thể giúp Đại hiệp thăng cấp vũ khí.")
	  	DelItemEx(238)
	  	--DelItemEx(238)
	  	--DelItemEx(238)
	  	DelItemEx(239)
	  	DelItemEx(240)
	  	--DelItemEx(240)
	  	AddEventItem(408)
	  	writeChapManLog("Bạn nhận được Long Ngâm Kiếm Đoạn Tạo đồ.")
	  	Msg2Player("Bạn nhận được Long Ngâm Kiếm Đoạn Tạo đồ.")
	else
	  	Talk(1,"","Long Ngâm Kiếm Đoạn Tạo Đồ cần 1 Tử Tủy Tinh, 1 Lục Thủy Tinh và 1 Lam Thủy Tinh để đổi. Đại hiệp hình như chưa đủ Thủy Tinh!")
	end
end;

function yes4()
	Say("Đại hiệp xác định muốn đổi <color=red>Gia Cát Cơ Quát Mật Yếu<color> chứ? Cần 1 <color=red>Tử Thủy Tinh<color>, 1 <color=red>Lục Thủy Tinh<color> và 1 <color=red>Lam Thủy Tinh<color> để đổi!",2,"Xác nhận/sure4","Hủy bỏ /no")
end;

function sure4()
	if ((GetItemCountEx(238)>=1) and (GetItemCountEx(239)>=1) and (GetItemCountEx(240)>=1)) then 
		Talk(1,"","Ha!Ha! Thủy Tinh đẹp quá! Đây là Đồ phổ, bảo đảm có thể giúp Đại hiệp thăng cấp vũ khí.")
	  	DelItemEx(238)
	  	DelItemEx(239)
	  	--DelItemEx(239)
	  	DelItemEx(240)
	  	--DelItemEx(240)
	  	AddEventItem(409)
	  	writeChapManLog("Bạn nhận được Gia Cát Cơ Quát Mật yếu.")
	  	Msg2Player("Bạn nhận được Gia Cát Cơ Quát Mật yếu.")
	else
	  	Talk(1,"","Gia Cát Cơ Quát Mật Yếu cần có 1 Tử Tủy Tinh, 1 Lục Thủy Tinh và 1 Lam Thủy Tinh để đổi. Đại hiệp hình như chưa đủ Thủy Tinh!")
	end
end;

function yes5()
	Say("Đại hiệp xác định muốn đổi <color=red>Liễu Diệp Toái Phong Đao. Tụy Thú Biên<color> chứ? Cần 1 <color=red>Tử Thủy Tinh<color>, 1 <color=red>Lục Thủy Tinh<color> và 1 <color=red>Lam Thủy Tinh<color> để đổi!",2,"Xác nhận/sure5","Hủy bỏ /no")
end;

function sure5()
	if ((GetItemCountEx(238)>=1) and (GetItemCountEx(239)>=1) and (GetItemCountEx(240)>=1)) then 
		Talk(1,"","Ha!Ha! Thủy Tinh đẹp quá! Đây là Đồ phổ, bảo đảm có thể giúp Đại hiệp thăng cấp vũ khí.")
	  	DelItemEx(238)
	  	--DelItemEx(238)
	  	DelItemEx(239)
	  	DelItemEx(240)
	  	AddEventItem(410)
	  	writeChapManLog("Bạn nhận được Liễu Diệp Toái Phong Đao. Tụy Thú biên.")
	  	Msg2Player("Bạn nhận được Liễu Diệp Toái Phong Đao. Tụy Thú biên.")
	else
	  	Talk(1,"","Liễu Diệp Toái Phong Đao. Tụy Thú Biên cần 1 Tử Tủy Tinh, 1 Lục Thủy Tinh và 1 Lam Thủy Tinh để đổi. Đại hiệp hình như chưa đủ Thủy Tinh!")
	end
end;

function yes6()
	Say("Đại hiệp xác định muốn đổi <color=red>Huyền Nguyệt Đao Tử Kinh Bảo Lục<color> chứ? Cần có 1 <color=red>Tử Thủy Tinh<color>, 1 <color=red>Lục Thủy Tinh<color> và 1 <color=red>Lam Thủy Tinh<color> để đổi!",2,"Xác nhận/sure6","Hủy bỏ /no")
end;

function sure6()
	if ((GetItemCountEx(238)>=1) and (GetItemCountEx(239)>=1) and (GetItemCountEx(240)>=1)) then 
		Talk(1,"","Ha!Ha! Thủy Tinh đẹp quá! Đây là Đồ phổ, bảo đảm có thể giúp Đại hiệp thăng cấp vũ khí.")
	  	DelItemEx(238)
	  	--DelItemEx(238)
	  	DelItemEx(239)
	  	--DelItemEx(239)
	  	DelItemEx(240)
	  	AddEventItem(411)
	  	writeChapManLog("Bạn nhận được Huyền Nguyệt đao Tử Kinh bảo lục.")
	  	Msg2Player("Bạn nhận được Huyền Nguyệt đao Tử Kinh bảo lục.")
	else
	  	Talk(1,"","Huyền Nguyệt Đao Tử Kinh Bảo Lục cần có 1 Tử Tủy Tinh, 1 Lục Thủy Tinh và 1 Lam Thủy Tinh để đổi. Đại hiệp hình như chưa đủ Thủy Tinh!")
	end
end;

function yes7()
	Say("Đại hiệp xác định muốn đổi <color=red>Thiên Cơ Côn Đồ Phổ<color> chứ? Cần 1 <color=red>Tử Thủy Tinh<color>, 1 <color=red>Lục Thủy Tinh<color> và 1 <color=red>Lam Thủy Tinh<color> để đổi!",2,"Xác nhận/sure7","Hủy bỏ /no")
end;

function sure7()
	if ((GetItemCountEx(238)>=1) and (GetItemCountEx(239)>=1) and (GetItemCountEx(240)>=1)) then 
		Talk(1,"","Ha!Ha! Thủy Tinh đẹp quá! Đây là Đồ phổ, bảo đảm có thể giúp Đại hiệp thăng cấp vũ khí.")
	  	DelItemEx(238)
	  	DelItemEx(239)
	  	DelItemEx(240)
	  	AddEventItem(412)
	  	writeChapManLog("Bạn nhận được Thiên Cơ Côn đồ phổ.")
	  	Msg2Player("Bạn nhận được Thiên Cơ Côn đồ phổ.")
	else
	  	Talk(1,"","Thiên Cơ Côn Đồ Phổ cần 1 Tử Tủy Tinh, 1 Lục Thủy Tinh và 1 Lam Thủy Tinh để đổi. Đại hiệp hình như chưa đủ Thủy Tinh!")
	end
end;

function yes8()
	Say("Đại hiệp xác định muốn đổi <color=red>ám Khí Tổng Phổ.Quyển 1<color> chứ? Cần có 2 <color=red>Tử Thủy Tinh<color> để đổi!",2,"Xác nhận/sure8","Hủy bỏ /no")
end;

function sure8()
	if ((GetItemCountEx(239)>=2)) then 
		Talk(1,"","Ha!Ha! Thủy Tinh đẹp quá! Đây là Đồ phổ, bảo đảm có thể giúp Đại hiệp thăng cấp vũ khí.")
	  	DelItemEx(239)
	  	DelItemEx(239)
	  	AddEventItem(413)
	  	writeChapManLog("Bạn nhận được ám Khí Tổng phổ. Quyển 1.")
	  	Msg2Player("Bạn nhận được ám Khí Tổng phổ. Quyển 1.")
	else
	  	Talk(1,"","ám Khí Tổng Phổ.Quyển 1 cần có 2 Tử Thủy Tinh để đổi. Đại hiệp hình như chưa đủ Thủy Tinh!")
	end
end;

function yes9()
	Say("Đại hiệp xác định muốn đổi <color=red>Uyên Ương Đao. Khai Quang Biên<color> chứ?Uyên Ương Đao. Cần 1 <color=red>Tử Thủy Tinh<color> để đổi!",2,"Xác nhận/sure9","Hủy bỏ /no")
end;

function sure9()
	if ((GetItemCountEx(239)>=1)) then 
		Talk(1,"","Ha!Ha! Thủy Tinh đẹp quá! Đây là Đồ phổ, bảo đảm có thể giúp Đại hiệp thăng cấp vũ khí.")
	  	DelItemEx(239)
	  	AddEventItem(414)
	  	writeChapManLog("Bạn nhận được Uyên Ương đao. Khai Quang  biên.")
	  	Msg2Player("Bạn nhận được Uyên Ương đao. Khai Quang  biên.")
	else
	  	Talk(1,"","Uyên Ương Đao. Khai Quang Biên cần 1 Tử Thủy Tinh để đổi. Đại hiệp hình như chưa đủ Thủy Tinh!")
	end
end;

function buy_silk()
	str=
	{
		"<#> Khách quan xác định mua <color=red>Băng Tàm Vô Cực Tơ<color> chứ? <color=red>40 Tiền Đồng<color> đổi được <color=red>1 Băng Tàm Vô Cực Tơ<color>.",
		"<#> Sử dụng/sure10",
		"<#> Hủy bỏ /no",
	};
	Say(str[1],2,str[2],str[3])
end;

function sure10()
	if (CalcEquiproomItemCount(4, 417, 1, 1)>=40) then 
		Talk(1,"","Ha! Ha! Đã nhận được 40 Tiền Đồng. Đây là <color=red>Băng Tàm Vô Cực Tơ<color>. Đại hiệp xem! Đảm bảo có thể thăng cấp y phục, khôi mão!")
	  	ConsumeEquiproomItem(40, 4, 417, 1, 1)
	  	AddEventItem(415)
	  	UseSilver(1, 2, 2); -- 金元宝兑换为铜钱的消耗统计(直接消耗的元宝银票，与铜钱兑换等同处理)
	  	SaveNow(); -- 立即存盘
	  	-- writeChapManLog("你得到冰蚕无极丝。")
	  	writeChapManGoldLog("Dùng 40 tiền đồng đổi được Băng Tàm Vô Cực Tơ", 1, 0, 0, 0);
	  	Msg2Player("Bạn nhận được Băng Tàm Vô Cực Tơ.")
	else
	  	Talk(1,"","Băng Tàm Vô Cực Tơ phải đổi bằng 40 Tiền đồng, Đại hiệp dường như chưa đủ Tiền đồng!")
	end
end;

function buy_stone()
	str=
	{
		"<#> Khách quan xác định mua <color=red>Nam Minh Chi Tinh<color> chứ? <color=red>40 Tiền đồng<color> đổi được <color=red>1 Nam Minh Chi Tinh<color>.",
		"<#> Sử dụng/sure11",
		"<#> Hủy bỏ /no",
	};
	Say(str[1],2,str[2],str[3])
end;

function sure11()
	if (CalcEquiproomItemCount(4, 417, 1, 1)>=40) then 
		Talk(1,"","Ha! Ha! Đã nhận được 40 Tiền Đồng. Đây là <color=red>Nam Minh Chi Tinh<color>. Đại hiệp xem! Đảm bảo có thể giảm cấp y phục, khôi mão!")
	  	ConsumeEquiproomItem(40, 4, 417, 1, 1)
	  	AddEventItem(416)
		UseSilver(1, 2, 2); -- 金元宝兑换为铜钱的消耗统计(直接消耗的元宝银票，与铜钱兑换等同处理)
		SaveNow(); -- 立即存盘
		
	  	-- writeChapManLog("你得到南明之精。")
	  	writeChapManGoldLog("Dùng 40 Tiền đồng đổi được Nam Minh Chi Tinh", 1, 0, 0, 0);
	  	Msg2Player("Bạn nhận được Nam Minh Chi Tinh.")
	else
	  	Talk(1,"","Nam Minh Chi Tinh phải đổi bằng 40 Tiền đồng, Đại hiệp dường như chưa đủ Tiền đồng!")
	end
end;


function deal_brokenequip()
	if (ST_CheckLockState() == 1) then
		Say("Muốn sửa <color=red><trang bị tổn hại><color>, cần phải mở mật mã rương ra. Rương của bạn trong trạng thái đang được<color=red> khóa lại<color>! Cần phải mở khóa trước!", 0)
		return
	end
	Say("Bạn có <color=red><trang bị tổn hại><color>không? Muốn sửa như thế nào?", 2, "Ta muốn sử dụng Tiền đồng để khôi phục lại/restore_brokenequip", "ta không cần đâu! Hãy giữ lại đi!/throw_brokenequip")	
end

function check_brokenequip(nCount, szDealFunc)
	if (nCount <= 0) then
		return 0
	end

	if (nCount > 1) then
		Say("Mỗi lần chỉ sửa được một <color=red><trang bị tổn hại><color> thôi!", 2, "à! Thì ra đặt nhầm để ta thử lại./"..szDealFunc, "Để ta kiểm tra xem sao/no")
		return 0
	end
	
	local nItemIdx = GetGiveItemUnit(1);
	itemgenre, detailtype, parttype = GetItemProp(nItemIdx)
	if (itemgenre ~= 7) then -- 不是损坏的装备
		Say("Những thứ bạn đặt vào không phải <color=red><trang bị tổn hại><color>, xin kiểm tra kỹ lại.", 2, "à! Thì ra đặt nhầm để ta thử lại./"..szDealFunc, "Để ta kiểm tra xem sao/no")
		return	0	
	end
	
	return nItemIdx
end

------------------------------------
-- ”损坏的装备“丢弃
function throw_brokenequip()
	GiveItemUI( "<trang bị tổn hại>giao diện thu hồi", "Mời bạn đặt <trang bị tổn hại> cần thu hồi vào ô bên dưới.", "on_throw_be", "no" );
end

function on_throw_be(nCount)
	local nItemIdx = check_brokenequip(nCount, "throw_brokenequip")
	if (nItemIdx == 0) then
		return
	end
	
	local szItemName = GetItemName(nItemIdx)
	Say("<color=red><trang bị tổn hại>"..szItemName.."<color> một khi thu hồi, sẽ biến mất, ngươi xác định muốn thu hồi không?", 2, "ta xác định không cần nữa, hãy thu hồi đi!/#throw_be_sure("..nItemIdx..")", "Để ta suy nghĩ lại/no")
end

function throw_be_sure(nItemIdx)
	local szItemName = GetItemName(nItemIdx)
	RemoveItemByIndex(nItemIdx)
	Msg2Player("<trang bị tổn hại>"..szItemName.." Đã bị thu hồi");
	writeChapManLog("[Remove]: RestoreBrokenEquip Remove: "..szItemName);
end
------------------------------------

------------------------------------
-- ”损坏的装备“恢复
function restore_brokenequip()
	GiveItemUI( "<trang bị tổn hại> giao diện phục hồi", "Xin mời bỏ <trang bị đã hư hỏng> vào ô bên dưới. Phí cần sửa (xu): trang bị phổ thông cần 1 xu, tím cần 2 xu, hoàng kim cần 5 xu, bạch kim cần 6 xu (sửa bạch kim +6 trở lên còn cần thêm thiết huyết đơn). Chú ý: trước khi tiến hành sửa trang bị, hãy kiểm tra hành trang còn đủ ô trống.", "on_restore_be", "no", 1);	
end

function on_restore_be(nCount)
	local nItemIdx = check_brokenequip(nCount, "restore_brokenequip")
	if (nItemIdx == 0) then
		return
	end
	
	local szItemName = GetItemName(nItemIdx)
	local nQuality = GetItemQuality(nItemIdx)
	local nCoinCount = GetCashCoin();
	local nNeedCoin = 0;

	if (nQuality == 0) then
		nNeedCoin = 1;
	elseif (nQuality == 1) then -- 黄金装备
		nNeedCoin = 5;
	elseif (nQuality == 2) then -- 紫色装备
		nNeedCoin = 2;
	elseif (nQuality == 4) then -- 白金装备
		nNeedCoin = 10;
	end
	
	if (nNeedCoin <= 0) then
		Say("Đây là trang bị gì vậy, ta không nhận ra được? Hãy liên hệ với người có trách nhiệm.", 1, "Uhm/no")
		writeChapManLog("[Error]: RestoreBrokenEquip Fail. ItemQuality:"..nQuality);
		return
	end
	
	if (nCoinCount < nNeedCoin) then
		Say("Muốn phục hồi <color=red><trang bị tổn hại>"..szItemName.."<color>, cần"..nNeedCoin.."Tiền đồng. Tiền đồng bạn mang theo không đủ, tìm vài cái nữa đi!", 1, "Hiểu rồi, để ta đi lấy Tiền đồng đã!/no")
		return
	end
	
	if (nQuality == 4 and GetPlatinaLevel(nItemIdx) >= 6) then
		if (CalcEquiproomItemCount(6,1,2163,-1) < 1) then
			Say("Thần bí thương nhân: Hành trang không có thiết huyết đơn, không thể sửa trang bị.", 0)
			return
		end
		
		if (ConsumeItem(3, 1, 6, 1, 2163,-1) ~= 1) then
			Msg2Player("<trang bị tổn hại>"..szItemName.." phục hồi thất bại, xin liên hệ người có trách nhiệm");
			Say("<trang bị tổn hại>"..szItemName.." phục hồi thất bại, xin liên hệ người có trách nhiệm.", 1, "Được!/no")
			writeChapManGoldLog("[Error]: RestoreBrokenEquip Fail: thiếu thiết huyết đơn"..szItemName, 0, 0, nNeedCoin, 0);
			return
		end
	end
	
	if (PayCoin(nNeedCoin) == 1) then
		if (ITEM_BrokenEquip2Normal(nItemIdx) == 1) then
			SetCurDurability(nItemIdx, GetMaxDurability(nItemIdx)) -- 耐久度恢复为最大耐久度
			Msg2Player("Tiêu hao"..nNeedCoin.."Tiền đồng, <trang bị tổn hại>"..szItemName.." phục hồi thành công, xin kiểm tra hành trang");
			writeChapManGoldLog("[Succeed]: RestoreBrokenEquip Ok: "..szItemName, 0, 0, nNeedCoin, 0)
			-- Fix chức năng sửa đồ - Created by AnhHH - 20110704
			KickOutSelf()
		else
			Msg2Player("<trang bị tổn hại>"..szItemName.." phục hồi thất bại, xin liên hệ người có trách nhiệm");
			Say("<trang bị tổn hại>"..szItemName.." phục hồi thất bại, xin liên hệ người có trách nhiệm.", 1, "Được!/no")
			writeChapManGoldLog("[Error]: RestoreBrokenEquip Fail: "..szItemName, 0, 0, nNeedCoin, 0)
		end
	end
end
------------------------------------

function no()
end
