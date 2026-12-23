-- 剑侠情缘online 2007 元旦活动头文件

if (not __H_NEWYEAR_2007__) then
	__H_NEWYEAR_2007__ = 1;
Include([[\script\lib\pay.lua]]);

-- 任务系统库支持
IncludeLib("TASKSYS");

-- 读入 2006 元旦活动头文件
Include("\\script\\event\\newyear_2006\\newyear_head.lua");

-- 随机任务的处理支持
Include("\\script\\task\\random\\task_head.lua");
Include("\\script\\task\\task_addplayerexp.lua")  --给玩家累加经验的公共函数
--TabFile_Load("\\settings\\npc\\player\\level_exp.txt","TL_UPLEVELEXP") -- 升级所需的经验表

ID_GETTASKBOOK_DATE_NY07  		 = 1789;  -- 领取任务卷轴的日期
ID_MOREEXP_ONLINETIME_NY07        = 1790;  -- 储存玩家在线时间
ID_MOREEXP_DATE_NY07              = 1791;  -- 记录玩家上次领取经验的日期
ID_MEDAL_DATE_NY07              = 1792;  -- 记录玩家上次领取荣誉令的日期


-- 判断是否元旦日期的主函数
function ny07_isactive()
	local nDate  = tonumber(GetLocalDate("%Y%m%d"));
	if (nDate >= 20070101 and nDate <= 20070103) then
		return 1;
	end;
	return 0;
end;

-- 新年活动入口
function ny07_entrance()
	if (IsCharged() == 0) then
		Say("只有<color=red>充卡玩家<color>才能参加新年活动。", 0);
		return
	end;
	Say("当今武林，人杰辈出，各大门派砺精图强。当此乱世，各位仍为武林盟尽心竭力。恰逢佳节，独孤盟主特为各位侠士侠女送上节日贺礼，祝合家安康，万事如意！", 4,
	"Nhận phần thưởng điểm kinh nghiệm mỗi ngày/ny07_getexp",
	"Nhận mật tịch nhiệm vụ mỗi ngày/ny07_getTaskBook",
	"领取每日的荣誉令牌/ny07_getmedal",
	"Rời khỏi/no"
	);
end;


ny07_tab_medal = {
{"Lệnh bài vinh dự Hoàng Kim",	1	,1254	},
{"Lệnh bài vinh dự Bạch Ngân",	10	,1255	},
{"Lệnh bài vinh dự Thanh đồng",	30	,1256	},
{"Lệnh bài vinh dự",	259	,1294	},
{"Lệnh bài vinh dự Hàn thiết",	700	,1257	},
};
function ny07_getmedal()
	if (GetLevel() < 120) then
		Say("<color=yellow>120级<color>以上的玩家才能领取武林武林荣誉令。", 0);
		return
	end;
	
	if (ny07_isactive()==0) then
		Say("Giờ đã hết Nguyên Đán rồi!", 0);
		return
	end;
	
	if (CalcFreeItemCellCount() < 1) then
		Say("你的背包空间不够，请清理背包。", 0);
		return
	end;
	
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	if (nDate == GetTask(ID_MEDAL_DATE_NY07)) then
		Say("你今天已经领取过了，不能再领取了。", 0);
		return
	end;
	
	local nSeed = random(1, 1000);
	local nSum = 0;
	for i = 1, getn(ny07_tab_medal) do
		nSum = nSum + ny07_tab_medal[i][2];
		if (nSeed <= nSum) then
			SetTask(ID_MEDAL_DATE_NY07, nDate);
			local nidx = AddItem(6, 1, ny07_tab_medal[i][3], 1, 0, 0, 0);
			SetSpecItemParam(nidx, 1, 20070131);
			SetSpecItemParam(nidx, 2, 2007);
			SetSpecItemParam(nidx, 3, 1);
			SetSpecItemParam(nidx, 4, 31);
			SyncItem(nidx);
			local str = "Bạn nhận được <color=yellow>"..ny07_tab_medal[i][1].."<color>ÊơáÃÁợÅặàÄểééĐấ±ẳọẵỉệÁ<color=yellow>2007Äờ1ễÂ31ẩế<color>ĂÊ"
			Msg2Player(str);
			Say(str, 0);
			break;
		end;
	end;
end;

-- 判断玩家是否能获取赠送的经验
function ny07_canGetMoreExp()
	local nTime       = GetGameTime();
	local nLateTime   = GetTask(ID_MOREEXP_ONLINETIME_NY07);
	local nDate       = tonumber(GetLocalDate("%Y%m%d"));
	local nLateDate   = GetTask(ID_MOREEXP_DATE_NY07);
	
	if (nLateDate == 0) then
		return 1;
	end;

	if ((nTime - nLateTime >= 60*60) and (nDate~=nLateDate)) then
		return 1;
	end;
	return 0;
