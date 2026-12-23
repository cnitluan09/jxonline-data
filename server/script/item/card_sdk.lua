-- Created by tsh 2004-12-09
-- 圣诞卡
-- 获得随机六张卡

szTitle="<#> Hãy chọn câu chúc:"
Bless=
{
	"<#> Giáng Sinh đã đến, lòng tôi rạo rực muốn nói với bạn 'Chúc Giáng Sinh vui vẻ'.",
	"<#> Tuyết trắng xóa, tiếng chuông ngân vang, đêm bình an đã đến rồi 'Chúc Giáng Sinh vui vẻ'.",
	"<#> Đêm nay đẹp làm sao! Cầu chúc điều an lành hạnh phúc luôn đến với bạn trong đêm Giáng Sinh.",
	"<#> Làn gió ấm áp mang những lời chúc phúc tốt đẹp nhất đến với bạn 'Chúc Giáng Sinh vui vẻ'.",
	"<#> Giây phút này đây, tâm trạng tôi như muốn nói ngàn lời chúc phúc đến với bạn 'Chúc Giáng Sinh vui vẻ'.",
}

ITEM_TASK_TEMP=22
UNIQUE_USE_TASK_TEMP=20
--保证一个祝福没出来前不能使用第二个。

ITEM_GENRE=6
ITEM_DETAIL=1
ITEM_PARTI=139

FuncBless={}

function main(sel)
	if (GetTaskTemp(UNIQUE_USE_TASK_TEMP) > 0) then
		Msg2Player("Bạn hiện đang phát câu chúc! Xin vui lòng đợi một lát!");
		return 1
	end
	SetTaskTemp(UNIQUE_USE_TASK_TEMP, 1);

	local nSelectCount = getn(Bless);
	for i=1, nSelectCount do
		FuncBless[i] = Bless[i].."/PlayerSelect"
	end

	nSelectCount = nSelectCount + 1;
	FuncBless[nSelectCount] = "Hủy bỏ /QueryWiseManCancel"

	Say(szTitle, getn(Bless), FuncBless);
	SetTaskTemp(ITEM_TASK_TEMP,sel);
--先不删除玩家的卡片，在实际发送了祝福时再删（临时记录下来装备编号）
	return 1;

end

function PlayerSelect(nSelect)
	QueryWiseMan("BlessPlayerOnline", "BlessPlayerOffline", nSelect);
end

function BlessPlayerOnline(TargetName, nSelect, LifeMax, ManaMax, PKValue, PlayerLevel, MapName, nPosX, nPosY, nSex, nWorldRank)
	local ItemIdx
	ItemIdx = GetTaskTemp(ITEM_TASK_TEMP);
	local ItemGenre
	local DetailType
	local ParticularType
	local Level
	local Series
	local Luck
	ItemGenre,DetailType,ParticularType,Level,Series,Luck = GetItemProp(ItemIdx)
	if (ItemIdx > 0 and ItemGenre == ITEM_GENRE and DetailType == ITEM_DETAIL and ParticularType == ITEM_PARTI) then
		if (RemoveItemByIndex(ItemIdx) == 1) then
			local szMsg
			szMsg = GetName().."<#> nói với "..TargetName.."<#> "..Bless[nSelect + 1]
			AddGlobalCountNews(szMsg,1);
		else
			Msg2Player("Không tìm được thẻ! Xin thử lại 1 lần!.")
		end
	else
		Msg2Player("Sử dụng thẻ thất bại, xin thử lại 1 lần.")
	end
	SetTaskTemp(ITEM_TASK_TEMP,0)
	SetTaskTemp(UNIQUE_USE_TASK_TEMP, 0);
end

function BlessPlayerOffline(TargetName, nSelect)
	Msg2Player("Người mà bạn muốn chúc phúc hiện không có trên mạng! Đợi lúc sau thử lại!.");
	SetTaskTemp(UNIQUE_USE_TASK_TEMP, 0);
end

function QueryWiseManCancel()
	SetTaskTemp(ITEM_TASK_TEMP,0);
	SetTaskTemp(UNIQUE_USE_TASK_TEMP, 0);
end