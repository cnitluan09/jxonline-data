--城市特技图腾NPC
--Edit by 子非鱼℃
--2006-06-20

Include("\\script\\tong\\tong_setting.lua")
-- 同伴系统的支持
IncludeLib("PARTNER");
IncludeLib("ITEM");
Include([[\script\lib\coordinate.lua]]);--支持设定文件访问
LINK_TONG_TOTEMPOLE = "<link=image[0,0]:\\spr\\npcres\\building\\totempole_small.spr>Cột biểu tượng bang: <link>"
LINK_CITY_TOTEMPOLE = "<link=image[0,0]:\\spr\\npcres\\building\\totempole_small.spr>Cột biểu tượng thành thị: <link>"

--城市图腾
function main()
	local _Name, nTongID = GetTongName()
	
	local aryDescribe = {}
	if (nTongID == 0) then
		totempole_dec("Ngươi chưa gia nhập bang, muốn đến đây tham quan sao?")
		return
	end
	
	local nStuntID = tong_GetCityStuntID(nTongID)
	if (SubWorldIdx2ID(SubWorld) ~= TONG_GetTongMap(nTongID)) then
		totempole_dec("Đây không phải là lãnh địa của quý bang, chỉ là đến tham quan thôi.")
		return
	elseif (nStuntID == 0) then
			totempole_dec("Bang hội quí bang chưa mở kỹ năng thành thị, không thể sử dụng Cột biểu tượng. Hãy thông báo đến cấp lãnh đạo bang, tại trang chức năng có thể khai mở kỹ năng thành thị.")
			return
	end
		--执行对应特技
		getglobal(TB_STUNTID_INFO[nStuntID].func)(nTongID, nStuntID)
end



function IsTakeStunt(nTongID,nStuntRight)
	local _Name, nTongID = GetTongName()
	local aryDescribe = {}
	if (nTongID == 0) then
		totempole_dec("Ngươi chưa gia nhập bang, muốn đến đây tham quan sao?")
		return
	end
	local nStuntID = tong_GetCityStuntID(nTongID)
	if (nStuntID == 0) then
		print("Không phải bang chiếm thành!")
		return
	end
	if (SubWorldIdx2ID(SubWorld) ~= TONG_GetTongMap(nTongID)) then
		totempole_dec("Đây không phải là lãnh địa của quý bang, chỉ là đến tham quan thôi.")
		return
	elseif (TONG_GetWeek(nTongID) > TONG_GetTaskValue(nTongID, TONGTSK_STUNT_MAINPERIOD)) then
		totempole_dec("Kỹ năng thành thị đã quá hạn bảo trì, hiện tại không thể nhận. Hãy thử lại thời gian bảo trì hôm nay.")
		return
	end
	
	local nHour = tonumber(GetLocalDate("%H"))
	if (nHour < 20 or nHour > 22) then
		totempole_dec("Thời gian tiếp nhận kỹ năng thành thị là 20:00 đến 22:00, trong khoảng thời gian này hãy đến nhận kỹ năng.")
		return
	end
	
	if (nStuntRight == 1) then
	--管理特技的权限
		local nFigure = TONGM_CheckRight(nTongID, GetName(), 2006)
		if (nFigure == 1) then
			if (TONG_GetTaskValue(nTongID, TONGTSK_CITYST_MEMLIMIT) > 0) then
				return 1
			else
				totempole_dec("Kỹ năng thành thị trong tuần này đã nhận hết rồi, hãy đợi tuần sau mới có thể nhận nữa.")
			end
		else
			totempole_dec("Kỹ năng thành thị này chỉ cho phép cấp lãnh đạo bang tiếp nhận.")
		end
		return
	end
	
	if (GetTask(TASKID_STUNT_LASTWEEK) == TONG_GetTaskValue(nTongID, TONGTSK_STUNT_MAINPERIOD) and GetTask(TASKID_CITYST_TAKED) >= TB_STUNTID_INFO[nStuntID].cntper) then
		totempole_dec("Trong tuần này đã tiếp nhận kỹ năng thành thị rồi, không thể nhận nữa.")
		return
	elseif (GetTask(TASKID_STUNT_LASTWEEK) ~= TONG_GetWeek(nTongID)) then
		SetTask(TASKID_STUNT_TAKED, 0)
	end
	
	if (GetTask(TASKID_CITY_LASTDAY) == TONG_GetDay(nTongID)) then
		totempole_dec("Kỹ năng bang hội mỗi ngày chỉ có thể nhận 1 lần, ngày mai hết đến nhé.")
		return
	end
	
	if (TONG_GetTaskValue(nTongID, TONGTSK_CITYST_MEMLIMIT) <= 0) then
		totempole_dec("Kỹ năng thành thị hôm nayđã tiếp nhận hết rồi, ngày mai hãy đến nhé.")
		return
	end
	
	--个人累积贡献度限制
	--if 个人累积贡献度 < MIN then return end
	return nTongID
