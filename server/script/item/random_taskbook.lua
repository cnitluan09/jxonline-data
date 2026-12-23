
-- ====================== 文件信息 ======================

-- 剑侠情缘online 随机任务任务卷轴触发脚本
-- Edited by peres
-- 2005/09/01 PM 16:40

-- 只有他和她两个人
-- 他们相爱
-- 她记得
-- 他的手抚摩在她的皮肤上的温情
-- 他的亲吻像鸟群在天空掠过
-- 他在她身体里面的暴戾和放纵
-- 他入睡时候的样子充满纯真
-- 她记得，清晨她醒过来的一刻，他在她的身边
-- 她睁着眼睛，看曙光透过窗帘一点一点地照射进来
-- 她的心里因为幸福而疼痛

-- ======================================================

-- 任务系统库支持
IncludeLib("TASKSYS");

-- 同伴系统的支持
IncludeLib("PARTNER");

-- 读入任务系统头文件，包含随机任务
Include("\\script\\task\\system\\task_main.lua");

strPublic       = "<color=green>Mật đồ nhiệm vụ<color>:";

function main(nIndex)

local partnerindex,partnerstate = PARTNER_GetCurPartner()       -- 获得召唤出同伴的index,同伴状态为召出或为不召出

local nTaskID = GetItemMagicLevel(nIndex, 1);

local nNowTaskID = GetTask(ID_RANDOMBOOK);  -- 获取当前卷轴任务的 ID

local nTaskState = 0;  -- 当前卷轴任务的状态

	if (GetProductRegion() == "cn") then
		-- 判断是否召唤出同伴
		if partnerindex==0 or partnerstate==0 then
			Msg2Player(strPublic.."<color=yellow>Bạn không có đồng hành triệu gọi không thể đọc nội dung trong mật đồ.<color>");
			return 1;
		end;
	end;
	
	-- 判断每天 8 次的限制是否符合
	if checkTaskBookEnable()~=1 then
		Msg2Player(strPublic.."<color= vạnhite>Bạn hôm nay quá mệt rồi, để ngày mai làm tiếp nhiệm vụ đi!<color>");
		return 1;
	end;
	
	
	if nNowTaskID ~= 0 then
		nTaskState = GetTaskStatus(TaskName(GetTask(ID_RANDOMBOOK)));
	end;
	
	if nTaskState>0 and nTaskState<3 then
		Say("<color=green>Mật đồ nhiệm vụ<color>: Hiện tại bạn chưa hoàn thành mật đồ nhiệm vụ, bạn xác định làm nhiệm vụ mới không?",
			2,
			"Phải, ta muốn bỏ qua mật đồ nhiệm vụ trước đó/#_confirmRandomBookTask("..nIndex..")",
			"Không phải, đợi một lát đã!/OnTaskExit");
		return 1;
	else
		
		-- 清空任务卷轴里面记载的任务，否则不能用任务引擎开始
		SetTaskStatus(TaskName(nTaskID), 0);
		local nResult = CloseTask(TaskName(nTaskID));

		-- 存储物品 INDEX 在任务变量中
		SetTask(ID_RANDOMBOOKTEMP, nIndex)		
		
		ApplyTask( TaskName(nTaskID) );

		if nResult~=1 then
			WriteTaskLog("[Trạng thái dị thường] ở Task ID:"..nTaskID..", không được đóng lại đúng cách! Process là: TaskBook Main().");
		end;
		
		return 1;
	end;

end;


-- 确认接受卷轴任务
function _confirmRandomBookTask(nIndex)

local nTaskID = GetItemMagicLevel(nIndex, 1);

	-- 清空当前正在做的卷轴任务
	SetTaskStatus(TaskName(GetTask(ID_RANDOMBOOK)), 0);
	CloseTask(TaskName(GetTask(ID_RANDOMBOOK)));

	-- 清空任务卷轴里面记载的任务，否则不能用任务引擎开始
	SetTaskStatus(TaskName(nTaskID), 0);
	local nResult = CloseTask(TaskName(nTaskID));
	
	-- 存储物品 INDEX 在任务变量中
	SetTask(ID_RANDOMBOOKTEMP, nIndex)
	
	ApplyTask( TaskName(nTaskID) );
	
	if nResult~=1 then
		WriteTaskLog("[Trạng thái dị thường] ở Task ID:"..nTaskID..", không được đóng lại đúng cách! Process là: _confirmRandomBookTask, tham số đưa vào là:"..nIndex);
	end;
	
	return
	
end;