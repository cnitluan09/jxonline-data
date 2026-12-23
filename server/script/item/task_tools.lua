
-- ====================== 文件信息 ======================

-- 剑侠情缘online 任务系统工具脚本
-- Edited by peres
-- 2005/07/29 PM 12:30

-- 烟花。那一夜的烟花。
-- 她记得他在大雨的人群中，站在她的背后拥抱住她。
-- 他温暖的皮肤，他熟悉的味道。烟花照亮她的眼睛。
-- 一切无可挽回……

-- ======================================================

-- 同伴系统的支持
IncludeLib("PARTNER");

-- 任务系统库支持
IncludeLib("TASKSYS");

-- 读入任务系统头文件，包含随机任务
Include("\\script\\task\\system\\task_main.lua");

strTitle        = "<color=green>Cẩm nang nhiệm vụ<color>:";
strTitle_Normal = strTitle.."Bạn muốn xem nhiệm vụ nào?<enter>"
strTitle_None   = strTitle.."Bạn hiện chưa làm nhiệm vụ nào.";
strPublic       = "<color=green>Cẩm nang nhiệm vụ<color>:"

-- 将 main() 改成 main_back 即可将整个工具禁用
function main_back()

Say(strTitle.."Bạn muốn làm nhiệm vụ nào trong cẩm nang nhiệm vụ này không?",7,
	"Xem mình hiện đang làm nhiệm vụ nào./ShowEventMain",
	"bằng tay bắt đầu một nhiệm vụ đã tồn tại/MenuStartTask",
	"Ngẫu nhiên nhận được một nhiệm vụ bạn đồng hành/MenuGetRandomTask",
	"Nhận được một nhiệm vụ có tất cả vật phẩm cần thiết/MenuGetTaskItem",
	"Sẽ trở về trạng thái ban đầu/MenuSetTaskClearn",
	"Sẽ xóa toàn bộ các nhiệm vụ /MenuSetEventClearn",
	"Đóng/Task_Exit");

return 1;

end;

-- 玩家选择查看事件，在下面列出所有正在进行的事件供玩家选择
function ShowEventMain()

local i=0;
local aryEvent = EnumEventList();
local aryTalkText = {strTitle_Normal};

	if aryEvent==nil then
		Say(strTitle_None, 0);
		return
	end;
	
	for i,j in aryEvent do
		rawset(aryTalkText,
				getn(aryTalkText)+1,
				TaskEvent(i, 1, 1).."/#ShowEventDetail("..i..")");
	end;
	
	rawset(aryTalkText, getn(aryTalkText)+1, "Đóng/OnTaskExit");
	
	SelectSay(aryTalkText);
	
	return 1;


end;


function ShowEventDetail(nEventID)

local aryTask = EnumEventTask(nEventID);
local strMain = {strTitle.."Dưới đây là<color=yellow>"..TaskEvent(nEventID, 1, 1).."<color>Tình trạng chi tiết:<enter><enter>"} -- ẩẻẻủÁé±ớìệãỷ´đ

local i=0;


	for i=1, getn(aryTask) do
		strMain[1] = strMain[1]..GetTaskText(TaskName(aryTask[i]), 1, 3)..GetTaskStatusText(aryTask[i]).."<enter>";
	end;
	
	rawset(strMain, getn(strMain)+1, "Xóa nhiệm vụ này/#_ClearnTaskState("..nEventID..")");
	rawset(strMain, getn(strMain)+1, "Trở lại thanh menu chính/main");
	rawset(strMain, getn(strMain)+1, "Đóng/OnTaskExit");
	
	SelectDescribe(strMain);

end;


-- 枚举出当前正在进行的事件
function EnumEventList()

local aryTask  = EnumTaskList(); -- 取得当前正在进展的任务
local aryEvent = {}
local i=0;

	if aryTask==nil then return nil; end;
	
	for i=1, getn(aryTask) do
		rawset(aryEvent,
				GetTaskEventID(aryTask[i]),
				1);
	end;
	
	return aryEvent;

end;


-- 枚举出一事件所包含的任务，返回一个数组
function EnumEventTask(nEventID)

local aryTask = {};

local nEvent = GetEventTaskCount(nEventID);

	CDebug:MessageOut("Có được:"..nEventID.." số nhiệm vụ là:"..nEvent);

local i=0;

	if nEvent==0 then return nil; end;
	
	for i=1, nEvent do
		CDebug:MessageOut("Đang nhập số nhiệm vụ:"..TaskNo(GetEventTask(nEventID, i)));
		rawset(aryTask,
				getn(aryTask)+1,
				TaskNo(GetEventTask(nEventID, i))
				);
	end;
	
	return aryTask;

end;


-- 选择手动开始一个任务
function MenuStartTask()
	AskClientForString("_StartTask", "", 1, 20, "Nhập số thứ tự hoặc tên nhiệm vụ:");
end;


-- 回调函数，手动开始一个新任务
function _StartTask(taskName)

-- 如果是数字则把它变成任务名称
if tonumber(taskName)~=nil then
	taskName = TaskName(taskName);
end;

	SetTaskStatus(taskName, 0);
	CloseTask(taskName);
	ApplyTask(taskName);
	
end;


-- 随机选择一个同伴随机任务
function MenuGetRandomTask()

local partnerindex,partnerstate = PARTNER_GetCurPartner()       -- 获得召唤出同伴的index,同伴状态为召出或为不召出
local nResult = 0;

	if partnerindex==0 or partnerstate==0 then
		Msg2Player(strPublic.."<color=yellow>Không có gọi đồng hành không nhận được nhiệm vụ ngẫu nhiên!<color>");
		return
	end;
	
	nResult = initRandomTask();
		
	if nResult==0 then
		CDebug:MessageOut("Tùy theo nhiệm vụ bạn sẽ chọn số ID tương ứng!");
	end;

