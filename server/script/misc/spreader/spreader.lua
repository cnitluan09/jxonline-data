-------------------------------------------------------------------------
-- FileName		:	spreader.lua
-- Author		:	lailigao
-- CreateTime	:	2005-06-03 10:15:37
-- Desc			:	游戏推广员系统
-- Include("\\script\\misc\\spreader\\spreader.lua")
---------------------------------------------------------------------------

IncludeLib("SPREADER")

Include("\\script\\global\\systemconfig.lua") -- 系统配置
Include("\\script\\shitu\\shitu_head.lua")
Include("\\script\\misc\\spreader\\head.lua")
Include("\\script\\misc\\spreader\\newaccount.lua")
Include("\\script\\global\\rename_head.lua")
Include("\\script\\misc\\rename\\rename_func.lua")
--Include("\\script\\misc\\lostgolditem\\restore_goldeqitem.lua")		--领取丢失黄金装备

function main()
--DinhHQ
--20110322: Hổ trợ copy nhân vật cho giải đấu VLMC
	local now = tonumber(GetLocalDate("%Y%m%d"));
	if now >= 20110328 and now <= 20110401 then
		Talk(1, "", "Chức năng tạm đóng")
		return
	end
	game_spreader()
end
function game_spreader()
	if (SWITCH_SPREADER ~= 1) then
		Talk(1, "", "<color=green>Thông cáo<color>: chức năng này chưa được mở, xin xem thông báo của trang web!");
		return 0;
	end
	local szOp = 
	{
		"Nhập cd-key kích hoạt tài khoản/gsp_input_cdkey",
		"Nhận được phần thưởng! /gsp_phase_prize",
		-- "领取黄金师徒卡/gsp_accept_goldcard",
		"Liên quan Thông cáo.../gsp_about",
		"Bồi thường cho bang hội đang chiếm thành/about_castellan_remedy",
		"Đặt lại tên cho nhân vật/about_rename_role",		
		"Đặt lại tên cho bang hội/about_rename_tong",
		"Người chơi đổi tên nhân vật khi chuyển sang Server mới/rename_role_tranfer",
		"Nhân tiện ghé qua thôi/gsp_cancel",
		"Nhận lại trang bị Hoàng Kim đã mất!/restore_golditem",
	};
	
	if (SYSCFG_PRODUCT_REGION_ID	== DEF_PRODUCT_REGION_CN) then -- 大陆版本
		Say("Hoan nghênh vào <color=green>Thông cáo<color>, có gì cần giúp đỡ?", 7,
			szOp[1],
			szOp[2],
			szOp[3],
			szOp[4],
			szOp[5],
			szOp[6],
			szOp[8]);
	elseif (SYSCFG_PRODUCT_REGION_ID	== DEF_PRODUCT_REGION_VN) then -- 越南版本	
		Say("Xin hỏi có thể giúp gì cho quý khách?", 3,
			szOp[6],
			szOp[7],
			szOp[8]);
	else
		Say("Xin hỏi có thể giúp gì cho quý khách?", 1,
			szOp[8]);	
	end
end

function gsp_input_cdkey()
	local nValue = GetExtPoint(GSP_ACCOUNT_EXTPOINT);
	local szError;
	
	--if (nValue == GSP_ACCOUNT_TYPE_NEWPLAYER or nValue == GSP_ACCOUNT_TYPE_SPREADERSYS) then
	if (nValue == GSP_ACCOUNT_TYPE_NEWPLAYER) then
		Msg2Player("Ban chưa lãnh giải thưởng giải thưởng của hoạt động khuyến mãi! Bây giờ tặng bạn.");
		gsp_newaccount_gift_core();
		nValue = nValue + 1; -- 此步可做可不做
	end
	
	if (nValue == GSP_ACCOUNT_TYPE_CDKEY) then
		szError = "Tài khoản này đã kích hoạt, không cần nhập cd-key. Nhưng bạn có thể không nhận được thẻ Sư đồ Hoàng Kim, xin liên hệ với Vinagame."
		Talk(1, "", "<color=green>Thông cáo<color>:"..szError);
		gsp_writeLog(szError);
		return -1;
	end
	
	if (nValue == GSP_ACCOUNT_TYPE_CDKEY_PAY) then
		szError = "Tài khoàn này đã kích hoạt, không cần nhập cd-key. Cám ơn bạn đã ủng hộ!"
		Talk(1, "", "<color=green>Thông cáo<color>:"..szError);
		-- gsp_writeLog(szError);
		return -1;
	end
	
	AskClientForString("gsp_on_cdkey_input", "", 1, 20, "Xin nhập cd-key:");
