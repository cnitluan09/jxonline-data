-- Created by tsh 2004-12-09
-- 玫瑰卡
-- 获得随机六张卡

szTitle="<#> Hãy chọn câu chúc:"
Message=
{
	{"<#> Người có nhớ ta như ta nhớ người không?","<#> Bất cứ lúc nào người nhớ đến ta thì cũng là lúc ta đang nhớ đến người!"},
	{"<#> Người là lẽ sống của ta","<#> Khi ta nói người là linh hồn và lẽ sống của ta, xin đừng kinh ngạc, vì người không thể thiếu trong cuộc đời ta."},
    {"<#> Người đã thắp sáng ngọn đèn trong đêm tuyết rơi","<#> Bởi khi thấy người, cảm giác ấm áp như trong đêm tối bỗng nhìn thấy ngọn hỏa đăng. Chính người đã thắp lên ngọn lửa ấm áp trong đêm!"},
    {"<#> Không thể rời xa người trong cuộc đời này.","<#> 500 năm ta đã nguyện cầu trước đức Phật, mong ước được kết duyên trần, cùng người trọn đời này mãi không rời xa."},
    {"<#> Nguyện cùng người mãi mãi bên nhau","<#> Đừng nói những lời đường mật, đừng tặng nhau những món đát tiền! Cái em cần chính là trái tim thật lòng của anh!"},
    {"<#> Người và ta mãi khắng khít bên nhau, xin đừng phụ rẫy mối lương duyên!","<#> Mặc cho thời gian yêu nhau bao lâu, mong người luôn âu yếm bên ta, xin đừng phụ rẫy mối lương duyên!"},
    {"<#> Trường Tương Tư ","<#> Thiên trường lộ viễn hồn phi khổ, mộng hồn bất đáo quan sơn nan. Trường tương tư xé nát tâm can."},
    {"<#> Tử Thanh Bảo Kiếm của ta","<#> Tử Thanh Bảo Kiếm của ta phát ra tín hiệu tu..tu. Hóa ra ý trung nhân là người, còn bỏ đi đâu?"},
    {"<#> Người đã cướp mất hồn ta","<#> Người sao cướp mất hồn ta để ngày đêm ta mang mãi hình bóng người!"},
}

ITEM_TASK_TEMP=26
UNIQUE_USE_TASK_TEMP=20
--保证一个祝福没出来前不能使用第二个。

ITEM_GENRE=6
ITEM_DETAIL=1
ITEM_PARTI=236

FuncBless={}

function main(sel)
	if (GetTaskTemp(UNIQUE_USE_TASK_TEMP) > 0) then
		Msg2Player("Bạn hiện đang phát câu chúc! Xin vui lòng đợi một lát!");
		return 1
	end
	SetTaskTemp(UNIQUE_USE_TASK_TEMP, 1);

	local nSelectCount = getn(Message);
	for i=1, nSelectCount do
		FuncBless[i] = Message[i][1].."/PlayerSelect"
	end

	nSelectCount = nSelectCount + 1;
	FuncBless[nSelectCount] = "Hủy bỏ /QueryWiseManCancel"

	Say(szTitle, getn(FuncBless), FuncBless);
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
			szMsg = GetName().."<#> nói với "..TargetName.."<#> "..Message[nSelect + 1][2]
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