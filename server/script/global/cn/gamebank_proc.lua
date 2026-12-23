COIN=100
Include("\\script\\global\\systemconfig.lua") -- 系统配置
--Include("\\script\\global\\yuanbao_head.lua")
--Include("\\script\\task\\newtask\\newtask_head.lua")
--Include("\\script\\task\\newtask\\education\\jiaoyutasknpc.lua") 
--Include("\\script\\misc\\maskfree\\event.lua")		--免费面具领取
Include("\\script\\event\\vnchristmas2006\\event.lua")	--圣诞充卡送面具
IncludeLib("SETTING")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\lib\\awardtemplet.lua")

--Msg2Player("gamebank_proc-- vn")

function gamebank_proc()
-- dofile("script/global/vn/gamebank_proc.lua");
dialog_main()
end;

function dialog_main()
	if (GetBoxLockState() ~= 0) then
		Say("Xin mở khóa rương trước !", 0)
		return
	end
	local msg = {
		--"Ta muốn rút Tiền Đồng/get_ingot",
		"Kiểm tra ta còn gởi bao nhiêu Tiền Đồng/show_ingot",
		--"Ta muốn đổi Tiền Đồng/pay_ingot",--doi knb thành ngày choi
		--"Ta muốn đổi Nguyên bảo thành Tiền đồng/change_ingot_to_coin",
		"Nhân tiện ghé qua thôi/no"
	};

	local talk = "";  
	if (GetSex() == 0) then
		talk = "Đúng rồi! Thiếu hiệp cần gì?";
	else
		talk = "Đúng rồi! Nữ hiệp cần gì?";
	end
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	if (nDate >= 20061223 and nDate <= 20070114) then
		tinsert(msg, 1, "Nhận quà tặng: Mặt nạ /takeMaskFree");
	end;
	
	Say(talk, getn(msg), msg)
end
------------- 查询元宝 --------------------
function show_ingot()
	local nMoney = GetExtPoint(1)
	if (nMoney >= 32768) then
		nMoney = 0
		Msg2Player("Đã xãy ra lỗi trong ngân khố của bạn, tạm thời không thể rút được Tiền Đồng. Xin vui lòng liên hệ với nhà phát hành để được giải quyết !")
		return
	end
	if (nMoney <= 0) then
		Say("Ông chủ tiền trang: Khách quan chưa hề gửi kỳ trân bảo vật gì ở đây",1,"Biết rồi/no")
		return
	else
		local nCurVar = nMoney *COIN/10
		Say("<#> Khách quan đã gửi tại bổn tiệm tổng cộng <color=green>"..nCurVar.."<color> Tiền Đồng.",1,"Biết rồi/no")
	end
end

------------- 取元宝 -----------------------
function get_ingot()

	if (SYSCFG_GAMEBANK_GOLDSILVER_OPEN ~= 1) then
		Talk(1,"","Xin lỗi! Tiền trang hiện đang sữa chữa! 2 ngày nữa khách quan quay lại nhé! ")
		return
	end

	local nMoney = GetExtPoint(1)	
	if (nMoney >= 32768) then
		nMoney = 0
		Msg2Player("Đã xãy ra lỗi trong ngân khố của bạn, tạm thời không thể rút được Tiền Đồng. Xin vui lòng liên hệ với nhà phát hành để được giải quyết !")
		return
	end
	if CalcFreeItemCellCount() < 5 then
			Talk(1, "", "Hành trang không đủ 5 ô trống.");
			return 1
	end
	if (nMoney <= 0) then					-- 没有扩展点数
		Talk(1,"","Xin lỗi! Khách quan không có gởi Tiền đồng tại bổn trang !")
		return
	else
		local nCurVar = nMoney *COIN/10
		Say("<#> Khách quan đã gửi tại bổn trang  tổng cộng <color=green>"..nCurVar.."<color> Tiền Đồng. Có muốn lấy ra không?", 2, "Ta muốn lấy ra "..COIN.." Tiền Đồng/get_ingot10", "Không lấy/no")
	end
end