end

function gsp_on_cdkey_input(szCDKey)
	SendSpreaderCDKey(szCDKey);
end

function gsp_about()
	Talk(1, "", "<color=green>Thông cáo<color>, xin xem trang web chính thức.");
end

function gsp_cancel()
end

-- 领取阶段奖励
function gsp_phase_prize()
	local nValue = GetTask(GSP_TASKID_ROLEREINFO);
	if (GetByte(nValue, GSP_TASKID_TAG_BYTE_ROLETYPE) ~= GSP_TASKID_ROLETYPE_CDKEY) then
		Talk(1, "", "<color=green>Thông cáo<color>: Bạn chưa sử dụng cd-key kích hoạt tài khoản này, không thể lãnh thưởng. Mọi chi tiết xin xem trên trang web.");
		return 0;
	end
	
	local nLevel = GetLevel();
	local nBonus = 0;
	local nPrizeLevel = 0;
	local nBit = 0;
	-----------------
	if (nLevel < 30) then
		Talk(1, "", "<color=green>Thông cáo<color>: Hiện đẳng cấp của bạn là "..GetLevel().."cấp, chưa lãnh giải thưởng.<enter>Khi bạn đến cấp 30, 40, 50, 80 hãy đến nhận giải thưởng! Cố lên! <enter><enter><color=green>Hướng dẫn<color>: Cho phép bạn sử dụng <color=yellow>Hoàng Kim Sư đồ thiếp<color>.");
		return 0;
	end
	if (nLevel >= 30 and GetBit(nValue, GSP_TASKID_TAG_BIT_30BONUS) == 0) then
		nPrizeLevel = 30;
		nBit = GSP_TASKID_TAG_BIT_30BONUS;
		nBonus = 300000; -- 30W
	-----------------
	elseif (nLevel >= 40 and GetBit(nValue, GSP_TASKID_TAG_BIT_40BONUS) == 0) then
		nPrizeLevel = 40;
		nBit = GSP_TASKID_TAG_BIT_40BONUS;
		nBonus = 400000; -- 40W
	-----------------
	elseif (nLevel >= 50 and GetBit(nValue, GSP_TASKID_TAG_BIT_50BONUS) == 0) then
		nPrizeLevel = 50;
		nBit = GSP_TASKID_TAG_BIT_50BONUS;
		nBonus = 1000000; -- 100W
	end
	-----------------
	if (nBonus > 0) then
		Earn(nBonus);
	elseif (nLevel >= 80 and GetBit(nValue, GSP_TASKID_TAG_BIT_80BONUS) == 0) then
		nPrizeLevel = 80;
		nBit = GSP_TASKID_TAG_BIT_80BONUS;
		if (gsp_prize_skills90() == 0) then -- 学会90级技能 = 0:学习失败
			nPrizeLevel = 0;
			nBit = 0;
		end
	end
	-----------------
	
	if (nPrizeLevel ~= 0) then
		print("Value:"..nValue)
		nValue = SetBit(nValue, nBit, 1); -- 设置领取标记
		print("Value:"..nValue)
		SetTask(GSP_TASKID_ROLEREINFO, nValue);
		Talk(1, "", "<color=green>Thông cáo<color>: Bạn nhận được"..nPrizeLevel.."phần thưởng của giai đoạn này! Cố gắng nỗ lực thêm nhé!");
	else
		Talk(1, "", "<color=green>Thông cáo<color>: Bạn đã lãnh giải thưởng, hãy cố gắng!");
	end
end