end

function OnCancel()
end

--城市特技：黄金令
function stunt_huangjinling(nTongID, nStuntID)

	TB_STUNT_HUANGJINLING = TB_STUNTID_INFO[nStuntID]
	local _, nCityID = tong_GetCityStuntID(nTongID)
	local nlastDay = getRelativeDay(nTongID) - TONG_GetTaskValue(nTongID, TONGTSK_STUNT_MAINPERIOD) + 7
	totempole_dec(
	"<enter>"..GetCityAreaName(nCityID).."Kỹ năng thành thị: "..
	"<enter><color=yellow>    "..TB_STUNT_HUANGJINLING.name.."<color>"..
	"<enter>Quyền tiếp nhận kỹ năng: "..
	"<enter><color=yellow>    "..TB_STUNT_RIGHT_DS[TB_STUNT_HUANGJINLING.right].."<color>"..
	"<enter>Tác dụng của kỹ năng đặc biệt:"..
	"<enter><color=yellow>    "..TB_STUNT_HUANGJINLING.describe.."<color>"..
	"<enter>Thời gian hiệu lực kỹ năng là 7 ngày. Hôm nay vẫn cho phép "..TONG_GetTaskValue(nTongID, TONGTSK_CITYST_MEMLIMIT).." người nữa đến nhận kỹ năng này.", 
	"Tiếp nhận kỹ năng/stunt_huangjinling1",
	"Rời khỏi/OnCancel")
end

function stunt_huangjinling1()
	local nFreeBag = CalcFreeItemCellCount()
	if (nFreeBag < 5) then
		Talk(1,"",format("Hành trang cần <color=yellow>%d<color> ô trống.",5))
		return
	end
	local _, nTongID = GetTongName()
	if (not IsTakeStunt(nTongID, TB_STUNT_HUANGJINLING.right)) then
		return
	end
	if (AddItem(6, 1, 1107, 1, 1, 1) > 0) then
		TONG_ApplyAddTaskValue(nTongID, TONGTSK_CITYST_MEMLIMIT, -1)
		--这两句在这里其实不必要
		SetTask(TASKID_STUNT_LASTWEEK, TONG_GetTaskValue(nTongID, TONGTSK_STUNT_MAINPERIOD))
		SetTask(TASKID_CITY_LASTDAY, getRelativeDay(nTongID))
		SetTask(TASKID_CITYST_TAKED, GetTask(TASKID_CITYST_TAKED) + 1)
		totempole_dec("Nhận được 1 <color=yellow>Hoàng Kim Lệnh!<color>")
		Msg2Tong(nTongID, GetName().."Nhận được 1 Hoàng Kim Lệnh kỹ năng thành thị")
		TONG_ApplyAddEventRecord(nTongID, GetName().."Nhận được 1 Hoàng Kim Lệnh kỹ năng thành thị")
	end
end

--城市特技：灵参力
function stunt_lingshenli(nTongID, nStuntID)
	TB_STUNT_LINGSHENLI = TB_STUNTID_INFO[nStuntID]
	local _, nCityID = tong_GetCityStuntID(nTongID)
	local nlastDay = getRelativeDay(nTongID) - TONG_GetTaskValue(nTongID, TONGTSK_STUNT_MAINPERIOD) + 7
	totempole_dec(
	"<enter>"..GetCityAreaName(nCityID).."Kỹ năng thành thị: "..
	"<enter><color=yellow>    "..TB_STUNT_LINGSHENLI.name.."<color>"..
	"<enter>Quyền tiếp nhận kỹ năng: "..
	"<enter><color=yellow>    "..TB_STUNT_RIGHT_DS[TB_STUNT_LINGSHENLI.right].."<color>"..
	"<enter>Tác dụng của kỹ năng đặc biệt:"..
	"<enter><color=yellow>    "..TB_STUNT_LINGSHENLI.describe.."<color>"..
	"<enter>Thời hạn của kỹ năng này là 7 ngày, trong thời hạn này cho phép tối đa "..TB_STUNT_LINGSHENLI.maxmem.." người tiếp nhận kỹ năng, mỗi ngày một người chỉ nhận được 1 lần. Hôm nay còn cho phép "..TONG_GetTaskValue(nTongID, TONGTSK_CITYST_MEMLIMIT).." người nữa đến nhận kỹ năng này.", 
	"Tiếp nhận kỹ năng/stunt_lingshenli1",
	"Rời khỏi/OnCancel")
	
end