function get_ingot10()
	if (SYSCFG_GAMEBANK_SILVER_GET == nil) then -- 出错了~~
		print("get_silver have close, but something is wrong...");
		Msg2Player("Chức năng bị lỗi!");
		return
	end
	
	if (GetExtPoint(1) < 10) then
		Talk(1,"","Đã xãy ra lỗi trong ngân khố của bạn, tạm thời không thể rút được Tiền Đồng. Xin vui lòng liên hệ với nhà phát hành để được giải quyết !")
		return
	end
	Say("Khách quan xác định muốn rút  Tiền Đồng chứ? (Sau khi xác nhận xin đừng thoát khỏi trò chơi!) ", 2, "Xác nhận/get_ingot10ok", "Hủy bỏ /no");
end

function get_ingot10ok()
	PayExtPoint(1,10)
	Msg2Player("Hiện đang lấy Tiền Đồng cho quý khách! Xin lưu ý đừng thoát khỏi trò chơi!")
end;

------------- 兑现元宝 ---------------------
function pay_ingot()

	if (SYSCFG_GAMEBANK_SILVER_PAY ~= 1) then
		Talk(1,"","Xin lỗi! Tiền trang hiện đang sữa chữa! 2 ngày nữa khách quan quay lại nhé! ")
		return
	end

	-- 越南的银元宝物品ID与大陆版本的金元宝物品ID一致
	local nCurTD = CalcEquiproomItemCount(4,417,1,1)
	if (nCurTD >= 20) then
		Say("Ông chủ tiền trang: Không thành vấn đề! Khách quan muốn đổi <color=green>Tiền Đồng<color> sang hình thức nào?", 3,"Ta muốn dùng 20 Tiền Đồng đổi  thành 10 ngày chơi/pay_ingot_10a","Ta muốn dùng 20 Tiền Đồng đổi thành 20 giờ chơi/pay_ticket_10b","Không đổi nữa/no")
	else
		Say("Khách quan không mang đủ Tiền Đồng ư?",1,"Đúng rồi! Ta quên mang theo/no")
	end

end

function pay_ingot_10a()
	if (SYSCFG_GAMEBANK_SILVER_PAY == nil) then -- 出错了~~
		print("pay_silver10 have close, but something is wrong...");
		Msg2Player("Chức năng bị lỗi!");
		return
	end
	local nCurTD = CalcEquiproomItemCount(4,417,1,1)
	if (nCurTD >= 20) then
		if (ConsumeEquiproomItem(20,4,417,1,1)~= 1) then
			Msg2Player("Trừ tiền đồng thất bại !")
			WriteLog(date("%Y%m%d %H%M%S").."\t".."Đổi 10 ngày chơi"..GetAccount().."\t"..GetName().."\t".."dùng 20 Tiền Đồng đổi  thành 10 ngày chơi thất bại")
			return
		end
		UseSilver(1,1,1)
		SaveNow(); -- 立即存盘
		WriteLog(date("%Y%m%d %H%M%S").."\t".."Đổi 10 ngày chơi"..GetAccount().."\t"..GetName().."\t".."dùng 20 Tiền Đồng đổi  thành 10 ngày chơi thành công")
		WriteGoldLog( GetAccount().."("..GetName()..") USE a 343 SILVER for 10 DAY CHARGE", 0, -1, 0 );
		Say("Ông chủ tiền trang: <color=green>Sử dụng 20 Tiền Đồng<color> đổi sang <color=red>10 ngày chơi<color> thành công. Xin khách quan kiểm tra lại!", 0)
	end
end

function pay_ticket_10b()
	if (SYSCFG_GAMEBANK_SILVER_PAY == nil) then -- 出错了~~
		print("pay_silver10 have close, but something is wrong...");
		Msg2Player("Chức năng bị lỗi!");
		return
	end
	local nCurTD = CalcEquiproomItemCount(4,417,1,1)
		if (nCurTD >= 20) then
			if (ConsumeEquiproomItem(20,4,417,1,1)~= 1) then
				Msg2Player("Trừ tiền đồng thất bại !")
				WriteLog(date("%Y%m%d %H%M%S").."\t".."Đổi 20 giờ chơi"..GetAccount().."\t"..GetName().."\t".."dùng 20 Tiền Đồng đổi  thành 20 giờ chơi  thất bại")
				return
			end
			UseSilver(1,0,1)
			SaveNow(); -- 立即存盘
			WriteLog(date("%Y%m%d %H%M%S").."\t".."Đổi 20 giờ chơi"..GetAccount().."\t"..GetName().."\t".."dùng 20 Tiền Đồng đổi  thành 20 giờ chơi thành công")
			WriteGoldLog( GetAccount().."("..GetName()..") USE a 343 SILVER for 20 HOURS CHARGE", 0, -1, 0 );
			Say("Ông chủ tiền trang: <color=green>Sử dụng 20 Tiền Đồng<color> đổi sang <color=green>20 giờ chơi<color> thành công. Xin khách quan kiểm tra lại!", 0)
		end