-- CDKEY检验结果返回处理
function gsp_cdkey_verify_result(nResult)

	local szMsg = 
	{
		"Khi phát sinh lỗi, xin hãy liên hệ với GM!",
		"cd-key vô hiệu, xin nhập đúng cd-key!",
		"cd-key chính xác, tài khoản đã kích hoạt! Chào mừng vào Thông cáo!",
		"Thất bại: Tài khoản đã sử dụng hơn 10 giờ, không thể đăng nhập vào lại!",
		"Thất bại: Tài khoản này đã kích hoạt, không thể đăng nhập nữa!"
	};
	local nSel = 1;
	if (nResult == GSP_CDKEY_E_CDKEYERROR) then
		nSel = 2;
	elseif (nResult == GSP_CDKEY_ACTION_SUCCESS) then
	 	nSel = 3;
	elseif (nResult == GSP_CDKEY_E_NEWTIMEOUT) then
		nSel = 4;
	elseif (nResult == GSP_CDKEY_E_NEWACTIVED) then
		nSel = 5;
	end

	gsp_writeLog(szMsg[nSel].." result: "..nResult);
	Msg2Player(szMsg[nSel]);
	Talk(1, "", " [<color=green>Thông cáo<color>]"..szMsg[nSel]);

	if (nResult == GSP_CDKEY_ACTION_SUCCESS) then
		gsp_config_for_join();
	end
	
	return 1;
end

-- 加入系统，配置相关信息
function gsp_config_for_join()
	-- 设置CDKEY激活
	local nValue = GetExtPoint(GSP_ACCOUNT_EXTPOINT);
	AddExtPoint(GSP_ACCOUNT_EXTPOINT, GSP_ACCOUNT_TYPE_CDKEY - nValue);
	
	gsp_accept_goldcard();
end

-- 接受黄金师徒卡
function gsp_accept_goldcard()
	-- 设置角色类型 for spreader
	SetTask(GSP_TASKID_ROLEREINFO, 0); -- 先清零，有无必要？
	local nTaskValue = 0;
	nTaskValue = SetByte(nTaskValue, GSP_TASKID_TAG_BYTE_ROLETYPE, GSP_TASKID_ROLETYPE_CDKEY);
	SetTask(GSP_TASKID_ROLEREINFO, nTaskValue);
	--print("GSP_TASKID_ROLEREINFO:"..nTaskValue);
	-- 更改扩展点数据
	AddExtPoint(GSP_ACCOUNT_EXTPOINT, 1);
	
	-- 送黄金师徒卡，标记黄金徒弟
	AddItem(6, 1, 441, 1, 0, 0); -- 黄金师徒卡
	SetTask(TKID_GOLD_APPRENTICE, 1); -- 标记角色为黄金徒弟
	
	local szMsg = "Bạn nhận được <color=yellow>Thẻ Hoàng Kim Sư đồ<color>! Dùng nó để bái sư, bạn và sư phụ đều sẽ nhận được nhiều phần thưởng!"; 
	Msg2Player(szMsg);
	Talk(1, "", "<color=green>Thông cáo<color>:"..szMsg);
	-- gsp_writeLog("获得黄金师徒卡");
end

------------------
-- 90级技能
SKILLS_90 = {
	{	{318,1},{319,1},{321,1}}, --少林
	{	{322,1},{323,1},{325,1}}, --天王
	{	{339,1},{302,1},{342,1},{351,0}}, --唐门
	{	{353,1},{355,1},{390,0}}, --五毒
	{	{328,1},{380,1},{332,0}}, --峨嵋
	{	{336,1},{337,1}}, --翠烟
	{	{357,1},{359,1}}, --丐帮
	{	{361,1},{362,1},{391,0}}, --天忍
	{	{365,1},{368,1}}, --武当
	{	{372,1},{375,1},{394,0}}, --昆仑
}

