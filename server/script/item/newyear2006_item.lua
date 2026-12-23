
-- ====================== 文件信息 ======================

-- 剑侠情缘online 2006 元旦活动武林盟主诏书文件
-- Edited by peres
-- 2005/12/22 PM 15:12

-- 烟花。那一夜的烟花。
-- 她记得他在大雨的人群中，站在她的背后拥抱住她。
-- 他温暖的皮肤，他熟悉的味道。烟花照亮她的眼睛。
-- 一切无可挽回……

-- ======================================================

-- 任务系统库支持
IncludeLib("TASKSYS");

-- 读入 2006 元旦活动头文件
Include("\\script\\event\\newyear_2006\\newyear_head.lua");

-- 随机任务的处理支持
Include("\\script\\task\\random\\task_head.lua");

function main()

Say("Để tri ân các anh hùng hiệp khách, vào dịp Tết Âm Lịch, ta muốn tặng một số lễ vật, vào ngày <color=yellow>30/12 đến 01/01<color> có thể đến chỗ ta nhận quà--Độc Cô Kiếm",
	7,
	"Nhận điểm kinh nghiệm tăng gấp đôi trong 8 giờ mỗi ngày/getDoubleExp",
	"Nhận phần thưởng điểm kinh nghiệm mỗi ngày/getMoreExp_Confirm",
	"Nhận mật tịch nhiệm vụ mỗi ngày/getTaskBook",
	"Liên quan về tỷ lệ tăng điểm kinhn nghiệm của nhiệm vụ ngẫu nhiên/getRandomTaskInfo",
	"Tin tức mới về Bạch Câu hoàn/getBaijuInfo",
	"Có thể sử dụng Tiền đồng mua dụng cụ mới/getCoppercashInfo",
	"Đã đọc xong/OnExit");
	
	return 1;

end;


function getDoubleExp()

-- 取得日期
local nDate  = tonumber(GetLocalDate("%y%m%d"));
	
	-- 如果日期不对，直接返回
	if isNewYearTime()==0 then
		Say("Giờ đã hết Nguyên Đán rồi!", 0);
		return
	end;

	-- 如果等级未达到 80 级
	if GetLevel()<80 then
		Say("Chỉ có người chơi từ cấp 80 trở lên mới có thể nhận được phần thưởng gấp đôi điểm kinh nghiệm!", 0);
		return
	end;

	if nDate~= GetTask(ID_GETDOUBLEEXP_DATE) then
	
		SetTask(ID_GETDOUBLEEXP_DATE, nDate);
		SetTask(ID_GETDOUBLEEXP_NUM, 1);	
		
	elseif GetTask(ID_GETDOUBLEEXP_NUM)>=1 then
	
		Say("Hôm nay bạn đã nhận phần thưởng gấp đôi điểm kinh nghiệm rồi!", 0);
		return
		
	else
	
		SetTask(ID_GETDOUBLEEXP_DATE, nDate);
		SetTask(ID_GETDOUBLEEXP_NUM, 1);
			
	end;
	
	-- 80 级以上的人每天可以领取一次 8 小时经验双倍
	if GetLevel()>=80 then
	
		AddSkillState(531,10,1,8*60*60*18);
		AddSkillState(461,1, 1,8*60*60*18);
		
		Msg2Player("Bạn nhận được <color=green>Phần thưởng điểm kinh nghiệm gấp đôi trong 8 giờ!<color>");
		WriteTaskLog("Nhận được phần thưởng điểm kinh nghiệm gấp đôi trong 8 giờ!");
		
	else
		Say("Chỉ có người chơi từ cấp 80 trở lên mới có thể nhận được phần thưởng gấp đôi điểm kinh nghiệm!", 0);
	end;

end;


function getTaskBook()

local nRandomTaskID, nRandomItemIndex = 0, 0;

