IL("LEAGUE");
Include("\\script\\lib\\gb_modulefuncs.lua")
ITEM_GENRE = 6
ITEM_DETAIL = 1
ITEM_PARTI = 2621
function main()
	if (gb_GetModule("Phúc duyên pháo hoa") == 1) then
		Say("Tấm Thiệp Chúc Mừng này có thể rơi tuyết hoa xung quanh người bạn muốn chúc phúc.", 2, "Bắt đầu chúc phúc/want2fireworks", "Hủy bỏ /OnCancel")
	end
	return 1
end

function OnCancel()
end

function want2fireworks()
	AskClientForString("PlayerSelect", "", 1, 16, "Xin nhập tên đối phương");
end

function PlayerSelect(rolename)
	QueryWiseManForSB("BlessPlayerOnline", "BlessPlayerOffline", 1000, rolename);
end

function BlessPlayerOffline(TargetName)
	Say("Xin lỗi! "..TargetName.."Hiện tại không có trên mạng.",0)
end;

function BlessPlayerOnline(TargetName, MoneyToPay, LifeMax, ManaMax, PKValue, PlayerLevel, MapName, nPosX, nPosY, nSex, nWorldRank, nSubWorldID, nFightMode, bTargetProtect)
	if (CalcEquiproomItemCount(ITEM_GENRE,ITEM_DETAIL,ITEM_PARTI,-1) >= 1) then
		ConsumeEquiproomItem(1, ITEM_GENRE, ITEM_DETAIL, ITEM_PARTI, -1)
		local nposx = nPosX * 32
		local nposy = nPosY * 32
		local szParam = TargetName.." "..nSubWorldID.." "..nPosX.." "..nPosY.." "..GetName()
		LG_ApplyDoScript(0, "", "", "\\script\\event\\card.lua", "xuehua_bless_anywhere", szParam, "", "")
		Msg2Player("Lời chúc phúc của bạn đã gởi đi thành công!")
	else
		Say("Không tìm được thẻ! Xin thử lại 1 lần!.", 0)
	end
end