function stunt_lingshenli1()
	local _, nTongID = GetTongName()
	if (not IsTakeStunt(nTongID, TB_STUNT_LINGSHENLI.right)) then
		return
	end
	if (AddItem(6, 1, 1110, 1, 1, 1) > 0) then
		TONG_ApplyAddTaskValue(nTongID, TONGTSK_CITYST_MEMLIMIT, -1)
		SetTask(TASKID_STUNT_LASTWEEK, TONG_GetTaskValue(nTongID, TONGTSK_STUNT_MAINPERIOD))
		SetTask(TASKID_CITY_LASTDAY, getRelativeDay(nTongID))
		SetTask(TASKID_CITYST_TAKED, GetTask(TASKID_CITYST_TAKED) + 1)
		totempole_dec("Nhận được một <color=yellow>Hộp nhân sâm<color>, mở ra lập tức nhận được linh lực của nhân sâm ngàn năm.")
	else
		Msg2Player("Nhận linh sâm lực thất bại!")
	end
end

--112
function stunt_shiweiying(nTongID, nStuntID)
	TB_STUNT_SHIWEIYING = TB_STUNTID_INFO[nStuntID]
	local _, nCityID = tong_GetCityStuntID(nTongID)
	local nlastDay = getRelativeDay(nTongID) - TONG_GetTaskValue(nTongID, TONGTSK_STUNT_MAINPERIOD) + 7
	totempole_dec(	"<enter>"..GetCityAreaName(nCityID).."Kỹ năng thành thị: "..
	"<enter><color=yellow>    "..TB_STUNT_SHIWEIYING.name.."<color>"..
	"<enter>Quyền tiếp nhận kỹ năng: "..
	"<enter><color=yellow>    "..TB_STUNT_RIGHT_DS[TB_STUNT_SHIWEIYING.right].."<color>"..
	"<enter>Tác dụng của kỹ năng đặc biệt:"..
	"<enter><color=yellow>    "..TB_STUNT_SHIWEIYING.describe.."<color>"..
	"<enter>Thời hạn của kỹ năng này là 7 ngày, trong thời hạn này cho phép tối đa "..TB_STUNT_SHIWEIYING.maxmem.." người tiếp nhận kỹ năng, mỗi ngày một người chỉ nhận được 1 lần. Hôm nay còn cho phép "..TONG_GetTaskValue(nTongID, TONGTSK_CITYST_MEMLIMIT).." người nữa đến nhận kỹ năng này.", 
	"Tiếp nhận kỹ năng/stunt_shiweiying1",
	"Rời khỏi/OnCancel")
end

function stunt_shiweiying1()
	local _, nTongID = GetTongName()
	if (not IsTakeStunt(nTongID, TB_STUNT_SHIWEIYING.right)) then
		return
	end
	if (PARTNER_Count() >= 5) then
		totempole_dec("Số lượng bạn đồng hành đã đạt giới hạn, chỉ có xóa bỏ 1 bạn đồng hành mới có thể nhận kỹ năng này. Nhưng xóa bỏ 1 bạn đồng hành rất tàn nhẫn, ngươi hãy suy nghĩ cho kỹ.")
		return
	end
	totempole_dec("Chọn ngũ hành cho bạn đồng hành.",
	"hệ Kim/stunt_shiweiying2",
	"hệ Mộc/stunt_shiweiying2",
	"hệ Thủy/stunt_shiweiying2",
	"hệ Hỏa/stunt_shiweiying2",
	"hệ Thổ /stunt_shiweiying2",
	"Ta muốn suy nghĩ lại/OnCancel"	)
end

TB_SERIES_NAME = {"Kim", "Mộc", "Thủy ", "Hỏa", "Thổ "}
TB_CHARACTOR = {"Dũng Mãnh","Vệ Chủ  ","Lưu Mang ","Nọa Nhược"}
function stunt_shiweiying2(nSel)
	SetTaskTemp(112, nSel)
	totempole_dec("Đã lựa chọn ngũ hành bạn đồng hành là hệ "..TB_SERIES_NAME[nSel+1].." , hãy tiếp tục chọn lựa tính cách.",
	TB_CHARACTOR[1].."/stunt_shiweiying3",
	TB_CHARACTOR[2].."/stunt_shiweiying3",
	TB_CHARACTOR[3].."/stunt_shiweiying3",
	TB_CHARACTOR[4].."/stunt_shiweiying3",
	"Kết thúc đối thoại/OnCancel"	)
end