-- 取得日期
local nDate  = tonumber(GetLocalDate("%y%m%d"));
	
	-- 如果日期不对，直接返回
	if isNewYearTime()==0 then
		Say("Giờ đã hết Nguyên Đán rồi!", 0);
		return
	end;
	
	-- 如果是非冲卡用户
	if IsCharged()==0 then
		Say("Hoạt động Nguyên Đán lần này chỉ có nạp thẻ mới sử dụng được!", 0);
		return
	end;
	
	-- 如果等级未达到 80 级
	if GetLevel()<80 then
		Say("Chỉ có người chơi từ cấp 80 trở lên mới có thể nhận được mật tịch nhiệm vụ này!", 0);
		return
	end;
	
	if nDate~= GetTask(ID_GETTASKBOOK_DATE) then
	
		SetTask(ID_GETTASKBOOK_DATE, nDate);
		SetTask(ID_GETTASKBOOK_NUM, 1);	
		
	elseif GetTask(ID_GETTASKBOOK_NUM)>=1 then
	
		Say("Hôm nay bạn đã nhận một mật tịch nhiệm vụ rồi!", 0);
		return
		
	else
	
		SetTask(ID_GETTASKBOOK_DATE, nDate);
		SetTask(ID_GETTASKBOOK_NUM, 1);	
		
	end;
	
	-- 选择一个第二层的随机任务
	nRandomTaskID = TaskNo(selectNextTask());
		
	-- 生成一个任务卷轴
	nRandomItemIndex = AddItem(6, 2, 2, 0, 1, 0, 0);
	SetItemMagicLevel(nRandomItemIndex, 1, nRandomTaskID);
	
	-- 同步物品魔法属性
	SyncItem(nRandomItemIndex);

	Msg2Player("Bạn nhận đựơc <color=green>nhiệm vụ ngẫu nhiên!<color>");
	
	WriteTaskLog("Nhận được 1 mật tịch nhiệm vụ, mã số là:"..nRandomTaskID);
	
end;


-- 询问玩家是否领取经验
function getMoreExp_Confirm()
	Say("Trong khoảng thời gian từ <color=yellow>20-12-2005 đến 01-01-2006<color>, mỗi ngày lên mạng đều nhận được điểm kinh nghiệm do Võ lâm minh chủ tặng.<color=yellow>Trong vòng 3 ngày này có thể nhận 1 lần <color>, nhưng 2 lần nhận phải cách nhau <color=yellow>trên một giờ trên mạng<color>. Ngươi đồng ý nhận không?",2,
		"Được rồi! Ta muốn nhận lãnh!/getMoreExpMain",
		"Thôi để lát đi/OnExit");
	return
end;


-- 领取每日的经验
function getMoreExpMain()

local nExp = countMoreExpNum();

-- 取得日期
local nDate  = tonumber(GetLocalDate("%y%m%d"));
	
	-- 如果日期不对，直接返回
	if isNewYearTime()==0 then
		Say("Giờ đã hết Nguyên Đán rồi!", 0);
		return
	end;
	
	-- 如果是非冲卡用户
	if IsCharged()==0 then
		Say("Hoạt động Nguyên Đán lần này chỉ có nạp thẻ mới sử dụng được!", 0);
		return
	end;
	
	if canGetMoreExp()==1 then
		if GetLevel()<50 then
			addPlayerExpForLimit(nExp, 5); -- 限制只能升 5 级
		else
			addPlayerExpForLimit(nExp, 0); -- 不限制
		end;
		
		Msg2Player("Bạn nhận được phần thưởng trong hoạt động Nguyên Đán:<color=yellow>"..nExp.."<color> điểm kinh nghiệm!");
		
		writeMoreExpData();  -- 记录领取经验的相关数据
	
		WriteTaskLog("nhận được phần thưởng điểm kinh nghiệm mỗi ngày:"..nExp);
		
	else
		Say("Hiện tại ngươi không đủ điều kiện để nhận.<color=yellow>Trong vòng 3 ngày mỗi ngày sẽ nhận 1 lần<color>, nhưng 2 lần nhận phải cách nhau <color=yellow>trên 1 giờ trên mạng<color>!", 0);
		return
	end;


end;


-- 获取铜钱的提示
function getCoppercashInfo()

	Say("Gần đây Dị dung thuật sĩ ở Lâm An có bán một số Mặt nạ Tinh Linh, Mặt nạ Tân Niên Hiệp Khách, Mặt nạ Tân Niên Hiệp Nữ, Mặt nạ Thuần LộcBên cạnh đó Hành cước thương nhân một số nơi cũng có nhập vào một số hộp lễ vật màu xanh, hộp hoa, nơi Hàng Rong cũng có bán Thiệp Như ý cho người chơi có thể viết lời chúc phúc lên đó, hoan nghênh mọi người đến mua!", 0);
	return
	
end;


function getBaijuInfo()

	Say("Trong thời gian <color=yellow>30/12/2005 đến 01/01/2006<color> mỗi ngày từ <color=red>0:00~18:00<color>, sử dụng Bạch Câu hoàn treo máy nhận được tăng đôi điểm kinh nghiệm, Kỹ năng Bạch Câu hoàn treo máy nhận được kỹ năng tăng 1.5 lần ", 0);
	return

end;


function getRandomTaskInfo()

	Say("Trong thời gian <color=yellow>30-12-2005 đến 01-01-2006<color> nhận được nhiệm vụ ngẫu nhiên - phần thưởng nhân đôi!", 0);
	return

end;



function OnExit()

end;