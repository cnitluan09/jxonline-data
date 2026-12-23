
-- ====================== 文件信息 ======================

-- 剑侠情缘online 任务系统回调函数头文件
-- Edited by peres
-- 2005/07/04 PM 19:59

-- 烟花。那一夜的烟花。
-- 她记得他在大雨的人群中，站在她的背后拥抱住她。
-- 他温暖的皮肤，他熟悉的味道。烟花照亮她的眼睛。
-- 一切无可挽回……

-- ======================================================

-- 任务系统库支持
IncludeLib("TASKSYS");

-- 随机任务的处理支持
Include("\\script\\task\\random\\task_head.lua");

-- 任务过程间传递任务 ID 的临时变量号
TASK_TEMP_ID = 201;

-- 用于临时记录的物品 ID 总数
TASK_CHECKITEM_NUM = 202;

-- 用于临时记录的物品 ID 起始变量号
TASK_CHECKITEM_START = 203;

-- 用于临时记录的物品 ID 最大数
TAKS_CHECKITEM_MAX = 20;


TaskID_Table = {

	TaskText_Row = 4,

}

-- 任务条件的表格定义
Condition = {

	TaskType_Row    = 1,
	TaskDesc_Row    = 2,
	
	TaskStart       = "Bắt đầu nhiệm vụ ",	
	TaskEnd         = "Kết thúc nhiệm vụ ",
	LevelMore       = "đẳng cấp lớn ",
	LevelLess       = "đẳng cấp nhỏ ",
	LevelEqual      = "đẳng cấp",
	ValueMore       = "thay đổi lớn",
	ValueLess       = "thay đổi nhỏ ",
	ValueEqual      = "thay đổi",
	ReputeMore      = "danh vọng lớn",
	HaveItem        = "vật phẩm",

}

-- 任务内容的表格定义
Entity = {

	TaskType_Row          = 1,
	Goods_Genre_Row       = 2,
	Goods_Detail_Row      = 3,
	Goods_Particular_Row  = 4,
	Goods_Level_Row       = 5,
	Goods_GoodsFive_Row   = 6,
	Goods_Quality_Row     = 7,
	Goods_GoodsNum_Row    = 8,
	Goods_DelGoods_Row    = 9,
	Money_Row             = 10,
	KillNpcName_Row       = 11,
	TalkNpcName_Row       = 12,
	TalkNpcMap_Row        = 13,
	
	Collect               = "thu thập vật phẩm ",
	CollectGoldItem       = "thu thập Trang bị Hoàng Kim",
	KillNpc               = "sát quái",
	TalkNpc               = "Đối thoại",

}

-- 任务奖励的表格定义
Award = {

	AwardType_Row         = 1,
	AwardText_Row         = 2,
	Goods_Genre_Row       = 3,
	Goods_Detail_Row      = 4,
	Goods_Particular_Row  = 5,
	Goods_Level_Row       = 6,
	Goods_GoodsFive_Row   = 7,
	Goods_Quality_Row     = 8,
	Goods_GoodsNum_Row    = 9,
	MoneyNum_Row          = 10,
	ExpNum_Row            = 11,
	ReputeNum_Row         = 12,
	AwardTask_Row         = 13,
	SelectTask_Row        = 14,
	ArrayID_Row           = 15,
	ArrayRate_Row         = 16,
	AlliedAward_Row       = 17,
	
	Money                 = "Tiền",
	Exp                   = "kinh nghiệm ",
	Goods                 = "vật phẩm ",
	GoldItem              = "Trang bị Hoàng Kim",
	Task                  = "Bắt đầu nhiệm vụ ",
	RandomTask            = "Ngẫu nhiên_Mật đồ nhiệm vụ ",  -- èỉấõàÄẵ±ÀứÀàéÍÊơàữểÃèỉảăàÄạý³è²ỳẫỳềằáửẩẻẻủắớệỏ
	AlliedAwardIndex      = "hệ thống phần thưởng",      -- èỉấõàÄẵ±ÀứÀàéÍÊơệ±ẵểậữềýàẵ±ðàÄẩẻẻủẵ±ÀứẫẽÊơ²ÂÅẫãÂềằÄÊềằẹựàÄẵ±Àứ
	TreasureMap           = "Tàng Bảo Đồ",        -- èỉấõàÄẵ±ÀứÀàéÍÊơàữểÃèỉảăàÄạý³èáứÍổẳềãÂềằếÅ²ỉ±ƯÍẳ
	
}