end;


-- 回调函数，清空一个事件所有任务的状态，包括临时变量
function _ClearnTaskState(nEventID)

local aryTask = EnumEventTask(nEventID);

if aryTask==nil then return end;

	for i=1, getn(aryTask) do
		CDebug:MessageOut("Đang xóa"..TaskName(aryTask[i]).."Trạng thái nhiệm vụ ");
		SetTaskStatus(TaskName(aryTask[i]), 0);
		CloseTask(TaskName(aryTask[i]));
	end;

	Say(strTitle.."Bạn đã xóa hết<color=yellow>"..TaskEvent(nEventID, 1, 1).."<color>phân tích toàn bộ nhiệm vụ ", 0);

end;



-- 得到一个任务所需要的所有物品
function MenuGetTaskItem()
	AskClientForString("_GetTaskItem", "", 1, 20, "Xin hãy nhập mật khẩu:");
end;


-- 回调函数：得到一个任务所需要的所有物品
function _GetTaskItem(taskID, nIndex)

local taskName = TaskName(taskID);

	-- 如果传入的是特殊字符 9999 的话则直接取随机任务当前的
	if tonumber(taskID)==9999 then taskName=TaskName(GetTask(1301)); end;

-- 检查此任务是找黄金装备还是找普通物品
local checkType = GetTaskCollectType(taskName);

-- 任务需要寻找的物品列表
local aryOrgCollect = {};

-- 任务所要的物品编号
local w_Genre, w_Detail, w_Particular, w_Level, w_GoodsFive, w_GoodsNum, w_DelGoods, w_Quality = 0,0,0,0,0,0,0,0;
	
local i,j,k=0,0,0;

	-- 获取需要寻找的物品列表
	if checkType>=1 then
		aryOrgCollect = GetTaskCollectRow(taskName);
	else
		Say("Nhiệm vụ đó không cần thu thập vật phẩm!", 0);
		return
	end;

	-- 如果收集的是普通装备
	if checkType==1 then
	
		-- 获取传进来的物品列表
		for j, k in aryOrgCollect do
		
				-- 用自定义的转换数字函数来转换表格里的数字标识
				w_Genre      = TranItemNumber(TaskEntity(taskName, j, Entity.Goods_Genre_Row));
				w_Detail     = TranItemNumber(TaskEntity(taskName, j, Entity.Goods_Detail_Row));
				w_Particular = TranItemNumber(TaskEntity(taskName, j, Entity.Goods_Particular_Row));
				w_Level      = TranItemNumber(TaskEntity(taskName, j, Entity.Goods_Level_Row));
				w_GoodsFive  = TranItemNumber(TaskEntity(taskName, j, Entity.Goods_GoodsFive_Row));
				w_GoodsNum   = TranItemNumber(TaskEntity(taskName, j, Entity.Goods_GoodsNum_Row));
				w_DelGoods   = TranItemNumber(TaskEntity(taskName, j, Entity.Goods_DelGoods_Row));
				
				if w_Level==-1 then w_Level=1; end;
				if w_GoodsFive==-1 then w_GoodsFive=0 end;
				
				for i=1, w_GoodsNum do
					AddItem(w_Genre, w_Detail, w_Particular, w_Level, w_GoodsFive, 0, 0);
				end;
				
		end;
		
	else
	
		-- 获取传进来的物品列表
		for j, k in aryOrgCollect do
		
			w_Quality    = TranItemNumber(TaskEntity(taskName, j, Entity.Goods_Quality_Row));
			w_GoodsNum   = TranItemNumber(TaskEntity(taskName, j, Entity.Goods_GoodsNum_Row));

				for i=1, w_GoodsNum do
					AddGoldItem(0, w_Quality);
				end;
				
		end;
		
	end;
	
end;



-- 将一个任务设置成还未开始的状态
function MenuSetTaskClearn()
	AskClientForString("_SetTaskClearn", "", 1, 20, "Xin hãy nhập mật khẩu:");
end;


function _SetTaskClearn(taskID, nIndex)

	if TaskName(taskID)==0 or TaskName(taskID)==nil then
		Say(strTitle.."Mật khẩu này không đúng!", 0);
		return
	end;

	SetTaskStatus(TaskName(taskID), 0);
	CloseTask(TaskName(taskID));
	
	Say(strTitle.."Bạn nhận được<color=yellow>"..TaskName(taskID).."<color>Trở về trạng thái ban đầu", 0);

end;


-- 将一个事件里所有的任务都清空
function MenuSetEventClearn()
	AskClientForString("_SetEventClearn", "", 1, 20, "Xin hãy nhập mật khẩu:");
end;


function _SetEventClearn(eventID, nIndex)

local nEvent = GetEventTaskCount(eventID);

	if nEvent==0 then
		Say(strTitle.."Mật khẩu này không đúng!", 0);
		return
	end;

	_ClearnTaskState(eventID);
end;


-- 用字符串表示一个任务的状态
function GetTaskStatusText(nTaskID)

local aryText = {
	[0]=" - <color=red>chưa bắt đầu<color>",
	[1]=" - <color=green>Tiến hành<color>",
	[2]=" - <color=yellow>Đã hoàn thành<color>",
	[3]=" - <color=yellow>Đã nhận quà tặng<color>",
}

	return aryText[GetTaskStatus(TaskName(nTaskID))];
	
end;