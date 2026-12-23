-- Created by tsh 2004-12-09
-- 生日卡
-- 获得随机六张卡

szTitle="<#> Hãy chọn câu chúc:"
Bless=
{
	"<#> Một ngày mới lại bắt đầu, chúc bạn năm mới đầy thành công 'Chúc sinh nhật vui vẻ'.",
	"<#> Nguyện chúc bạn trong đêm sinh nhật luôn vui vẻ, hạnh phúc bên những người bạn yêu quý nhất.",
	"<#> Dâng tặng bạn những đóa hoa xinh đẹp nhất trong ngày sinh nhật.",
	"<#> Tặng bạn món quà và chúc bạn sinh nhật vui vẻ, luôn đạt thành công trong con đường học tập.",
	"<#> Nguyện những điều tốt lành, may mắn nhất đến với bạn 'Chúc sinh nhật vui vẻ'.",
	"<#> Bất chợt nhớ ra ngày sinh nhật của bạn, không biết nói gì hơn ngoài lời chúc chân tình nhất trong ngày sinh nhật của bạn.",
}

ITEM_TASK_TEMP=27
UNIQUE_USE_TASK_TEMP=20
--保证一个祝福没出来前不能使用第二个。

ITEM_GENRE=6
ITEM_DETAIL=1
ITEM_PARTI=137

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