-- 任务临时变量的存储 ID 定义
TmpType = {
	
	Collect        = "Collect",
	CollectGold    = "CollectGold",
	KillNpc        = "KillNpc",
	TalkNpc        = "TalkNpc",

}

-- 获取一个任务的简要描述
function GetTaskText(taskName)

local strText = TaskId(TaskNo(taskName), 1, TaskID_Table.TaskText_Row);

	if strText==nil then strText=""; end;
	
	return strText;
end;


-- 获取一个任务所属的事件名
function GetTaskEventName(taskName)

local nEventID = GetTaskEventID(taskName)
	return TaskEvent(nEventID, 1, 1);
end;


-- 执行任务对话
function ShowTaskSay(taskID)

local taskName = TaskName(taskID)

	OnTaskSay_Call(taskName, GetTaskStatus(taskName));
	
end;


-- 用对话面版显示任务的详细信息
function ShowTaskInfo(taskID)

local taskName = TaskName(taskID);
local strInfo = TaskTalk(taskName, 1, 6);

	Say(strInfo, 1, "Trở lại/#BackTaskStart("..TaskNo(taskName)..")");

end;


-- 返回任务对话主面版
function BackTaskStart(taskID)
	OnTaskSay_Call(TaskName(taskID), 0);
end;


-- 获取一个任务的搜集类型是物品还是黄金装备
-- 返回值：1 为物品，2 为黄金装备，nil 为没收集任务
function GetTaskCollectType(taskName)

local nRow, nCol = TaskEntityMatrix(taskName);	
local checkType = nil;
local i=0;

	-- 检查此任务是找黄金装备还是找普通物品
	for i=1, nRow do
		
		-- 是黄金装备
		if TaskEntity(taskName, i, Entity.TaskType_Row)==Entity.CollectGoldItem then
			checkType=2;
		end;
		
		-- 是普通物品
		if TaskEntity(taskName, i, Entity.TaskType_Row)==Entity.Collect then
			checkType=1;
		end;
		
	end;
	
	return checkType;
	
end;

-- 返回一个任务中收集类型的物品数组
-- 物品数组类型：{nGenre, nDetail, nParticular, nLevel, nGoodsFive, nNum, nIsDel}
-- 黄金装备数组类型：{nQuality, nNum, nIsDel}
function GetTaskCollectArray(taskName, nType)

local nGenre, nDetail, nParticular, nLevel, nGoodsFive = 0,0,0,0,0;
local nQuality, nGoodsNum, nDelGoods = 0,0,0;

local nRow, nCol = TaskEntityMatrix(taskName);
local aryCollect = {}
local i=0;

	if (nType==1) then
		for i=1, nRow do
		
			nGenre      = tonumber(TaskEntity(taskName, i, Entity.Goods_Genre_Row));
			nDetail     = tonumber(TaskEntity(taskName, i, Entity.Goods_Detail_Row));
			nParticular = tonumber(TaskEntity(taskName, i, Entity.Goods_Particular_Row));
			nLevel      = tonumber(TaskEntity(taskName, i, Entity.Goods_Level_Row));
			nGoodsFive  = tonumber(TaskEntity(taskName, i, Entity.Goods_GoodsFive_Row));
			nGoodsNum   = tonumber(TaskEntity(taskName, i, Entity.Goods_GoodsNum_Row));
			nDelGoods   = tonumber(TaskEntity(taskName, i, Entity.Goods_DelGoods_Row));
			
			if TaskEntity(taskName, i, Entity.TaskType_Row)==Entity.Collect then
				rawset(aryCollect,
						getn(aryCollect)+1,
						{nGenre,
						 nDetail,
						 nParticular,
						 nLevel,
						 nGoodsFive,
						 nGoodsNum,
						 nDelGoods
						}
						);
			end;
		end;
	end;
	
	if (nType==2) then
		for i=1, nRow do
			nQuality    = tonumber(TaskEntity(taskName, i, Entity.Goods_Quality_Row));
			nGoodsNum   = tonumber(TaskEntity(taskName, i, Entity.Goods_GoodsNum_Row));
			nDelGoods   = tonumber(TaskEntity(taskName, i, Entity.Goods_DelGoods_Row));
			
			if TaskEntity(taskName, i, Entity.TaskType_Row)==Entity.CollectGoldItem then
				rawset(aryCollect,
						getn(aryCollect)+1,
						{nQuality,
						 nGoodsNum,
						 nDelGoods
						}
						);
			end;
		end;
	end;
	
	return aryCollect;