function stunt_shiweiying3(nSel)
	local _, nTongID = GetTongName()
	if (not IsTakeStunt(nTongID, TB_STUNT_SHIWEIYING.right)) then
		return
	end
	local nseries = GetTaskTemp(112)
	local ncharactor = nSel + 1
	if (nseries == 0) then
		partnerIndex = PARTNER_AddFightPartner(5, 0, ncharactor, random(5,10), random(5,10), random(5,10), random(5,10), random(5,10), random(5,10))
	elseif (nseries == 1) then
		partnerIndex = PARTNER_AddFightPartner(4, 1, ncharactor, random(5,10), random(5,10), random(5,10), random(5,10), random(5,10), random(5,10))
	elseif (nseries == 2) then
		partnerIndex = PARTNER_AddFightPartner(2, 2, ncharactor, random(5,10), random(5,10), random(5,10), random(5,10), random(5,10), random(5,10))
	elseif (nseries == 3) then
		partnerIndex = PARTNER_AddFightPartner(3, 3, ncharactor, random(5,10), random(5,10), random(5,10), random(5,10), random(5,10), random(5,10))
	else
		partnerIndex = PARTNER_AddFightPartner(1, 4, ncharactor, random(5,10), random(5,10), random(5,10), random(5,10), random(5,10), random(5,10))
	end
	if (partnerIndex == -1) then
		totempole_dec("Tiếp nhận bạn đồng hành thất bại, hãy thử lại sao.")
		return
	end
	PARTNER_SetCurPartner(partnerIndex)
	PARTNER_CallOutCurPartner(1)
	local nlevel = random(1,49)
	for i = 1, nlevel do
		PARTNER_AddExp(partnerIndex, 825500)	--50级需要经验
	end
	
	TONG_ApplyAddTaskValue(nTongID, TONGTSK_CITYST_MEMLIMIT, -1)
	SetTask(TASKID_STUNT_LASTWEEK, TONG_GetTaskValue(nTongID, TONGTSK_STUNT_MAINPERIOD))
	SetTask(TASKID_CITY_LASTDAY, getRelativeDay(nTongID))
	SetTask(TASKID_CITYST_TAKED, GetTask(TASKID_CITYST_TAKED) + 1)
	totempole_dec("Nhận được 1 bạn đồng hành hệ <color=yellow>"..TB_SERIES_NAME[nseries+1].."<color>, loại hình <color=yellow>"..TB_CHARACTOR[ncharactor].."<color>.")
end

--陶朱钱袋
function stunt_moneybox(nTongID, nStuntID)
	TB_STUNT_MONEYBOX = TB_STUNTID_INFO[nStuntID]
	local _, nCityID = tong_GetCityStuntID(nTongID)
	local nlastDay = getRelativeDay(nTongID) - TONG_GetTaskValue(nTongID, TONGTSK_STUNT_MAINPERIOD) + 7
	totempole_dec(	"<enter>"..GetCityAreaName(nCityID).."Kỹ năng thành thị: "..
	"<enter><color=yellow>    "..TB_STUNT_MONEYBOX.name.."<color>"..
	"<enter>Quyền tiếp nhận kỹ năng: "..
	"<enter><color=yellow>    "..TB_STUNT_RIGHT_DS[TB_STUNT_MONEYBOX.right].."<color>"..
	"<enter>Tác dụng của kỹ năng đặc biệt:"..
	"<enter><color=yellow>    "..TB_STUNT_MONEYBOX.describe.."<color>"..
	"<enter>Thời hạn của kỹ năng này là 7 ngày, trong thời hạn này cho phép tối đa "..TB_STUNT_MONEYBOX.maxmem.." người tiếp nhận kỹ năng, mỗi ngày một người chỉ nhận được 1 lần. Hôm nay còn cho phép "..TONG_GetTaskValue(nTongID, TONGTSK_CITYST_MEMLIMIT).." người nữa đến nhận kỹ năng này.", 
	"Tiếp nhận kỹ năng/stunt_moneybox1",
	"Rời khỏi/OnCancel")
end

function stunt_moneybox1()
	local _, nTongID = GetTongName()
	if (not IsTakeStunt(nTongID, TB_STUNT_RIGHT_DS.right)) then
		return
	end
	
	local ntime = floor(GetCurServerTime()/60) + 2 * 24 * 60
	SetTask(TASKID_MONEYBOX_LASTTIME, ntime)
	TONG_ApplyAddTaskValue(nTongID, TONGTSK_CITYST_MEMLIMIT, -1)
	SetTask(TASKID_STUNT_LASTWEEK, TONG_GetTaskValue(nTongID, TONGTSK_STUNT_MAINPERIOD))
	SetTask(TASKID_CITY_LASTDAY, getRelativeDay(nTongID))
	SetTask(TASKID_CITYST_TAKED, GetTask(TASKID_CITYST_TAKED) + 1)
	totempole_dec("Bạn nhận được 1 <color=yellow>Đào Chu Tiền<color>, có hiệu quả trong 2 ngày!")

end

--无双杀阵--------------------------------
function stunt_wushuang(nTongID, nStuntID)
	TB_STUNT_WSSZ = TB_STUNTID_INFO[nStuntID]
	local _, nCityID = tong_GetCityStuntID(nTongID)
	local nlastDay = getRelativeDay(nTongID) - TONG_GetTaskValue(nTongID, TONGTSK_STUNT_MAINPERIOD) + 7
	totempole_dec(	"<enter>"..GetCityAreaName(nCityID).."Kỹ năng thành thị: "..
	"<enter><color=yellow>    "..TB_STUNT_WSSZ.name.."<color>"..
	"<enter>Quyền tiếp nhận kỹ năng: "..
	"<enter><color=yellow>    "..TB_STUNT_RIGHT_DS[TB_STUNT_WSSZ.right].."<color>"..
	"<enter>Tác dụng của kỹ năng đặc biệt:"..
	"<enter><color=yellow>    "..TB_STUNT_WSSZ.describe.."<color>"..
	"<enter>Thời hạn kỹ năng này là 7 ngày.", 
	"Tiếp nhận kỹ năng/wsh_getwushuangshazhen",
	"Loại hình Vô song sát trận/wsh_typewushuangshazhen",
	"Rời khỏi/OnCancel")