end;

-- 有等级限制的增加玩家经验，如果 nLimitLevel 为 0 则不限制
function ny07_addPlayerExpForLimit(myExpValue, nLimitLevel)
	tl_addPlayerExpForLimit	(myExpValue, nLimitLevel);
end;


-- 询问玩家是否领取经验
function ny07_getexp()
	Say("Trong khoảng thời gian từ <color=yellow>20-12-2005 đến 01-01-2006<color>, mỗi ngày lên mạng đều nhận được điểm kinh nghiệm do Võ lâm minh chủ tặng.<color=yellow>Trong vòng 3 ngày này có thể nhận 1 lần <color>, nhưng 2 lần nhận phải cách nhau <color=yellow>trên một giờ trên mạng<color>. Ngươi đồng ý nhận không?",2,
		"Được rồi! Ta muốn nhận lãnh!/ny07_getexp_next",
		"Thôi để lát đi/no"
	);
end;

ny07_aryExp = {
5000000,
10000000, 
15000000, 
};
-- 领取每日的经验
function ny07_getexp_next()
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	local nIndex = tonumber(mod(nDate, 10));
	if (nIndex > 3 or nIndex < 1) then
		return
	end;
	local nExp = ny07_aryExp[nIndex];
	-- 如果日期不对，直接返回
	if ny07_isactive()==0 then
		Say("Giờ đã hết Nguyên Đán rồi!", 0);
		return
	end;
	
	if (ny07_canGetMoreExp()==1) then
		if GetLevel()<50 then
			ny07_addPlayerExpForLimit(nExp, 5); -- 限制只能升 5 级
		else
			ny07_addPlayerExpForLimit(nExp, 0); -- 不限制
		end;
		Msg2Player("Bạn nhận được phần thưởng trong hoạt động Nguyên Đán:<color=yellow>"..nExp.."<color> điểm kinh nghiệm!");
		
		-- 记录领取经验的相关数据
		local nTime       = GetGameTime();
		SetTask(ID_MOREEXP_ONLINETIME_NY07, nTime);
		SetTask(ID_MOREEXP_DATE_NY07, nDate);
		WriteTaskLog("nhận được phần thưởng điểm kinh nghiệm mỗi ngày:"..nExp);
	else
		Say("你现在的条件不能够领取每日的经验，在1月1日至1月3日期间，每日上线都会获得独孤盟主赠送的大批经验。<color=yellow>这三天之内每天能领一次<color>，但两次领取经验之间相隔需要<color=yellow>在线超过1小时<color>哦！", 0);
		return
	end;
end;


-- 任务系统的写入 LOG 过程
function WriteTaskLog(strMain)
	if strMain==nil then return end;	-- 如果是空值则不写入
	WriteLog("[2007Äờễêàâằợả¯]"..date(" [%y năm %m tháng %d ngày  %H giờ %M phút]").." [mật mã:"..GetAccount().."] [nhân vật:"..GetName().."]"..strMain);
end;

-- 得到任务卷轴
function ny07_getTaskBook()
	local nRandomTaskID, nRandomItemIndex = 0, 0;
	local nDate  = tonumber(GetLocalDate("%Y%m%d"));
	-- 如果日期不对，直接返回
	if ny07_isactive()==0 then
		Say("Giờ đã hết Nguyên Đán rồi!", 0);
		return
	end;
	
	-- 如果等级未达到 80 级
	if GetLevel()<80 then
		Say("Chỉ có người chơi từ cấp 80 trở lên mới có thể nhận được mật tịch nhiệm vụ này!", 0);
		return
	end;
	
	if (GetTask(ID_GETTASKBOOK_DATE_NY07) == nDate) then
		Say("Hôm nay bạn đã nhận một mật tịch nhiệm vụ rồi!", 0);
		return
	end;

	-- 设置任务变量
	SetTask(ID_GETTASKBOOK_DATE_NY07, nDate);
	
	-- 生成一个任务卷轴
	nRandomTaskID = TaskNo(selectNextTask());
	nRandomItemIndex = AddItem(6, 2, 2, 0, 1, 0, 0);
	SetItemMagicLevel(nRandomItemIndex, 1, nRandomTaskID);
	SyncItem(nRandomItemIndex);		-- 同步物品魔法属性
	Msg2Player("Bạn nhận đựơc <color=green>nhiệm vụ ngẫu nhiên!<color>");
	WriteTaskLog("Nhận được 1 mật tịch nhiệm vụ, mã số là:"..nRandomTaskID);
end;


function no()

end;
end;	--	__H_NEWYEAR_2007__