end;

-- 取得一个任务所要收集物品的总数
function GetTaskCollectNum(taskName)

local nNum = 0;
local strType = "";
local nRow, nCol = TaskEntityMatrix(taskName);

local i=0;

	for i=1, nRow do
		strType = TaskEntity(taskName, i, Entity.TaskType_Row);
		if strType==Entity.Collect or strType==Entity.CollectGoldItem then
			nGoodsNum   = tonumber(TaskEntity(taskName, i, Entity.Goods_GoodsNum_Row));
			nNum = nNum + nGoodsNum;
		end;
	end;
	
	return nNum;
	
end;


-- 取得一任务收集物品的行数
function GetTaskCollectRow(taskName)

local aryRow = {}
local nRow, nCol = TaskEntityMatrix(taskName);
local i=0;

	for i=1, nRow do
	
		strType = TaskEntity(taskName, i, Entity.TaskType_Row);
		nGoodsNum   = tonumber(TaskEntity(taskName, i, Entity.Goods_GoodsNum_Row));
		
		if strType==Entity.Collect or strType==Entity.CollectGoldItem then
		
			if aryRow[i]==nil then rawset(aryRow, i, {}); end;
			
			rawset(aryRow, i, {nGoodsNum, 0});
		end;
		
	end;
	
	return aryRow;

end;


-- 发奖的主函数入口，只需调用次函数即可实现完整的发奖
-- 传入参数：string:taskName 发奖的任务名称
-- 传入参数：nAlliedTask 可选参数，如果非空，则表明是由索引奖励来发奖
function PayAwardMain(taskName, nAlliedTask)

	local nRow, nCol = TaskAwardMatrix(taskName);
	local nResult = 0; -- 发奖的结果，如果有开始新任务的话则返回 1
	local i=0;
	
	local aryAward = {{}};
	local strType = "";
	local strArray = "";
	local strArrayRate = "";
	
	local nIsArray = 0; -- 判断是否有数组
	
	local nAdd = 0; -- 计算概率时累加的变量
	local nRandom = 0; -- 取的随机值


	-- 如果非空，则表明是由索引奖励调用此过程来发奖
	if nAlliedTask==nil then
		nAlliedTask = 0;
	end;
	
		CDebug:MessageOut(taskName.."phần thưởng khi bắt đầu nhiệm vụ ");
	
		for i=1, nRow do
		
			strType = TaskAward(taskName, i, Award.AwardType_Row);
			strArray = TaskAward(taskName, i, Award.ArrayID_Row);
			strArrayRate = TaskAward(taskName, i, Award.ArrayRate_Row);
			
			-- 如果奖励被定义了数组
			if strArray~="" then
			
				CDebug:MessageOut(taskName.."số phần thưởng bao gồm.");
				
				-- 如果数组不存在则初始化数组
				if aryAward[tonumber(strArray)]==nil then
					CDebug:MessageOut(taskName.."bắt đầu mở thưởng"..tonumber(strArray));
					rawset(aryAward, tonumber(strArray), {}); 
				end;
				
				 rawset(aryAward[tonumber(strArray)],
				 		getn(aryAward[tonumber(strArray)])+1,
				 		{i,tonumber(strArrayRate)}
				 		);
				 		
				 nIsArray = 1;
			else
				nResult = PayAward(taskName, i, strType, nAlliedTask);
			end;
		
		end;
		
		-- 如果奖励被定义了数组，则调用数组发奖函数
		if nIsArray==1 then
			CDebug:MessageOut(taskName.."điều chỉnh lại hàm số phát thưởng");
			for i=1, getn(aryAward) do
				if PayAwardForArray(taskName, aryAward[i], nAlliedTask)==1 then
					nResult = 1;
				end;
			end;
		
		end;
		
		
		-- 如果任务奖励没有开始新任务的话则展开任务完成后的对话
		if nResult==0 then
			CDebug:MessageOut(taskName.." Chưa mở nhiệm vụ mới. Điều chỉnh lại thời gian phát thưởng");
			CreateTaskSay({TaskTalk(taskName, 1, 5),
						  "Kết thúc đối thoại/OnTaskExit"
						  });
			return 1;
		end;
		
		return 1;
		
end;


-- 发奖的统一细节处理过程
-- 传入参数为任务的名字、奖励行号、发奖类型
-- 传入参数：nAlliedTask 可选参数，如果非空，则表明是由索引奖励来发奖
function PayAward(taskName, nRow, strType, nAlliedTask)

