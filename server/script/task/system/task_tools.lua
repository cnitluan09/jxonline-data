
-- ====================== 文件信息 ======================

-- 剑侠情缘online 任务系统工具脚本
-- Edited by peres
-- 2005/07/29 PM 12:30

-- 烟花。那一夜的烟花。
-- 她记得他在大雨的人群中，站在她的背后拥抱住她。
-- 他温暖的皮肤，他熟悉的味道。烟花照亮她的眼睛。
-- 一切无可挽回……

-- ======================================================

-- 任务系统库支持
IncludeLib("TASKSYS");

-- 读入数据定义头文件
Include("\\script\\task\\system\\task_head.lua");

-- 读入 DEBUG 输出处理文件
Include("\\script\\task\\system\\task_debug.lua");

strTitle        = "<color=green>Cẩm nang nhiệm vụ<color>:";
strTitle_Normal = strTitle.."Bạn muốn xem nhiệm vụ nào?<enter>"
strTitle_None   = strTitle.."Bạn hiện chưa làm nhiệm vụ nào.";


function main()

Say(strTitle.."Bạn muốn làm nhiệm vụ nào trong cẩm nang nhiệm vụ này không?",4,
	"Xem mình hiện đang làm nhiệm vụ nào./ShowEventMain",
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
	
	rawset(aryTalkText, getn(aryTalkText)+1, "Đóng/Task_Exit");
	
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
	rawset(strMain, getn(strMain)+1, "Đóng/Task_Exit");
	
	SelectSay(strMain);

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