end

--领取 无双杀阵
function wsh_getwushuangshazhen()
	local nFreeBag = CalcFreeItemCellCount()
	if (nFreeBag < 5) then
		Talk(1,"",format("Hành trang cần <color=yellow>%d<color> ô trống.",5))
		return
	end
	if (GetTaskTemp(193) == 1) then
		return
	end;
	SetTaskTemp(193, 1);
	
	local _, nTongID = GetTongName()
	if (not IsTakeStunt(nTongID, TB_STUNT_WSSZ.right)) then
		SetTaskTemp(193, 0);
		return
	end
	
	TONG_ApplyAddTaskValue(nTongID, TONGTSK_CITYST_MEMLIMIT, -1)
	SetTask(TASKID_STUNT_LASTWEEK, TONG_GetTaskValue(nTongID, TONGTSK_STUNT_MAINPERIOD))
	SetTask(TASKID_CITY_LASTDAY, getRelativeDay(nTongID))
	SetTask(TASKID_CITYST_TAKED, GetTask(TASKID_CITYST_TAKED) + 1)

	local nItem = AddItem(6, 1, 1106, 1, 0, 0, 0); --得到一个 无双杀阵
	
	if (nItem > 0) then
		SetSpecItemParam(nItem, 1, 120);
		SyncItem(nItem)
		totempole_dec("Nhận được <color=yellow>Vo song sát trận<color>.")
		Msg2Player("Nhận thành công 1 <color=yellow>Vô song sát trận<color>.");
		Msg2Tong(nTongID, GetName().."Nhận được kỹ năng thành thị - Vô song sát trận")
		TONG_ApplyAddEventRecord(nTongID, GetName().."Nhận được kỹ năng thành thị - Vô song sát trận")
	end;
	
	SetTaskTemp(193, 0);
end;

function nt_setTask(nTaskID, nTaskValue)
	SetTask(nTaskID, nTaskValue)
	SyncTaskValue(nTaskID) -- 同步到客户端
end

TTK_FACE = {1024, 1025, 1026, 1027, 1028, 1029, 1030, 1031, 1032, 1033};
MAPFILE = [[\settings\item\004\mask.txt]];
function wsh_typewushuangshazhen()
	local nMaskIdx;
	local szMaskName;
	local szContent = "khuôn mẫu vô song sát trận của quý bang hiện tại là: <color=yellow>"; 
	local tab_mask = {};
	
	local _, nTongID = GetTongName()
	local nFigure = TONGM_CheckRight(nTongID, GetName(), RIGHTID_STUNT);
	if (nFigure ~= 1) then
		SetTaskTemp(193, 0);
		totempole_dec("<color=yellow>khuôn mẫu<color> vô song sát trận chỉ có cấp lãnh đạo bang hội mới có thể thay đổi.");
		return
	end
	
	for i = 1, 10 do
		nMaskIdx = TONG_GetTaskValue(nTongID, TTK_FACE[i]);
		if (nMaskIdx > 0) then
			szMaskName = gettabfilestring(MAPFILE, (nMaskIdx + 2), 1);
			tinsert(tab_mask, szMaskName);
		end;
	end;
	
	if (getn(tab_mask) > 0) then
		szContent = szContent..tab_mask[1];
		for i = 2, getn(tab_mask) do
			szContent = szContent..", "..tab_mask[i];
		end;
		szContent = szContent.."<color>.";
	else
		szContent = "Vô song sát trận của quý bang vẫn chưa có khuôn mẫu gì, ";
	end;
	
	Say(szContent.."Ngươi muốn tiến hành thao tác gì?", 3, 
		"Ta muốn thêm vào khuôn mẫu/add_face", 
		"Ta muốn bỏ bớt khuôn mẫu/removeface", 
		"Rời khỏi/OnCancel");
end;

function add_face()
	local nFaceCount = getfacecount();
	if (nFaceCount >= 10) then
		Say("Bạn đã lựa chọn 10 khuôn mẫu, nếu muốn thêm khuôn mẫu mới cần phải bỏ bớt 1 khuôn mẫu, có muốn tiếp tục không?", 2, "Ta muốn thêm vào khuôn mẫu mới./removeface", "Để ta suy nghĩ lại/no")
		return
	end;
	
	--写一个放入界面
	GiveItemUI("Hãy đưa vào 1 mặt nạ", "Đã đưa vào 1 mặt nạ, sau khi Vô song sát trận phát huy tác dụng sẽ biến thành hình dáng mong muốn?", "add_ui_confirm", "no");