local nGenre, nDetail, nParticular, nLevel, nGoodsFive, nQuality, nNum = 0,0,0,0,0,0,0;
local nMoney, nExp = 0,0
local nRandomItemIndex = 0;  -- 产生随机任务卷轴的索引
local nRandomTaskID = 0;  -- 产生随机任务的任务索引

local strAlliedTask = ""; -- 类似任务奖励的索引
local nAlliedRow, nAlliedCol = 0,0;
local strAlliedType = "";
local strShowName = "";  -- 输出显示的任务名

local strTask = "";
local strText = "";

local nResult = 0;

local i=0;

	-- 异常处理
	if taskName=="" or taskName==nil then
		-- д LOG
		WriteTaskLog("đã thay đổi quá trình nhận thưởng phi pháp");		
		return
	end;

	-- 如果非空，则表明是由索引奖励调用此过程来发奖
	if nAlliedTask~=nil and nAlliedTask~=0 then
		strShowName = TaskName(nAlliedTask);
	else
		strShowName = taskName;
	end;
	
	-- 异常处理
	if strShowName==nil then strShowName=""; end;

	-- 如果奖励的类型是金钱
	if strType==Award.Money then		
		nMoney = TaskAward(taskName, nRow, Award.MoneyNum_Row);
		
		if nMoney==nil or nMoney=="" then nMoney=0; end;
		
		Earn(nMoney);
		
		Msg2Player("Bạn nhận được<color=White>"..GetTaskText(strShowName).."<color>tiền<color=green>"..nMoney.."<color>");
		CDebug:MessageOut(strShowName.."phần thưởng của nhiệm vụ là tiền:"..nMoney);
	end;
	
	-- 如果奖励的类型是经验
	if strType==Award.Exp then
		nExp = TaskAward(taskName, nRow, Award.ExpNum_Row);
		AddOwnExp(nExp);
		
		Msg2Player("Bạn nhận được<color=White>"..GetTaskText(strShowName).."<color>điểm kinh nghiệm<color=green>"..nExp.."<color>");
		CDebug:MessageOut(strShowName.."phần thưởng của nhiệm vụ là điểm kinh nghiệm:"..nExp);
	end;

	-- 如果奖励的类型是物品
	if strType==Award.Goods then
	
		nGenre      = TranItemNumber(TaskAward(taskName, nRow, Award.Goods_Genre_Row));
		nDetail     = TranItemNumber(TaskAward(taskName, nRow, Award.Goods_Detail_Row));
		nParticular = TranItemNumber(TaskAward(taskName, nRow, Award.Goods_Particular_Row));
		nLevel      = TranItemNumber(TaskAward(taskName, nRow, Award.Goods_Level_Row));
		nGoodsFive  = TranItemNumber(TaskAward(taskName, nRow, Award.Goods_GoodsFive_Row));
		nNum        = TranItemNumber(TaskAward(taskName, nRow, Award.Goods_GoodsNum_Row));
		
		-- 奖励的物品文字
		strText     = TranEnableString(TaskAward(taskName, nRow, Award.AwardText_Row));
		
		for i=1, nNum do
			AddItem(nGenre, nDetail, nParticular, nLevel, nGoodsFive, 0, 0);
		end;
		
		Msg2Player("Bạn nhận được<color=White>"..GetTaskText(strShowName).."<color>vật phẩm<color=green>"..strText..nNum.."cái<color>");
		
		-- д LOG
		WriteTaskLog("trong nhiệm vụ:"..strShowName.."Nhận được vật phẩm:"..strText);
		
		CDebug:MessageOut(strShowName.."phần thưởng của nhiệm vụ là vật phẩm:"..strText);
	end;
		
	-- 如果奖励的类型是黄金装备
	if strType==Award.GoldItem then
	
		nQuality = tonumber(TaskAward(taskName, nRow, Award.Goods_Quality_Row));
		AddGoldItem(0, nQuality);

		-- 奖励的物品文字
		strText     = TranEnableString(TaskAward(taskName, nRow, Award.AwardText_Row));
		
		Msg2Player("Bạn nhận được<color=White>"..GetTaskText(strShowName).."<color>trang bị hoàng kim:<color=Orange>"..strText.."<color>");
		
		-- д LOG
		WriteTaskLog("trong nhiệm vụ:"..strShowName.."Nhận được một bộ trang bị hoàng kim:"..nQuality);
		
		CDebug:MessageOut(strShowName.."phần thưởng của nhiệm vụ là trang bị hoàng kim, số hiệu nhiệm vụ là:"..nQuality);
	end;
	
	-- 如果奖励类型是开始一个任务
	if strType==Award.Task then
		strTask = TaskAward(taskName, nRow, Award.AwardTask_Row);
		nResult = ApplyTask(strTask);
		CDebug:MessageOut(strShowName.."phần thưởng bắt đầu nhiệm vụ tên là:"..strTask..", kết quả là:"..nResult);
		return 1;
	end;
	
	-- 如果奖励类型是产生一个随机任务卷轴
	if strType==Award.RandomTask then
		
		-- 选择一个第二层的随机任务
		nRandomTaskID = TaskNo(selectNextTask());
		
		if nRandomTaskID~=nil and nRandomTaskID~=0 then
			-- 生成一个任务卷轴
			nRandomItemIndex = AddItem(6, 2, 2, 0, 1, 0, 0);
			SetItemMagicLevel(nRandomItemIndex, 1, nRandomTaskID);
			
			-- 同步物品魔法属性
			SyncItem(nRandomItemIndex);

			Msg2Player("Bạn nhận được<color=White>"..GetTaskText(strShowName).."<color>:<color=green> nhận được 1 mật đồ<color>");
			CDebug:MessageOut(strShowName.."phần thưởng của nhiệm vụ là 1 mật đồ ngẫu nhiên! Số hiệu nhiệm vụ là:"..nRandomTaskID.." tiếp theo là:"..nRandomItemIndex);
		else
			CDebug:MessageOut(strShowName.."nhiệm vụ thất bại!");
		end;
		
	end;
	
	
	-- 如果奖励类型是藏宝图
	if strType==Award.TreasureMap then
		-- 产生一张藏宝图
		CreateTreasureMap();
		
		Msg2Player("Bạn nhận được<color=White>"..GetTaskText(strShowName).."<color>phần thưởng:<color=green>một tấm Tàng Bảo Đồ!<color>");
		
		-- д LOG
		WriteTaskLog("trong nhiệm vụ:"..strShowName.."Nhận được 1 tấm Tàng Bảo Đồ.");
	end;
	
	
	-- 如果奖励类型是奖励索引
	if strType==Award.AlliedAwardIndex then

		-- 获取奖励索引名
		strAlliedTask = TaskAward(taskName, nRow, Award.AlliedAward_Row);
		
		CDebug:MessageOut(taskName.."Loại phần thưởng:"..strAlliedTask);
		
		-- 把自己本身转换成一个数字传进去
		PayAwardMain(strAlliedTask, TaskNo(taskName));
		
	end;
	
	return 0;

