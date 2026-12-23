IL("SETTING")
IL("LEAGUE")
Include("\\script\\lib\\gb_modulefuncs.lua")

COLOR_BLESS = {
	{"Trắng","color=White"},	--白色
	{"Đỏ","color=Red"},		--红色
	{"Xanh lá cây","color=Green"},	--绿色
	{"Xanh biển","color=Water"},		--蓝色
	{"Màu vàng kim","color=Orange"},	--金Gold
	{"Cam","color=0xff5040"},	--橙色
	{"Màu tím","color=Pink"},		--紫红
	{"Tím đậm","color=Violet"},	--紫
	{"Đỏ sáng","bclr=Red><color=Yellow"},		--亮红色
	{"Xanh sáng","bclr=Blue><color=White"},		--亮蓝色
	{"Đỏ đậm sáng","bclr=Pink><color=Yellow"},	--亮桃红
}

TB_FORBIDWORD = {
	"<item=",
	"<link=",
	"<pic=",
	"<color=",
	"<bclr=",
	"<enter",
}

STSK_OTHERNAME = 1
STST_COLOR = 2
ITEM_GENRE = 6
ITEM_DETAIL = 1
ITEM_PARTI = 1053

function main()
	if (gb_GetModule("Thiệp thông báo chúc mừng màu") == 1) then
		Say("Đây là tấm thiệp màu thể hiện những lời chúc gởi đi. Mời bạn nhập tên người cần chúc, sau đó chọn màu cho nền chữ cần chúc", 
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
	local tbOpp = {}
	for i = 1, getn(COLOR_BLESS) do
		tbOpp[i] = COLOR_BLESS[i][1].."/ColorSelect"
	end
	tbOpp[ getn(tbOpp) + 1 ] = "Hủy bỏ /OnCancel"
	Say("Mời bạn chọn màu chữ chúc phúc:", getn(tbOpp), tbOpp )
end

function ColorSelect(nSel)
	local stcolor = nSel + 1
	SetStringTask(STST_COLOR,COLOR_BLESS[stcolor][2])
	AskClientForString("BlessPlayer", "", 1, 100, "Xin nhập lời chúc phúc vào");
end

function BlessPlayer(szBless)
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

	if (GetStringTask(STSK_OTHERNAME) == nil or GetStringTask(STSK_OTHERNAME) == "" or GetStringTask(STST_COLOR) == nil or GetStringTask(STST_COLOR) == "") then
		return
	end
	if (CalcEquiproomItemCount(ITEM_GENRE,ITEM_DETAIL,ITEM_PARTI,-1) >= 1) then
		ConsumeEquiproomItem(1, ITEM_GENRE, ITEM_DETAIL, ITEM_PARTI, -1)
		local szMsg = ""
		szMsg = "<color=yellow>"..GetName().."<color><#> nói với <color=yellow>"..GetStringTask(STSK_OTHERNAME).."<color><#>:<"..GetStringTask(STST_COLOR)..">"..szBless
		--AddGlobalCountNews(szMsg,2);
		LG_ApplyDoScript(0, "", "", "\\script\\event\\card.lua", "colork_bless_anywhere", szMsg, "", "")
	else
		Say("Không tìm được thẻ! Xin thử lại 1 lần!.", 0)
	end
end

function OnCancel()
end