end;

function add_ui_confirm(nCount)
	if (nCount ~= 1) then
		Say("Số lượng vật phẩm bỏ vào không đúng.", 0);
		return
	end;
	
	local nItemIdx = GetGiveItemUnit(1);
	nItemGenre, nDetailType, nParticualrType = GetItemProp(nItemIdx);
	
	if (nItemGenre ~= 0 or nDetailType ~= 11) then
		Say("Vật phẩm bỏ vào không phải là mặt nạ.", 0);
		return
	end;
	
	if (nParticualrType == 366) then
		Say("<color=yellow>Mặt nạ ngụy trang<color> không thể làm khuôn mẫu Vô song sát trận.", 0);
		return
	end;
	
	if (itemcheck(nParticualrType) == 0) then
		Say("khuôn mẫu mặt nạ này đã có rồi.", 0);
		return
	end;
	
	addoneface(nParticualrType); --增加一个外形
	Msg2Player("Bạn đã thêm vào khuôn mẫu Vô song sát trận cho bang hội.");
end;

function itemcheck(nParticualrType)
	_, nTaskID = GetTongName();
	for i = 1, 10 do
		if (TONG_GetTaskValue(nTaskID, TTK_FACE[i]) == nParticualrType) then
			return 0;
		end;
	end;
	return 1;
end;

function removeface()
	local tab_sel = {};
	_, nTongID = GetTongName();
	for i = 1, 10 do
		nMaskIdx = TONG_GetTaskValue(nTongID, TTK_FACE[i]);
		if (nMaskIdx > 0) then
			szMaskName = gettabfilestring(MAPFILE, (nMaskIdx + 2), 1);
			tinsert(tab_sel, "Hủy bỏ"..szMaskName.."Tạo khuôn/#deloneface("..i..")");
		end;
	end;
	tinsert(tab_sel, "Để ta suy nghĩ kỹ lại xem/OnCancel");
	if (getn(tab_sel) <= 0) then
		Say("Chưa chọn khuôn mẫu Vô song sát trận nào.", 0);
		return
	end;
	Say("Muốn hủy bỏ khuôn mẫu nào?", getn(tab_sel), tab_sel);
end;

function getfacecount()
	_, nTaskID = GetTongName();
	local nCount = 0;
	for i = 1, 10 do
		if (TONG_GetTaskValue(nTaskID, TTK_FACE[i]) ~= 0) then
			nCount = nCount + 1;
		end;
	end;
	return nCount;
end;

function addoneface(nValue)
	_, nTaskID = GetTongName();
	for i = 1, 10 do
		if (TONG_GetTaskValue(nTaskID, TTK_FACE[i]) == 0) then
			TONG_ApplySetTaskValue(nTaskID, TTK_FACE[i], nValue);
			return
		end;
	end;
end;

function deloneface(nIdx)
	_, nTaskID = GetTongName();
	if (nIdx < 1 or nIdx > 10) then
		return
	end;
	TONG_ApplySetTaskValue(nTaskID, TTK_FACE[nIdx], 0);
	Msg2Player("Hủy bỏ 1 khuôn mẫu Vô song sát trận của bang hội.");
end;
-------------------------------------------------------------
--锻武魂-----
REPAREATT = 40; --每次增加多少耐久度
function stunt_duanwuhun(nTongID, nStuntID)
	TB_STUNT_DWH = TB_STUNTID_INFO[nStuntID]
	local _, nCityID = tong_GetCityStuntID(nTongID)
	local nlastDay = getRelativeDay(nTongID) - TONG_GetTaskValue(nTongID, TONGTSK_STUNT_MAINPERIOD) + 7
	totempole_dec(	"<enter>"..GetCityAreaName(nCityID).."Kỹ năng thành thị: "..
	"<enter><color=yellow>    "..TB_STUNT_DWH.name.."<color>"..
	"<enter>Quyền tiếp nhận kỹ năng: "..
	"<enter><color=yellow>    "..TB_STUNT_RIGHT_DS[TB_STUNT_DWH.right].."<color>"..
	"<enter>Tác dụng của kỹ năng đặc biệt:"..
	"<enter><color=yellow>    "..TB_STUNT_DWH.describe.."<color>"..
	"<enter>Thời hạn của kỹ năng này là 7 ngày, trong thời hạn này cho phép tối đa "..TB_STUNT_DWH.maxmem.." người tiếp nhận kỹ năng, mỗi ngày một người chỉ nhận được 1 lần. Hôm nay còn cho phép "..TONG_GetTaskValue(nTongID, TONGTSK_CITYST_MEMLIMIT).." người nữa đến nhận kỹ năng này.", 
		"Đúng vậy, dùng Luyện võ hồn để gia cố vũ khí./dwh_Enhance", 
		"Sau này hãy nói!/OnCancel");
