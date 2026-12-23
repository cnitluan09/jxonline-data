--情人节礼盒
--2006年2月14日~2006年2月21日 50级及以上 冲值玩家可以获得
--侠士只能给侠女赠送“情浓玫瑰花”
--侠女只能给侠士赠送“心意巧克力”
--以变量来计
--并滚动公告祝福语
IL("SETTING")
IL("LEAGUE")
Include("\\script\\lib\\gb_modulefuncs.lua")

ITEM_GENRE = 6
ITEM_DETAIL = 1
ITEM_PARTI = 1058
STSK_OTHERNAME = 4
TEMPSK_MAPID = 192
TB_FORBIDWORD = {
	"<item=",
	"<link=",
	"<pic=",
	"<color=",
	"<bclr=",
	"<enter",
}

Bless=
{
	"<#> Mộng như gió xuân, làn gió qua đi không để lại dấu vết, chỉ vì nỗi nhớ trong lòng, xin gởi một lời chúc phúc nồng nàn.",
	"<#> Dù tương lai có thế nào đi nữa tôi cũng sẽ yêu nàng cho đến hơi thở cuối cùng.",
	"<#> Ngày rảnh rỗi có bạn đến hàn huyên, dù cuộc sống có thế nào tôi cũng đều thích.",
	"<#> Con đường tôi đi có bạn đồng hành dù chông gai tôi cũng cam lòng.",
	"<#> Kết duyên thành phu thê, mãi bên nhau trọn đời.  ",
	"<#> Chúc lễ tình nhân vui vẻ! Cầu mong những điều tốt lành nhất sẽ đến với bạn!!",
	--"<#>让云捎去满心的祝福，点缀你甜蜜的梦，愿你拥有一个幸福快乐的新年！",
}

function main()
if (gb_GetModule("Lễ vật tình nhân") == 1) then
	if (GetSex() == 0) then	--男
		Say("<#>  Sử dụng 'Lễ vật tình nhân' có thể tặng cho <color=yellow>'người ấy'<color> một đóa <color=yellow>'Hoa hồng tình ý'<color> đồng thời nói lên lời chúc phúc của bạn.", 2, "<#> Tặng hoa hồng/want2present", "<#> Hủy bỏ /OnCancel")
	elseif (GetSex() == 1) then	--Ů
		Say("<#>  Sử dụng 'Lễ vật tình nhân' có thể tặng cho <color=yellow>'người ấy'<color> một miếng <color=yellow>'Sô cô la tình yêu'<color> đồng thời nói lên lời chúc phúc của bạn.", 2, "<#> Tặng Sô cô la/want2present", "<#> Hủy bỏ /OnCancel")
	end
end
	return 1
end

function want2present()
	AskClientForString("PlayerSelect", "", 1, 16, "Xin nhập tên đối phương");
end

function PlayerSelect(rolename)
	if (ST_CheckTextFilter(rolename) ~= 1) then
		Say("Xin lỗi! Tên bạn nhập vào có chữ không hợp lệ, hãy thử lại lần nữa!", 0)
		return
	end
	
	for i = 1, getn(TB_FORBIDWORD) do
		local bp = strfind(rolename, TB_FORBIDWORD[i])
		if (bp ~= nil) then
			Say("Xin lỗi! Tên bạn nhập vào có chữ không hợp lệ, hãy thử lại lần nữa!", 0)
			return
		end
	end
	
	SetStringTask(STSK_OTHERNAME,rolename)
	QueryWiseManForSB("BlessPlayerOnline", "BlessPlayerOffline", 1000, rolename);
end

function BlessPlayerOnline(TargetName, MoneyToPay, LifeMax, ManaMax, PKValue, PlayerLevel, MapName, nPosX, nPosY, nSex, nWorldRank, nSubWorldID, nFightMode, bTargetProtect)
	if (nSex == GetSex()) then
		if (nSex == 0) then
			Say("<#> 'Hoa hồng tình ý' chỉ có thể tặng cho hiệp nữ thôi!", 0)
		elseif (nSex == 1) then
			Say("<#> 'Sô cô la tình yêu' chỉ có thể tặng cho tráng sĩ thôi!", 0)
		end
		return
	end
	SetTaskTemp(TEMPSK_MAPID, nSubWorldID)
	Say("<#> Xin nhập lời chúc phúc của bạn vào hoặc chọn những lời chúc phúc có sẵn:", 3, "Nhập lời chúc phúc vào/inputmsg", "Chọn lời chúc phúc có sẵn/selectmsg", "Hủy bỏ /OnCancel")
end

function inputmsg()
	AskClientForString("BlessPlayer", "", 1, 100, "Xin nhập lời chúc phúc vào");
end

function selectmsg()
	local tbOpp = {}
	for  i = 1, getn(Bless) do
		tbOpp[i] = Bless[i].."/BlessPlayer"
	end
	tbOpp[getn(tbOpp) + 1] = "Hủy bỏ /OnCancel"
	Say("<#> Hãy chọn câu chúc:", getn(tbOpp), tbOpp)
end

function BlessPlayer(szBless)
	if (type(szBless) == "number") then
		szBless = Bless[szBless + 1]
	end
	if (ST_CheckTextFilter(szBless) ~= 1) then
		Say("Xin lỗi! Lời chúc phúc của bạn có chữ không hợp lệ, hãy thử lại lần nữa!", 0)
		return
	end
	
	for i = 1, getn(TB_FORBIDWORD) do
		local bp = strfind(szBless, TB_FORBIDWORD[i])
		if (bp ~= nil) then
			Say("Xin lỗi! Tên bạn nhập vào có chữ không hợp lệ, hãy thử lại lần nữa!", 0)
			return
		end
	end
	if (GetStringTask(STSK_OTHERNAME) == nil or GetStringTask(STSK_OTHERNAME) == "" or GetTaskTemp(TEMPSK_MAPID) == 0) then
		return
	end
	
	if (CalcEquiproomItemCount(ITEM_GENRE,ITEM_DETAIL,ITEM_PARTI,-1) >= 1) then
		ConsumeEquiproomItem(1, ITEM_GENRE, ITEM_DETAIL, ITEM_PARTI, -1)
		local szMsg = ""
		szMsg = GetName().." <#> nói "..GetStringTask(STSK_OTHERNAME).." <#> rằng:"..szBless
		AddGlobalNews(szMsg)
		local szParam = GetStringTask(STSK_OTHERNAME).." "..GetTaskTemp(TEMPSK_MAPID).." "..GetName()
		LG_ApplyDoScript(0, "", "", "\\script\\event\\card.lua", "valentine_bless_anywhere", szParam, "", "")
	else
		Say("<#> Không tìm ra lễ vật tình nhân, xin hãy thử lại.", 0)
	end
end

function BlessPlayerOffline(TargetName)
	Say("<#> Xin lỗi! "..TargetName.."Hiện tại cô ấy (anh ấy) không có trên mạng.",0)
end

function OnCancel()
end