end;


-- 根据传入的数组来随机选取一个奖励发给玩家
-- 传入参数：taskName：任务名  aryAward{nRow, nRate}：奖励数组
-- 传入参数：nAlliedTask 可选参数，如果非空，则表明是由索引奖励来发奖
function PayAwardForArray(taskName, aryAward, nAlliedTask)

local strType = "";

local nAdd = 0;
local nResult = 0;
local nRandom = 0;
local nIsTaskStart = 0; -- 判断始是否有任务开始
local i=0;

local RATE_ADD = 100; -- 概率都乘 100 ，以防止出现小数

	-- 如果非空，则表明是由索引奖励调用此过程来发奖
	if nAlliedTask==nil then
		nAlliedTask = 0;
	end;

	for i=1, getn(aryAward) do
		nAdd = nAdd + aryAward[i][2]*RATE_ADD;
	end;
	
	nRandom = random(1, nAdd);
	
	CDebug:MessageOut(taskName.."phần thưởng ngẫu nhiên có được:"..nRandom);
	
	if nAdd~=10000 then -- 如果概率相加不到 10000 的容错处理
		print(taskName.."điền nhập phần thưởng có sai sót");
		nRandom=1; 
	end;
	
	nAdd = 0;
	
	-- 把数组里面的东西发出去
	for i=1, getn(aryAward) do
		
		strType = TaskAward(taskName, aryAward[i][1], Award.AwardType_Row);
		nAdd = nAdd + aryAward[i][2]*RATE_ADD;
		
		if nAdd>=nRandom then
			CDebug:MessageOut(taskName.."Số phần thưởng có được"..aryAward[i][1].." ");
			nResult = PayAward(taskName, aryAward[i][1], strType, nAlliedTask);
			
			if nResult==1 then
				nIsTaskStart = 1;
			end;
			
			break;
		end;
	end;
	
	return nIsTaskStart;
	
end;