end

function dwh_Enhance()
	TRepair("EnhanceRepair( %d )");
end;

--进行强化武器
function EnhanceRepair(nItemIdx)
	
	local nQuality = GetItemQuality(nItemIdx)
	
	if nQuality == 4 then
		Talk(1, "", "Trang bị này không thể cường hóa.")
	end
	local nDur = GetCurDurability(nItemIdx);
	local nRepairDur = nDur + REPAREATT;
	if (nRepairDur > 255) then
		nRepairDur = 255;
	end;
	
	totempole_dec("<#>Sửa gia cố trang bị này có thể nâng cao độ bền, mỗi lần tăng thêm <color=yellow>"..REPAREATT.."<color> điểm, độ bền cao nhất là <color=yellow>"..(255).."<color> điểm, độ bền hiện tại của trang bị là <color=yellow>"..nDur.."<color>, sau khi gia cố độ bền sẽ là <color=yellow>"..nRepairDur.."<color>, ngươi muốn sửa chữa không?",
		"Sửa chữa/#Enhance_Repair("..nItemIdx..", "..nRepairDur..")", 
		"Không cần đâu/cancel")
end

function Enhance_Repair(nItemIdx, nRepairDur)
	local _, nTongID = GetTongName()
	if (not IsTakeStunt(nTongID, TB_STUNT_DWH.right)) then
		return
	end
	local nQuality = GetItemQuality(nItemIdx)
	
	if nQuality == 4 then
		Talk(1, "", "Trang bị này không thể cường hóa.")
	end

	if (nItemIdx > 0) then
		TONG_ApplyAddTaskValue(nTongID, TONGTSK_CITYST_MEMLIMIT, -1)
		SetTask(TASKID_STUNT_LASTWEEK, TONG_GetTaskValue(nTongID, TONGTSK_STUNT_MAINPERIOD))
		SetTask(TASKID_CITY_LASTDAY, getRelativeDay(nTongID))
		SetTask(TASKID_CITYST_TAKED, GetTask(TASKID_CITYST_TAKED) + 1)
		
		EH_SetCurDurability(nItemIdx, nRepairDur);
		Msg2Player("Trang bị đã được gia cố.");
	end;
end

function stunt_fenghuang(nTongID, nStuntID)
	TB_STUNT_FHY = TB_STUNTID_INFO[nStuntID]
	local _, nCityID = tong_GetCityStuntID(nTongID)
	local nlastDay = getRelativeDay(nTongID) - TONG_GetTaskValue(nTongID, TONGTSK_STUNT_MAINPERIOD) + 7
	totempole_dec(	"<enter>"..GetCityAreaName(nCityID).."Kỹ năng thành thị: "..
	"<enter><color=yellow>    "..TB_STUNT_FHY.name.."<color>"..
	"<enter>Quyền tiếp nhận kỹ năng: "..
	"<enter><color=yellow>    "..TB_STUNT_RIGHT_DS[TB_STUNT_FHY.right].."<color>"..
	"<enter>Tác dụng của kỹ năng đặc biệt:"..
	"<enter><color=yellow>    "..TB_STUNT_FHY.describe.."<color>"..
	"<enter>Thời hạn của kỹ năng này là 7 ngày, trong thời hạn này cho phép tối đa "..TB_STUNT_FHY.maxmem.." người tiếp nhận kỹ năng, mỗi ngày một người chỉ nhận được 1 lần. Hôm nay còn cho phép "..TONG_GetTaskValue(nTongID, TONGTSK_CITYST_MEMLIMIT).." người nữa đến nhận kỹ năng này.", 
		"Đúng vậy, ta muốn nhận Phụng Hoàng ấn/fhy_getfenghuangyin", 
		"Sau này hãy nói!/OnCancel");
end

function fhy_getfenghuangyin()
	local nFreeBag = CalcFreeItemCellCount()
	if (nFreeBag < 5) then
		Talk(1,"",format("Hành trang cần <color=yellow>%d<color> ô trống.",5))
		return
	end
	if (GetTaskTemp(193) == 1) then
		return
	end;
	SetTaskTemp(193, 1);
	
	local _, nTongID = GetTongName()
	if (not IsTakeStunt(nTongID, TB_STUNT_FHY.right)) then
		SetTaskTemp(193, 0);
		return
	end
	
	TONG_ApplyAddTaskValue(nTongID, TONGTSK_CITYST_MEMLIMIT, -1)
	SetTask(TASKID_STUNT_LASTWEEK, TONG_GetTaskValue(nTongID, TONGTSK_STUNT_MAINPERIOD))
	SetTask(TASKID_CITY_LASTDAY, getRelativeDay(nTongID))
	SetTask(TASKID_CITYST_TAKED, GetTask(TASKID_CITYST_TAKED) + 1)

	AddItem(6, 1, 1105, 1, 0, 0, 0);
	totempole_dec("Bạn nhận được 1 <color=yellow>Phụng Hoàng ấn<color>.")
	Msg2Player("Nhận thành công 1<color=yellow>Phụng Hoàng ấn<color>.");
	
	SetTaskTemp(193, 0);
