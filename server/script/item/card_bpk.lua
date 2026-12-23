-- Created by tsh 2004-12-09
-- 帮派卡
-- 获得随机六张卡

szTitle="<#> Hãy chọn câu chúc:"
Bless=
{
	"<#> Điểm kinh nghiệm ngàn ngàn vạn, Kim Nguyên Bảo, Tinh Hồng Thạch bỏ đầy một rương.",
	"<#> Không có gì quý giá hơn tình bạn hữu trong bang phái, các anh chị em trong bang rất đáng trân trọng. ",
	"<#> Huynh đệ tỷ muội là những ngươi an ủi bạn trong lúc đau lòng, chia sẽ niềm vui cùng bạn trong lúc gặt hái được thành công.",
	"<#> Chúc huynh đệ tỷ muội trong bang vui vẻ suốt đời, sung túc cả năm. ",
	"<#> Chúc huynh đệ trong bang sức khỏe dồi dào, tiền vô như nước.",
	"<#> Bang hội là nơi che chở và giúp đỡ ta trên bước đường giang hồ! Xin chân thành gửi lời cảm ơn và chúc sức khỏe đến tất cả các huynh đệ tỷ muội trong bang hội!",
}

ITEM_TASK_TEMP=25
UNIQUE_USE_TASK_TEMP=20
--保证一个祝福没出来前不能使用第二个。

ITEM_GENRE=6
ITEM_DETAIL=1
ITEM_PARTI=136

FuncBless={}

function main(sel)
	if (GetTaskTemp(UNIQUE_USE_TASK_TEMP) > 0) then
		Msg2Player("Bạn hiện đang phát câu chúc! Xin vui lòng đợi một lát!");
		return 1
	end

	local TongName
	local Result
	TongName, Result = GetTong();
	if (TongName == "") then
		Msg2Player("Bạn chưa gia nhập bang phái, không thể sử dụng 'Thiệp Bang phái'")
		SetTaskTemp(ITEM_TASK_TEMP,0);
		SetTaskTemp(UNIQUE_USE_TASK_TEMP, 0);
		return 1;
	end

	SetTaskTemp(UNIQUE_USE_TASK_TEMP, 1);

	local nSelectCount = getn(Bless);
	for i=1, nSelectCount do
		FuncBless[i] = Bless[i].."/PlayerSelect"
	end

	nSelectCount = nSelectCount + 1;
	FuncBless[nSelectCount] = "Hủy bỏ /QueryWiseManCancel"

	Say(szTitle, getn(Bless) + 1, FuncBless);
	SetTaskTemp(ITEM_TASK_TEMP,sel);
--先不删除玩家的卡片，在实际发送了祝福时再删（临时记录下来装备编号）
	return 1;
end

function PlayerSelect(nSelect)
	local TongName
	local Result
	TongName, Result = GetTong();
	if (TongName == "") then
		Msg2Player("Bạn chưa gia nhập bang phái, không thể sử dụng 'Thiệp Bang phái'")
		SetTaskTemp(ITEM_TASK_TEMP,0);
		SetTaskTemp(UNIQUE_USE_TASK_TEMP, 0);
		return
	end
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
			szMsg = GetName().."<#> nói với "..TongName.."<#> chúc Bang phái"..Bless[nSelect + 1]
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

function QueryWiseManCancel()
	SetTaskTemp(ITEM_TASK_TEMP,0);
	SetTaskTemp(UNIQUE_USE_TASK_TEMP, 0);
end