-- 用于判断对话任务是否能完成
function CheckTalkCanFinish(taskName)

local nTalkNpc = 0;
local nOrder = 0;
local nFinish = 0;

	if GetTmpValue(taskName, TmpType.KillNpc) ~= nil then
		nOrder = nOrder + 1;
		nFinish = nFinish + GetTmpValue(taskName, TmpType.KillNpc);	
	end;
	if GetTmpValue(taskName, TmpType.Collect) ~= nil then
		nOrder = nOrder + 1;
		nFinish = nFinish + GetTmpValue(taskName, TmpType.Collect);
	end;
	if GetTmpValue(taskName, TmpType.TalkNpc) ~= nil then
		nOrder = nOrder + 1;
		nTalkNpc = 1;
	end;
	
	if nOrder>1 then
		if nFinish + 1 == nOrder then
			CDebug:MessageOut(taskName.." nhiệm vụ có thể hoàn thành");
			return 1;
		else
			return nil;
		end;
	else
		return 1;
	end;

end;


-- 构造任务选择对话
function CreateTalkTask()

local nNpcIndex = GetLastDiagNpc();
local NpcName  = ""

local x, y, subworld = GetNpcPos(nNpcIndex);
local mapName = SubWorldName(subworld);

local aryTask = EnumTaskList();

local aryTaskText = {"Ngươi đến làm gì?"};

local i=0;

	if nNpcIndex==nil then return 0; end;

	if aryTask==nil then return 0; end;
	
	NpcName = GetNpcName(nNpcIndex);
	
	for i=1, getn(aryTask) do
		if OnTaskNpcTalk(NpcName, mapName, aryTask[i])==1 then
			rawset(aryTaskText,
					getn(aryTaskText)+1,
					"Ta đến để"..GetTaskEventName(aryTask[i]).." /#ShowTaskSay("..TaskNo(aryTask[i])..")");
		end;
	end;
	
	rawset(aryTaskText, getn(aryTaskText)+1, "tiếp tục nói chuyện trước đây/NpcDialog");
	
	if getn(aryTaskText)>2 then
		SelectSay(aryTaskText);
		return 1;
	else
		return 0;
	end;

end;


-- 将一个传进来的物品索引转换成一个 STRING 的 KEY，以及返回等级和五行
function TranKey(nIndex)

local nGenre,nDetail,nParticular,nLevel,nGoodsFive,nLuck = GetItemProp(nIndex);
local nQuality = GetGlodEqIndex(nIndex);

local strKey = "";

	if nQuality==0 or nQuality<0 then
	
		strKey = tostring(nQuality)..","..
			     tostring(nGenre)..","..
			     tostring(nDetail)..","..
			     tostring(nParticular);
	
	else
		strKey = tostring(nQuality)..","..
			     tostring(0)..","..
			     tostring(0)..","..
			     tostring(0);	
	end;

	return strKey, nLevel, nGoodsFive;

end;


-- 转换一个物品的标识为数字，如果其为 n 或者是 nil 则返回 -1
function TranItemNumber(num)

	if num=="n" or num=="" or num==nil then
		return -1;
	end;
	
	return tonumber(num);

end;


-- 强制将一个变量转换成合法的字符串
function TranEnableString(strMain)

	if strMain==nil then
		return "";
	else
		return strMain;
	end;

end;


-- 枚举当前正在进行的任务，返回一个任务名数组
function EnumTaskList()

local aryTask = {}

-- 获取第一个任务名
local taskName = FirstTask();

	-- 如果当前没有任务则直接返回
	if taskName==nil then return nil; end;
	
	rawset(aryTask, getn(aryTask)+1, taskName);
	
	while (taskName~=nil) do
		taskName = NextTask();
		rawset(aryTask, getn(aryTask)+1, taskName);
	end;
	
	return aryTask;

end;


-- 同步任务系统所占用的所有变量
function SyncTaskSystemValus()

local nStart, nEnd = 2000, 2300; -- 开始和结束的范围
local i=0;

	for i=nStart, nEnd do
		SyncTaskValue(i);
	end;

end;


-- 任务系统的写入 LOG 过程
function WriteTaskLog(strMain)

	-- 如果是空值则不写入
	if strMain==nil then return end;

	WriteLog(" [Hệ thống nhiệm vụ]"..date(" [%y năm %m tháng %d ngày  %H giờ %M phút]").." [mật mã:"..GetAccount().."] [nhân vật:"..GetName().."]"..strMain);
end;


function Task_Exit()

end;