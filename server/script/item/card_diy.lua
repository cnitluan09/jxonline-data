-- Created by firefox
-- 如意卡
-- 可以自己编辑祝福
IL("SETTING")
IL("LEAGUE");
Include("\\script\\lib\\gb_modulefuncs.lua")

ITEM_GENRE=6
ITEM_DETAIL=1
ITEM_PARTI=1016
STSK_OTHERNAME = 3
TB_FORBIDWORD = {
	"<item=",
	"<link=",
	"<pic=",
	"<color=",
	"<bclr=",
	"<enter",
}
function main(nIndex)
	if (gb_GetModule("Thiệp thông báo chúc mừng màu") == 1) then
		Say("Đây là 1 Như ý Thiếp. Trước tiên hãy nhập đối tượng cần chúc phúc rồi sau đó mới nhập nội dung cần chúc.", 
			2, 
			"Bắt đầu chúc phúc/want2bless",
			"Lát nữa mới gởi/OnCancel")
	end
	return 1
end

function want2bless(nIndex)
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
	AskClientForString("BlessPlayer", "", 1, 100, "Xin nhập lời chúc phúc vào");
end

function BlessPlayer(szBless)
	if (ST_CheckTextFilter(szBless) ~= 1) then
		Say("Xin lỗi! Tên bạn nhập vào có chữ không hợp lệ, hãy thử lại lần nữa!", 0)
		return
	end
	for i = 1, getn(TB_FORBIDWORD) do
		local bp = strfind(szBless, TB_FORBIDWORD[i])
		if (bp ~= nil) then
			Say("Xin lỗi! Tên bạn nhập vào có chữ không hợp lệ, hãy thử lại lần nữa!", 0)
			return
		end
	end
	if (CalcEquiproomItemCount(ITEM_GENRE,ITEM_DETAIL,ITEM_PARTI,-1) >= 1) then
		ConsumeEquiproomItem(1, ITEM_GENRE, ITEM_DETAIL, ITEM_PARTI, -1)
		local szMsg
		szMsg = GetName().."<#> nói với "..GetStringTask(STSK_OTHERNAME).."<#> "..szBless
		AddGlobalCountNews(szMsg,3);
	else
		Msg2Player("Không tìm được thẻ! Xin thử lại 1 lần!.")
	end
end

