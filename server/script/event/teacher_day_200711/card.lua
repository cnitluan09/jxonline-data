--情人节礼盒
--并滚动公告祝福语
IL("SETTING")
TEMPSK_ITEM_PID = 192
TB_FORBIDWORD = {
	"<item=",
	"<link=",
	"<pic=",
	"<color=",
	"<bclr=",
	"<enter",
}
tbTeacherDay200711CardBless = 
{
	[1588] = {szName = "Thiệp chúc sư phụ", GreetingWord = "Dùng để gửi lời chúc đến sư phụ", szBless = "<color=green>%s<color>  chúc sư phụ <color=green>%s<color> tiền tài như nước, lên cấp vèo vèo."},
	[1589] = {szName = "Thiệp chúc đệ tử", GreetingWord = "Dùng để gửi lời chúc đến đệ tử", szBless = "<color=green>%s<color> chúc đệ tử <color=green>%s<color> học nghệ tinh thông, rạng danh môn phái."},
	[1590] = {szName = "Thiệp chúc hảo hữu", GreetingWord = "Dùng để gửi lời chúc đến hảo hữu", szBless = "<color=green>%s<color> chúc hảo hữu <color=green>%s<color> công thành danh toại, rương đầy nguyên bảo."},
	[1591] = {szName = "Thiệp chúc cừu nhân", GreetingWord = "Dùng để gửi lời chúc đến cừu nhân", szBless = "<color=green>%s<color> chúc cừu nhân <color=green>%s<color> bán thân bất toại, toàn thân bất động."},
	[1592] = {szName = "Thiệp chúc bang hội", GreetingWord = "Dùng để gửi lời chúc đến bang hội", szBless = "<color=green>%s<color> chúc bang hội <color=green>%s<color> trăm trận trăm thắng, may mắn Hoàng Kim."},
	[1593] = {szName = "Thiệp chúc giáo chủ", GreetingWord = "Dùng để gửi lời chúc đến giáo chủ", szBless = "<color=green>%s<color> chúc giáo chủ <color=green>%s<color> võ công cái thế, nhất thống thiên hạ."},
	[1594] = {szName = "Thiệp chúc sư muội", GreetingWord = "Dùng để gửi lời chúc đến sư muội", szBless = "<color=green>%s<color> chúc sư muội <color=green>%s<color> xinh xắn dễ thương, sớm ngày xuất giá."},
	[1595] = {szName = "Thiệp chúc bang chủ", GreetingWord = "Dùng để gửi lời chúc đến bang chủ", szBless = "<color=green>%s<color> chúc bang chủ <color=green>%s<color> thần công hộ thể, thiên hạ vô đối."},
	[1596] = {szName = "Thiệp chúc sư đệ", GreetingWord = "Dùng để gửi lời chúc đến sư đệ", szBless = "<color=green>%s<color> chúc sư đệ <color=green>%s<color> thông minh lanh lợi, sớm ngày thành thân."},
	[1597] = {szName = "Thiệp chúc sư huynh", GreetingWord = "Dùng để gửi lời chúc đến sư huynh", szBless = "<color=green>%s<color> chúc sư huynh <color=green>%s<color> học được thần công, hành hiệp trượng nghĩa."},
}

function TeacherDay200711_card_main(nParti)
	SetTaskTemp(TEMPSK_ITEM_PID, nParti);
	Say(tbTeacherDay200711CardBless[nParti].GreetingWord, 2,"Gửi tặng/TeacherDay200711_card_want2present", "Hủy bỏ /TeacherDay200711_card_OnCancel");
	return 1
end

function TeacherDay200711_card_want2present()
	AskClientForString("TeacherDay200711_card_PlayerSelect", "", 1, 16, "Xin nhập tên đối phương");
end

function TeacherDay200711_card_PlayerSelect(szRoleName)
	if (ST_CheckTextFilter(szRoleName) ~= 1) then
		Say("Xin lỗi! Tên bạn nhập vào có chữ không hợp lệ, hãy thử lại lần nữa!", 0)
		return
	end
	
	for i = 1, getn(TB_FORBIDWORD) do
		local bp = strfind(szRoleName, TB_FORBIDWORD[i])
		if (bp ~= nil) then
			Say("Xin lỗi! Tên bạn nhập vào có chữ không hợp lệ, hãy thử lại lần nữa!", 0)
			return
		end
	end
	local nParti = GetTaskTemp(TEMPSK_ITEM_PID)
	if (nParti == 0) then
		return
	end
	SetTaskTemp(TEMPSK_ITEM_PID,0)
	local szBless = format(tbTeacherDay200711CardBless[nParti].szBless,GetName(),szRoleName);	
	if (CalcEquiproomItemCount(6, 1, nParti, -1) >= 1) then
		ConsumeEquiproomItem(1, 6, 1, nParti, -1);
		AddGlobalNews(szBless,1);
		SetTask(TSK_TeacherDay200711_CardUseTime,GetCurServerTime());
	else
		Say(format("Tìm không thấy %s, hãy thử lại!",tbTeacherDay200711CardBless[nParti].szName), 0)
	end
end

function TeacherDay200711_card_BlessPlayerOnline(szBless)
	
end

function TeacherDay200711_card_OnCancel()
	SetTaskTemp(TEMPSK_ITEM_PID,0)
end