function gsp_prize_skills90()
	local faction = GetLastFactionNumber()
	if(faction ~= -1) then
		for i=1,getn(SKILLS_90[faction+1]) do
			-- 没有学过，才加上，否则会清掉原来的级别
			if (HaveMagic(SKILLS_90[faction+1][i][1]) == -1) then
				AddMagic(SKILLS_90[faction+1][i][1],SKILLS_90[faction+1][i][2])
			end
		end
		Msg2Player("Chúc mừng bạn đã vượt qua thử thách của <color=green>Thông cáo<color>, có thể lãnh ngộ kỹ năng cấp 90 ")
		AddGlobalNews("Mọi người cùng nhau chúc mừng"..GetName().."Thuận lợi thông qua thử thách của Thông cáo có thể lãnh ngộ kỹ năng cấp 90 của bổn môn.")
		return 1;
	end
	Msg2Player("Bạn chưa nhập môn! Không thể lãnh ngộ được kỹ năng cấp 90!")
	Talk(1, "", "Bạn chưa nhập môn! Không thể lãnh ngộ được kỹ năng cấp 90!");
	return 0;
end

-- 检查是否有原占城帮会补偿
function check_castellan_remedy()
	if (GetBit(GetTask(TASKVALUE_BLEND), 3) == 1) then
		return 1;
	end
	return 0;
end

-- 清除有原占城帮会补偿任务变量
function clear_castellan_remedy()
	local value = GetTask(TASKVALUE_BLEND)
	value = SetBit(value, 3, 0)
	SetTask(TASKVALUE_BLEND, value)
end

-- 原占城帮会补偿
function about_castellan_remedy()
	if (check_castellan_remedy() == 1) then
		Say("<#> Do có phát sinh trục trặc nên hệ thống đã xử lý sai quyền hạn của bạn! Chúng tôi kập tức bồi thường! Bạn có muốn nhận bồi thường ngay bây giờ không?",
			2,
			"<#> Ta muốn nhận bồi thường/take_castellan_remedy",
			"<#> Lần sau đến nhận/cancel");
	else
		deny()
	end
end

-- 领取原占城帮会补偿
function take_castellan_remedy()
	Say("<#> Mỗi Bang hội chiếm thành nhận được phần thưởng bồi thường: 60 cái thần bí đại hồng bao (Do bang chủ nhận lấy) và 500000000 lượng (Trực tiếp đưa vào ngân quỹ Bang hội) . Xin hãy xác nhận còn khoảng trống trên hành trang, bạn muốn nhận ngay bây giờ chứ?",
		2,
		"<#> Ta muốn nhận ngay/take_castellan_remedy2",
		"<#> Lần sau đến nhận/cancel")
end

function take_castellan_remedy2()
	if (check_castellan_remedy() == 1) then
		for i = 1, 60 do
			AddItem(6, 1, 402, 0, 0, 0, 0)
		end
		local now = date("%Y-%m-%d %H:%M:%S")
		local name = GetName()
		WriteLog(now .. " Bồi thường cho bang hội đang chiếm thành" .. name .. "nhận được 60 thần bí đại hồng bao")
		Msg2Player("<#> Bạn nhận được 60 cái thần bí đại hồng bao")

		tong, res = GetTong()
		if (res == 1 and tong ~= "") then
			local money = 500000000
			AddTongMoney(tong, money)
			WriteLog(now .. " Bồi thường cho bang hội đang chiếm thành" .. name .. "Bang hội hiện tại" .. tong .. "nhận được 60 thần bí đại hồng bao")
			Msg2Player("<#> Bang hội của bạn nhận được" .. money .. " lượng")
		end
		clear_castellan_remedy()
	end
end

-- 重名玩家更改角色名对话
function about_rename_role()
	local strInfo = "<#> Chào bạn! Vì tên nhân vật của bạn và người chơi khác giống nhau, cho nên hệ thống đã giúp bạn đổi tên, bạn có thể sửa tên nhân vật của bạn trước đây, có thể kiểm tra xem tên đó có dùng được không. Chú ý! Bạn chỉ có 1 cơ hội duy nhất để đổi tên, xin hãy cẩn thận từng bước.";
	local strError= "<#> Xin lỗi! Bạn không thể tiến hành thao tác này. ( Chỉ có thể thay đổi tên Nhân vật, tên Bang hội, tên bang chủ của bang hội chiếm thành) . Xin liên hệ với GM để biết thênm chi tiết";
	func_online_rename_role(strInfo, strError);