end

------------- 兑换铜钱---------------------
function change_ingot_to_coin()	
do return end
	local nSilverCount = GetItemCountEx( 343 );		-- 元宝个数

	if (SYSCFG_GAMEBANK_SILVER_COIN ~= 1) then
		Talk(1,"","Xin lỗi! Tiền trang hiện đang sữa chữa! 2 ngày nữa khách quan quay lại nhé! ")
		return
	end

	if (nSilverCount <= 0) then					-- 没有元宝
		Say( "Khách quan không mang Kim Nguyên Bảo theo ư?", 1, "Đúng rồi! Ta quên mang theo/no");
		return
	end
	if CalcFreeItemCellCount() < 5 then
			Talk(1, "", "Hành trang không đủ 5 ô trống.");
			return 1
	end

	Say( "Ông chủ tiền trang: Khách quan đồng ý đổi tiền Đồng chứ?", 2, "Đổi Nguyên bảo thành"..COIN_CHANGE_COUNT_OF_SILVER.."<#> tiền đồng/change_silver_to_coin", "Không đổi nữa/no");

end

function change_silver_to_coin()
	if (SYSCFG_GAMEBANK_SILVER_COIN == nil) then -- 出错了~~
		print("coin_silver have close, but something is wrong...");
		Msg2Player("Chức năng bị lỗi!");
		return
	end
	
	if (GetItemCountEx(343) > 0) then		
		DelItemEx( 343 );		
		AddStackItem( COIN_CHANGE_COUNT_OF_SILVER, 4, 417, 1, 1, 0, 0, 0 );
		UseSilver(1, 2, 1); -- 银票兑换为铜钱的消耗统计
		
		SaveNow(); -- 立即存盘
		WriteGoldLog( GetAccount().."("..GetName()..") CHANGE a SILVER into "..COIN_CHANGE_COUNT_OF_SILVER.." COINS", 0, -1, COIN_CHANGE_COUNT_OF_SILVER );
		--local nSilverCount = GetItemCountEx( 343 );		-- 元宝个数
		--if( nSilverCount > 0 ) then
		--	Say( "钱庄老板：您的元宝已成功兑换成"..COIN_CHANGE_COUNT_OF_SILVER.."<#>个铜钱，请客倌核查。", 2, "知道了/no", "再兑换一些铜钱/change_coin" );
		--else
		Say( "Ông chủ tiền trang: Khách quan đổi Nguyên bảo ra"..COIN_CHANGE_COUNT_OF_SILVER.."<#> Tiền đồng! Xin khách quan kiểm tra lại!",0);
		--end
	end
end

------------ 关于铜钱 ------------------
function onAboutCoin()
	Talk( 2,"","Ông chủ tiền trang: Có thể mang Nguyên bảo đến bổn tiệm để đổithành tiền Đồng, 1 <color=yellow>Nguyên Bảo<color> đổi được <color=yellow>"..COIN_CHANGE_COUNT_OF_SILVER.."<color> tiền Đồng.Nguyên bảo sau khi đã đổi ra tiền Đồng thì không thể đổi lại","Tiền đồng có thể đến các thành thị nơi Hàng Rong để mua Kỳ trân dị bảo.","ấn giữ chuột trái vào một tiền đồng, kéo chồng lên 1 đồng tiền khác, tối đa là <color=yellow>100 đồng<color>. Nhấn giữ phím <color=yellow>Shift<color> và nhấn chuột trái vào một đống tiền, nhập số tiền muốn tách. Nhấp xác định để hoàn thành!");
end
----------------------------------------
function no()
end