end;

function totempole_dec(szMsg, ...)
	if (szMsg == nil) then
		return
	end	
		
	szMsg = LINK_CITY_TOTEMPOLE..szMsg
	if (getn(arg) == 0) then
		Describe(szMsg, 1, "Kết thúc đối thoại/OnCancel")
	else
		Describe(szMsg, getn(arg), arg)
	end
end

function stunt_wushenbless(nTongID, nStuntID)
	TB_STUNT_WUSHENBLESS = TB_STUNTID_INFO[nStuntID]
	local _, nCityID = tong_GetCityStuntID(nTongID)
	local nlastDay = getRelativeDay(nTongID) - TONG_GetTaskValue(nTongID, TONGTSK_STUNT_MAINPERIOD) + 7
	totempole_dec(	"<enter>"..GetCityAreaName(nCityID).."Kỹ năng thành thị: "..
	"<enter><color=yellow>    "..TB_STUNT_WUSHENBLESS.name.."<color>"..
	"<enter>Quyền tiếp nhận kỹ năng: "..
	"<enter><color=yellow>    "..TB_STUNT_RIGHT_DS[TB_STUNT_WUSHENBLESS.right].."<color>"..
	"<enter>Tác dụng của kỹ năng đặc biệt:"..
	"<enter><color=yellow>    "..TB_STUNT_WUSHENBLESS.describe.."<color>"..
	"<enter>Thời hạn của kỹ năng này là 7 ngày, trong thời hạn này cho phép tối đa "..TB_STUNT_WUSHENBLESS.maxmem.." người tiếp nhận kỹ năng, mỗi ngày một người chỉ nhận được 1 lần. Hôm nay còn cho phép "..TONG_GetTaskValue(nTongID, TONGTSK_CITYST_MEMLIMIT).." người nữa đến nhận kỹ năng này.", 
	"Tiếp nhận kỹ năng/stunt_wushenbless1",
	"Rời khỏi/OnCancel")
end;

function stunt_wushenbless1()
	local nFreeBag = CalcFreeItemCellCount()
	if (nFreeBag < 5) then
		Talk(1,"",format("Hành trang cần <color=yellow>%d<color> ô trống.",5))
		return
	end
	local _, nTongID = GetTongName()
	if (not IsTakeStunt(nTongID, TB_STUNT_WUSHENBLESS.right)) then
		return
	end
	local nItemIdx = AddItem(6, 1, 1264, 1, 1, 1);
	if (nItemIdx > 0) then
		local nlasttime = getExpiredTime2DayEnd() * 60;
		local nlastday = 7 - tonumber(GetLocalDate("%w"));
		if (nlastday == 7) then
			nlastday = 0;
		end;
		local ntime = GetCurServerTime() + nlasttime + nlastday * 24 * 60 * 60;
		
		SetSpecItemParam(nItemIdx, 1, ntime);
		SetSpecItemParam(nItemIdx, 2, tonumber(FormatTime2String("%y",ntime)));
		SetSpecItemParam(nItemIdx, 3, tonumber(FormatTime2String("%m",ntime)));
		SetSpecItemParam(nItemIdx, 4, tonumber(FormatTime2String("%d",ntime)));
		SyncItem(nItemIdx);
		TONG_ApplyAddTaskValue(nTongID, TONGTSK_CITYST_MEMLIMIT, -1)
		SetTask(TASKID_STUNT_LASTWEEK, TONG_GetTaskValue(nTongID, TONGTSK_STUNT_MAINPERIOD))
		SetTask(TASKID_CITY_LASTDAY, getRelativeDay(nTongID))
		SetTask(TASKID_CITYST_TAKED, GetTask(TASKID_CITYST_TAKED) + 1)
		totempole_dec("Nhận được <color=yellow>Võ Thần Tứ Phúc<color>, sau khi sử dụng sẽ nhận được 2 giờ nhân đôi điểm cống hiến (chỉ với hoạt động Tống Kim, nhiệm vụ tín sứ, thử thách thời gian, võ lâm liên đấu, Dã Tẩu, đêm Huy Hoàng).")
	else
		Msg2Player("Nhận Võ thần tứ phúc thất bại!")
	end
end;

-------获得到本日24时的时间差，单位：分
function getExpiredTime2DayEnd()
	local nNowHour = tonumber(GetLocalDate("%H"));
	local nNowMin = tonumber(GetLocalDate("%M"));
	
	return (24 - nNowHour - 1) * 60 + (60 - nNowMin);
end;