end

function rename_role_tranfer()
	local strInfo = "<#>Bạn chỉ có duy nhất 1 cơ hội để đổi tên nhân vật. Có thể xem trước để lựa chọn. Xin xem kỹ các thông tin trước khi quyết định!";
	local strError= "<#> Bạn không thể thực hiện thao tác này! Chỉ người đang chuyển Server mới có thể tiếnh hành. Xin liên hệ với bộ phận phục vụ để biết thêm chi tiết!";
	func_online_rename_role(strInfo, strError);
end

-- 重名帮会更改帮会名
function about_rename_tong()
	if (GetTongMaster() ~= GetName()) then
		Talk(1, "", "<#> Chỉ có bang chủ mới có thể thay đổi tên Bang hội")
	else
		local TongName, res = GetTong()	
		if (res == 1 and TongName ~= "") then	
			local strS = strfind(TongName,"@") or 0	
			if  strS > 0 then
				SetTask(TASKVALUE_BLEND, SetBit(GetTask(TASKVALUE_BLEND),2,1))
			end
			if (check_renametong() == 1) then
				Say("<#> Chào bạn! Vì tên nhân vật của bạn và người chơi khác giống nhau, cho nên hệ thống đã giúp bạn đổi tên, bạn có thể sửa tên nhân vật của bạn trước đây, có thể kiểm tra xem tên đó có dùng được không. Chú ý! Bạn chỉ có 1 cơ hội duy nhất để đổi tên, xin hãy cẩn thận từng bước.",
					3,
					"<#> Kiểm tra tên Bang hội còn sử dụng được không?/query_tongname",
					"<#> Sửa đổi tên Bang hội của mình/change_tongname",
					"<#> Để lần sau ta thay đổi vậy/cancel")
			else
				deny()
			end
		end
	end
end

-- 查询帮会名
function query_tongname()
	AskClientForString("on_query_tongname", "", 1, 8, "<#> Xin nhập tên Bang hội muốn tìm hiểu");
end

function on_query_tongname(new_tong)
	if (check_renametong() == 1) then
		QueryTongName(new_tong)
	end
end

-- 更改帮会名
function change_tongname()
	Say("<#> Các bước cụ thể: Đối thoại với NPC, nhập tên bang hội cần thay đổi vào, bạn sẽ tự động rời mạng. Sau 3 phút đăng nhập lại, nếu tên bang hội đã thay đổi thì được xem đổi tên thành công; nếu chưa thay đổi, mời bạn thực hiện lại các bước trên. Nếu xuất hiện một số hiện tượng lạ xin liên hệ GM giải quyết.", 
		2,
		"<#> Bắt đầu thay đổi tên Bang hội/change_tongname2",
		"<#> Để ta suy nghĩ lại/cancel");
end

function change_tongname2()
	AskClientForString("on_change_tongname", "", 1, 8, "<#> Xin nhập tên Bang hội mới vào");
end

function on_change_tongname(new_tong)
	if (GetTongMaster() ~= GetName()) then
		Talk(1, "", "<#> Chỉ có bang chủ mới có thể thay đổi tên Bang hội")
	elseif (check_renametong() == 1) then
		old_tong, res = GetTong()
		local strS = strfind(new_tong,"@") or 0				
		if (res == 1 and old_tong ~= "") then
			if (old_tong == new_tong) then
				Say("<#> Không thể thay đổi tên Bang hội giống nhau", 1, "<#> Biết rồi!/cancel")
			elseif strS > 0 then
				Say("<#> Không thể thay đổi tên Bang hội có ký tự đặc biệt", 1, "<#> Biết rồi!/cancel")
			else
				RenameTong(old_tong, new_tong)
			end
		end
	end
end

function deny()
	Say("<#> Xin lỗi! Bạn không thể tiến hành thao tác này. ( Chỉ có thể thay đổi tên Nhân vật, tên Bang hội, tên bang chủ của bang hội chiếm thành) . Xin liên hệ với GM để biết thênm chi tiết",
		1,
		"<#> Biết rồi!/cancel")
end
