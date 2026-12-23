
-- ====================== 文件信息 ======================

-- 剑侠情缘online 越南版完美安邦脚本头文件
-- Edited by bel
-- 2008/05/07 AM 11:02

-- ======================================================

IncludeLib("ITEM");						-- 物品库支持
IncludeLib("TASKSYS");					-- 任务系统库支持
Include("\\script\\lib\\equipex.lua");	-- 读入生成相似装备支持的头文件
Include("\\script\\task\\system\\task_debug.lua");		-- 读入 DEBUG 输出处理文件
Include("\\script\\task\\system\\task_head.lua");		-- 读入WriteTaskLog信息

ID_EQUIPEX_TASK		= 2536;             -- 记录安邦任务的流程
ID_EQUIPEX_FINISH	= 2540;             -- 记录安邦任务的完成状态
ID_EQUIPEX_TOTAL  	= 2541;             -- 记录安邦任务是否全部完成
ID_EQUIPEX_TASK_RANDOMSEED	= 2539;  	-- 记录黄金的随机种子

GLB_EQUIPEX_CLOSE 	= 1244  			-- 紧急关闭用的临时变量
TASK_CHECKITEM_NUM 	= 202;				-- 用于临时记录的物品 ID 总数
TAKS_CHECKITEM_MAX 	= 20;				-- 用于临时记录的物品 ID 最大数
TASK_CHECKITEM_START 		= 203;		-- 用于临时记录的物品 ID 起始变量号
NUM_PAY_TOPITEMTOPERFECT	= 1000;		-- 极品的安邦打造成完美的收费，单位（万）
NUM_PAY_PERFECTITEM_REVERT 	= 500;


-- 普通的安邦索引
aryItem = {
	--   完美的序号  普通的序号  完美的文字描述   普通的文字描述   需要固定的属性
	[1]	= {211, 165, "An bang Hoàn mỹ - Cúc hoa thạch chỉ hoàn", "An Bang Cúc Hoa Thạch Chỉ hoàn", 105},
	[2] = {213, 167, "An bang Hoàn mỹ - Kê huyết thạch giới chỉ", "An Bang Kê Huyết Thạch Giới Chỉ ", 102},
	[3] = {210, 164, "An bang Hoàn mỹ - Băng tinh thạch hạng liên", "An Bang Băng Tinh Thạch Hạng Liên", 114},
	[4] = {212, 166, "An bang Hoàn mỹ - Điền hoàng thạch ngọc bội", "An Bang Điền Hoàng Thạch Ngọc Bội", 101},
}

-- 极品的安邦索引
aryTopItem = {
	--   完美的序号  普通的序号  完美的文字描述   普通的文字描述
	[1]	= {425, 409, "[Hoàn Mỹ] Cực Phẩm An Bang Cúc Hoa Thạch Chỉ Hoàn", "[Cực phẩm] An Bang Cúc Hoa Thạch Chỉ Hoàn"},
	[2] = {427, 411, "[Hoàn Mỹ] Cực Phẩm An Bang Kê Huyết Thạch Giới Chỉ", "[Cực phẩm] An Bang Kê Huyết Thạch Giới Chỉ"},
	[3] = {424, 408, "[Hoàn Mỹ] Cực Phẩm An Bang Băng Tinh Thạch Hạng Liên", "[Cực phẩm] An Bang Băng Tinh Thạch Hạng Liên"},
	[4] = {426, 410, "[Hoàn Mỹ] Cực Phẩm An Bang Điền Hoàng Thạch Ngọc Bội", "[Cực phẩm] An Bang Điền Hoàng Thạch Ngọc Bội"},	
}

aryNeedItem = {
	--      物品名称          总类  分类  细类  等级  五行  黄金  数量  随机种子记录
	[1] = {{"2 Cúc Hoa Thạch",        4,   963,    1,   -1,   -1,    0,   2,    0},
		   {"1 Băng Thạch Kết Tinh",      4,   967,    1,   -1,   -1,    0,   1,    0},
		   {"10 Lam Thủy Tinh",       4,   238,    1,   -1,   -1,    0,   10,   0},
		   {"An Bang Cúc Hoa Thạch Chỉ hoàn", 0,   0,      0,   -1,   -1,  165,   1,    1}},
		   	
	[2] = {{"2 Băng Thiềm Tơ",        4,   965,    1,   -1,   -1,    0,   2,    0},
		   {"3 Kê Huyết Thạch",        4,   966,    1,   -1,   -1,    0,   3,    0},
		   {"10 Lục Thủy Tinh",       4,   240,    1,   -1,   -1,    0,   10,   0},
		   {"An Bang Kê Huyết Thạch Giới Chỉ ", 0,   0,      0,   -1,   -1,  167,   1,    1}},
		   	
	[3] = {{"2 Mã Não",          4,   964,    1,   -1,   -1,    0,   2,    0},
		   {"1 Mảnh thiên thạch",      4,   968,    1,   -1,   -1,    0,   1,    0},
		   {"5 Tử Thủy Tinh",        4,   239,    1,   -1,   -1,    0,   5,    0},
		   {"1 Thần Bí Khoáng Thạch",      6,   1,    398,   -1,   -1,    0,   1,    0},
		   {"An Bang Băng Tinh Thạch Hạng Liên", 0,   0,      0,   -1,   -1,  164,   1,    1}},
		   	
	[4] = {{"10 Điền Hoàng Thạch",       4,   969,    1,   -1,   -1,    0,   10,   0},
		   {"1 Tín sứ Kim bài",     6,   1,    888,   -1,   -1,    0,   1,    0},
		   {"1 Huyền tinh cấp 8",       6,   1,    147,    8,   -1,    0,   1,    0},
		   {"An Bang Điền Hoàng Thạch Ngọc Bội", 0,   0,      0,   -1,   -1,  166,   1,    1}},
}


function main_talk()
	
	local nTask = equipexTaskState();
	local nFinish = GetTask(ID_EQUIPEX_FINISH);
	
	local aryTalk = {};
	
	if GetGlbValue(GLB_EQUIPEX_CLOSE)==1 then
		Say("Thợ rèn thần bí: Hôm nay ta mệt rồi, đợi lần sau ta sẽ giúp ngươi!", 0);
		return
	end;
	
	tinsert(aryTalk, "<dec><npc>Lão phu có thể giúp gì về trang bị An bang Hoàn mỹ?");
	
	if nTask>=4 and nFinish==1 then
		tinsert(aryTalk, "Ta muốn ông giúp ta tiếp tục chế tạo bộ An bang./ib_nexttask_talk");
	else
		tinsert(aryTalk, "Ta muốn tiến hành chế tạo bộ An bang Hoàn mỹ/main_task_talk");
	end;
	
	if GetTask(ID_EQUIPEX_TOTAL)==1 then
		tinsert(aryTalk, "Ta muốn phục hồi lại bộ An bang Hoàn mỹ/ib_nexttask_revert");
	end;
	
--	tinsert(aryTalk, "我拥有[极品的]安邦首饰，你帮我强化吧/top_equipex_dialog");
--	tinsert(aryTalk, "我拥有[极品的]完美安邦首饰，你帮我还原吧/top_revert_dialog");
	tinsert(aryTalk, "Rời khỏi/OnExit");
	
	CreateTaskSay(aryTalk);
end;


function main_task_talk()
	local nTask = equipexTaskState();
	local nFinish = GetTask(ID_EQUIPEX_FINISH);
	if nTask==0 then
		CreateTaskSay({"<dec><npc>Xem như là có duyên, ta sẽ giúp ngươi hoàn thành.",
					   "Bắt đầu nhiệm vụ An bang Hoàn mỹ/main_task_001",
					   "Rời khỏi/OnExit"});
	end;
	
	if nTask>0 and nTask<=4 and nFinish==0 then
		main_task_give();
	end;
	
	if nTask>0 and nTask<4 and nFinish==1 then
		if nTask==1 then main_task_002(); end;
		if nTask==2 then main_task_003(); end;
		if nTask==3 then main_task_004(); end;
	end;
	
end;



function main_task_001()
	SetTask(ID_EQUIPEX_TASK, 1);
	SetTask(ID_EQUIPEX_FINISH, 0);
	CreateTaskSay({"<dec><npc>Đầu tiên là chế tạo {{An bang cúc hoa thạch chỉ hoàn}}. Hãy giúp ta đi tìm {{2 Cúc Hoa Thạch}} và {{1 Băng Thạch Kết Tinh}}, và {{10 Lam Thủy Tinh}}, nghe đồn rằng những thứ này có bán tại Kỳ Trân Các, ngươi hãy đi xem, dĩ nhiên không thể thiếu {{An bang cúc hoa thạch chỉ hoàn}} của ngươi nữa.",
				   "Hiểu rồi/OnExit"});	
end;

function main_task_002()
	SetTask(ID_EQUIPEX_TASK, 2);
	SetTask(ID_EQUIPEX_FINISH, 0);
	CreateTaskSay({"<dec><npc>Tiếp theo là chế tạo {{An bang kê huyết thạch giới chỉ }}, hãy giúp ta đi tìm {{2 Băng Thiềm Tơ}}, {{3 Kê Huyết Thạch}}, và {{10 Lục Thủy Tinh}}. Nghe đồn rằng những thứ này có bán tại Kỳ Trân Các, ngươi hãy đi xem, dĩ nhiên không thể thiếu {{An bang kê huyết thạch giới chỉ }}.",
				   "Hiểu rồi/OnExit"});	
end;

function main_task_003()
	SetTask(ID_EQUIPEX_TASK, 3);
	SetTask(ID_EQUIPEX_FINISH, 0);
	CreateTaskSay({"<dec><npc>Tiếp theo là chế tạo {{An bang băng tinh thạch hạng liên}}, hãy giúp ta đi tìm {{2 Mã Não}} và {{1 Mảnh thiên thạch}}, và {{5 Tử Thủy Tinh}} và {{1 Thần bí khoáng thạch}}, Nghe đồn rằng những thứ này có bán tại Kỳ Trân Các, ngươi hãy đi xem, dĩ nhiên không thể thiếu {{An bang băng tinh thạch hạng liên}}.",
				   "Hiểu rồi/OnExit"});	
end;

function main_task_004()
	SetTask(ID_EQUIPEX_TASK, 4);
	SetTask(ID_EQUIPEX_FINISH, 0);
	CreateTaskSay({"<dec><npc>Cuối cùng là chế tạo {{An bang điền hoàng thạch ngọc bội}}. Hãy giúp ta đi tìm {{10 Điền Hoàng Thạch}}, {{1 Tín sứ kim bài}} và {{1 Huyền tinh cấp 8}}, và dĩ nhiên không thể thiếu {{An bang điền hoàng thạch ngọc bội}}.",
				   "Hiểu rồi/OnExit"});	
end;

function main_task_give()
	local nTask = equipexTaskState();
	
	local aryTaskNeed = {}; 
	
	if nTask>0 and nTask<=4 then
		aryTaskNeed = aryNeedItem[nTask];
	end;
	
	local szTask = "";
	local i=0;
	
	for i=1, getn(aryTaskNeed) do
		szTask = szTask.."<color=yellow>"..aryTaskNeed[i][1].."<color><enter>";
	end;
	
	local szTalk = {};
	tinsert(szTalk, "<dec><npc>Ngươi đã thu thập đầy đủ chưa?<enter><enter>"..szTask);
	tinsert(szTalk, "Giao nguyên liệu chế tạo An bang Hoàn mỹ/giveTaskNeedDialog");
	if GetTask(ID_EQUIPEX_TOTAL)==1 then
		tinsert(szTalk, "Ta không muốn tiếp tục chế tạo nữa./ib_nexttask_cancel");
	end;
	tinsert(szTalk, "Rời khỏi/OnExit");
	
	CreateTaskSay(szTalk);
end;


-- 每一步任务完成时的处理
function main_task_finish()
	
	local nTask = equipexTaskState();
	local nRandomSeed = 0;
	local nGold = 0;
	
	local nItem = GetTaskTemp(TASK_CHECKITEM_NUM);
	local nResult = 0;  -- 是否删除物品正确
	local i=0;

	-- 删除任务所需要的物品
	for i=1, nItem do
		nResult = RemoveItemByIndex(GetTaskTemp(TASK_CHECKITEM_START + i - 1));
		
		-- 异常处理，如果有删除不成功，则直接将任务变成还没完成
		if nResult~=1 then
			Say("Nhiệm vụ phát sinh lỗi, không thể hoàn thành!", 0);
			return
		end;
		
	end;
			
	if nTask>0 and nTask<=4 then
		
		nGold = aryItem[nTask][1];
		
		nRandomSeed = GetTask(ID_EQUIPEX_TASK_RANDOMSEED);
		
		-- AddItemEx 指令需要将黄金序号 -1
		AddItemEx(4, nRandomSeed, 1, 0, nGold - 1, 0, 0, 0, 0, 0);
		
		CDebug:MessageOut("Chế tạo thành công 1 món An bang hoàn mỹ, mã số:"..nGold.." Nhiệm vụ ngẫu nhiên:"..nRandomSeed);
		WriteTaskLog("Chế tạo thành công 1 món An bang hoàn mỹ, mã số:"..nGold.." Nhiệm vụ ngẫu nhiên:"..nRandomSeed);
		
	end;
	
	SetTask(ID_EQUIPEX_FINISH, 1);
	
	Msg2Player("Chúc mừng bạn đã nhận được: <color=yellow>"..aryItem[nTask][3].."<color>!");
	
	-- 如果所有任务均完成，则无论如何都将任务置为最后一步已经完成状态
	if GetTask(ID_EQUIPEX_TOTAL)==1 then
		SetTask(ID_EQUIPEX_TASK, 4);
	end;
	
	if nTask==4 then
		SetTask(ID_EQUIPEX_TOTAL, 1);
	end;
	
end;


function equipexTaskState()
	return GetTask(ID_EQUIPEX_TASK);
end;


function giveTaskNeedDialog()
	GiveItemUI("Giao vật phẩm cho thợ rèn", "Hãy đặt các nguyên liệu cần thiết vào!", "checkTaskNeed", "OnExit");
end;


function checkTaskNeed(nCount)
	local aryTaskNeed = aryNeedItem[equipexTaskState()];

	-- 任务所需要物品的 MAP
	local aryNeed = {};
	
	-- 所需要删除物品的数组
	local aryDelItem = {};		
	
	-- 任务所需要的物品总数
	local nNeed = getTaskCollectNum();

	-- 任务所要的物品编号
	local w_Genre, w_Detail, w_Particular, w_Level, w_GoodsFive, w_GoodsNum, w_DelGoods, w_Quality = 0,0,0,0,0,0,0,0;
	print(-100, w_Genre, w_Detail, w_Particular, w_Level, w_GoodsFive, w_GoodsNum, w_DelGoods, w_Quality);
	-- 玩家传进来的物品编号
	local nGenre, nDetail, nParticular, nLevel, nGoodsFive, nQuality, nLuck, nIndex = 0,0,0,0,0,0,0,0;
	print(1000, nGenre, nDetail, nParticular, nLevel, nGoodsFive, nQuality, nLuck, nIndex);
	-- 如果物品需要记录随机种子，则记录序号
	local nRandomSeedRecord = 0;
	
	local nRandomSeed = 0;
	
	local tmpNeedKey, tmpNeedLevel, tmpNeedFive = "", 0, 0;
	local tmpGetKey, tmpGetLevel, tmpGetFive = "", 0, 0;
	
	-- 真实的物品数量
	local nRealCount, nCheckCount = 0, 0;
	
	local i,j,k=0,0,0;
	
	for i=1, nCount do
		local nItemIndex	= GetGiveItemUnit(i)
		nRealCount = nRealCount + GetItemStackCount(nItemIndex);
	end;
	
	-- 如果物品数量与要找的数量不符，直接返回
	if nRealCount ~= nNeed then
		Say("Số lượng vật phẩm bạn để vào không chính xác!", 0);
		return 0;
	end;
	
	-- 构造任务所需要物品的 MAP
	for i=1, getn(aryTaskNeed) do
		
		w_Genre      = aryTaskNeed[i][2];
		w_Detail     = aryTaskNeed[i][3];
		w_Particular = aryTaskNeed[i][4];
		w_Level      = aryTaskNeed[i][5];
		w_GoodsFive  = aryTaskNeed[i][6];
		w_GoodsNum   = aryTaskNeed[i][8];
		
		w_Quality    = aryTaskNeed[i][7];
		
		nRandomSeedRecord = aryTaskNeed[i][9];
		
		if w_Quality==-1 then w_Quality=0; end;
		
		if w_Quality>0 then
			w_Genre = 0;w_Detail = 0;w_Particular = 0;
		end;

		tmpNeedKey = tostring(w_Quality)..","..
					 tostring(w_Genre)..","..
					 tostring(w_Detail)..","..
					 tostring(w_Particular);
		
		-- 如果没有这个 MAP KEY 则初始化
		if aryNeed[tmpNeedKey] then
			tinsert(aryNeed[tmpNeedKey], {w_Level, w_GoodsFive, w_GoodsNum, w_DelGoods, nRandomSeedRecord});
		else
			aryNeed[tmpNeedKey]={};
			tinsert(aryNeed[tmpNeedKey], {w_Level, w_GoodsFive, w_GoodsNum, w_DelGoods, nRandomSeedRecord});
		end;
		CDebug:MessageOut("Số vật phẩm tạo thành: ["..tmpNeedKey.."]:"..w_Level..","..w_GoodsFive..","..w_GoodsNum..","..w_DelGoods);
	end;
	
	
	for i=1, nCount do
		
		nIndex = GetGiveItemUnit(i);
		
		tmpGetKey, tmpLevel, tmpFive = TranKey(nIndex);
		CDebug:MessageOut("Kiểm tra vật phẩm:"..tmpGetKey);
		nCheckCount = GetItemStackCount(nIndex);
		
		local bCorrect = 0;
		if aryNeed[tmpGetKey] then
			for j=1, getn(aryNeed[tmpGetKey]) do
				
				CDebug:MessageOut("Kiểm tra vật phẩm:"..tmpGetKey);
			
				-- 如果任务物品不需要判断五行或者等级的
				if aryNeed[tmpGetKey][j][1]==-1 then tmpLevel=-1; end;
				if aryNeed[tmpGetKey][j][2]==-1 then tmpFive=-1; end;
				
				CDebug:MessageOut("Tham số vật phẩm:"..tmpGetKey.."level:"..tmpLevel.."  five:"..tmpFive);
				CDebug:MessageOut("Tham số nhiệm vụ:"..tmpGetKey.."level:"..aryNeed[tmpGetKey][j][1].."  five:"..aryNeed[tmpGetKey][j][2]);
				
				-- 如果相对应的 KEY 的五行和等级都符合的话
				if aryNeed[tmpGetKey][j][1]==tmpLevel and aryNeed[tmpGetKey][j][2]==tmpFive then
					
					-- 如果符合条件的物品需要记录随机种子，则记录
					-- 记录的格式为：[任务名][随机种子序号][随子种子数]
					if aryNeed[tmpGetKey][j][5]==1 then
						
						-- 检查这件黄金是否有保质期
						local nExpiredTime = ITEM_GetExpiredTime(nIndex);
						if nExpiredTime > 0 then
							CreateTaskSay({"<dec><npc>Khách quan đặt vào không đúng trang bị ta cần!",
										   "Ta đã giao nhầm rồi!/OnExit"});
							return
						end;
						
						nRandomSeed = ITEM_GetItemRandSeed(nIndex);
						SetTask(ID_EQUIPEX_TASK_RANDOMSEED, nRandomSeed);
					end;
										
					aryNeed[tmpGetKey][j][3] = aryNeed[tmpGetKey][j][3] - nCheckCount;
					bCorrect = 1;
					CDebug:MessageOut("Kiểm tra vật phẩm:"..tmpGetKey.." Thông qua!");
					break;
				end;
			end;
		end;
		
		if (bCorrect == 1) then
			tinsert(aryDelItem, nIndex);
		else
			
			-- 清空符合条件的数组
			aryDelItem = {};
			
			Say("Vật phẩm bạn để vào không chính xác!", 0);
			return 0;
		end;
		
	end;
	
	-- 检查是不是所有的物品都正确
	for i,j in aryNeed do
		for k=1, getn(j) do
			if j[k][3]~=0 then
				Say("Vật phẩm bạn để vào không chính xác!", 0);
				return 0;
			end;
		end;
	end;
	
	-- 记录一共有多少个物品需要删除
	SetTaskTemp(TASK_CHECKITEM_NUM, getn(aryDelItem));
	
	CDebug:MessageOut("Liệt kê những vật phẩm cần loại bỏ:"..getn(aryDelItem));
	
	for i=1, getn(aryDelItem) do
		SetTaskTemp(TASK_CHECKITEM_START + i - 1, aryDelItem[i]);
		CDebug:MessageOut("Cần phải loại bỏ:"..aryDelItem[i]);
	end;
	
	-- 任务完成时的处理
	main_task_finish();
	
	return 1;

end;

-- 计算一个任务所需要的物品数量
function getTaskCollectNum()
	local aryTaskNeed = aryNeedItem[equipexTaskState()];
	local nNum = 0;
	local i=0;
	
	for i=1, getn(aryTaskNeed) do
		nNum = nNum + aryTaskNeed[i][8];
	end;
	
	return nNum;
end;


-- 将一个传进来的物品索引转换成一个 STRING 的 KEY，以及返回等级和五行
function TranKey(nIndex)

local nGenre,nDetail,nParticular,nLevel,nGoodsFive,nLuck = GetItemProp(nIndex);
CDebug:MessageOut("Kiểm tra vật phẩm aaa:"..nGenre..","..nDetail..","..nParticular);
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


-- 玩家完成一套任务后可随意进行安邦的完美
function ib_nexttask_talk()
	CreateTaskSay({"<dec><npc>Ngươi đã nhận được một bộ An bang Hoàn mỹ nhờ vào những nỗ lực đáng khích lệ. Nếu còn muốn tiếp tục chế tạo, có thể đến tìm lão phu.",
				   "Ta muốn tiếp tục chế tạo An bang hoàn mỹ - Cúc hoa thạch chỉ hoàn/#ib_nexttask_main(1)",
				   "Ta muốn tiếp tục chế tạo An bang Hoàn mỹ - Kê huyết thạch giới chỉ/#ib_nexttask_main(2)",
				   "Ta muốn tiếp tục chế tạo An bang Hoàn mỹ - Băng tinh thạch hạng liên/#ib_nexttask_main(3)",
				   "Ta muốn tiếp tục chế tạo An bang Hoàn mỹ - Điền hoàng thạch ngọc bội/#ib_nexttask_main(4)",
				   "Để ta suy nghĩ lại./OnExit"});	
end;


-- 重新给玩家开始一个任务
function ib_nexttask_main(nSelect)
	if nSelect==1 then main_task_001(); end;
	if nSelect==2 then main_task_002(); end;
	if nSelect==3 then main_task_003(); end;
	if nSelect==4 then main_task_004(); end;
end;


-- 取消任务
function ib_nexttask_cancel()
	SetTask(ID_EQUIPEX_TASK, 4);
	SetTask(ID_EQUIPEX_FINISH, 1);
	Msg2Player("<color=yellow>Bạn đã hủy bỏ lần chế tạo này<color>!");
end;


-- 玩家要还原装备的对话
function ib_nexttask_revert()
	CreateTaskSay({"<dec><npc>Vẫn không cảm thấy hài lòng sao? Thôi được, ta có thể giúp {{Khôi phục nguyên trạng}} thành {{Trang bị An bang phổ thông}}, {{Thuộc tính có thể sẽ khác chút so với trước đây}}. Khách quan nên suy nghĩ kỹ!",
				   "Ta muốn khôi phục lại An Bang Cúc Hoa Thạch Chỉ Hoàn/#ib_nexttask_revert_talk(1)",
				   "Ta muốn khôi phục lại Kê Huyết Thạch Giới Chỉ/#ib_nexttask_revert_talk(2)",
				   "Ta muốn khôi phục lại Băng Tinh Thạch Hạng Liên/#ib_nexttask_revert_talk(3)",
				   "Ta muốn khôi phục lại Băng Điền Hoàng Thạch Ngọc Bội/#ib_nexttask_revert_talk(4)",
				   "Để ta suy nghĩ lại./OnExit"});
end;

-- 还原的确认过程
function ib_nexttask_revert_talk(nId)
	CreateTaskSay({"<dec><npc>Khách quan thật sự muốn khôi phục nguyên trạng trang bị An bang này sao? Chi phí là {{300  vạn lượng}}, có đồng ý không?",
				   "Được, ta đồng ý!/#ib_nexttask_revert_dialog("..nId..")",
				   "Để ta suy nghĩ lại./OnExit"});
end;


-- 弹出给予界面
function ib_nexttask_revert_dialog(nId)
	if GetCash()<3000000 then
		CreateTaskSay({"<dec><npc><sex> xác nhận mang theo đủ {{300  vạn lượng}} chứ?", "Kết thúc đối thoại/OnExit"});
	else
		GiveItemUI("Giao trang bị An bang", "Hãy đặt"..aryItem[nId][3].." vào.", "ib_nexttask_revert_main", "OnExit");
	end;	
end;


-- 还原的主过程
function ib_nexttask_revert_main(nCount)
	
	local nIndex = 0;
	local nQuality = 0;
	local nSelect = 0;
	local nResult = 0;
	local nCreateResult = 0;
	local aryCreateIndex = {};
	local i = 0;
	
	if nCount~=1 then
		CreateTaskSay({"<dec><npc>Ta chỉ cần {{1 món}} {{Trang bị An bang}} Hoàn mỹ là đủ rồi, hãy kiểm tra lại!",
					   "Kết thúc đối thoại/OnExit"});
		return
	end;
	
	nIndex = GetGiveItemUnit(nCount);
	nQuality = GetGlodEqIndex(nIndex);
	
	for i=1, 4 do
		if nQuality==aryItem[i][1] then
			nSelect = i;
			break;
		end;
	end;
	
	if nSelect==0 then
		CreateTaskSay({"<dec><npc>Ta chỉ cần {{1 món}} {{Trang bị An bang}} Hoàn mỹ là đủ rồi, hãy kiểm tra lại!",
					   "Kết thúc đối thoại/OnExit"});
		return
	end;
	
	-- 开始产生临时装备，看看是否符合
	nCreateResult, aryCreateIndex = createLikeEquip(nIndex, aryItem[nSelect][2], aryItem[nSelect][5], 10);
	
	if nCreateResult>0 then

		-- 先删除原来的黄金装备
		nResult = RemoveItemByIndex(nIndex);
		
		-- 异常处理，删除物品不成功时
		if nResult~=1 then
			CreateTaskSay({"<dec><npc>Thật đáng tiếc, lần này ta thất bại rồi, lần sau ghé lại thử xem sao.",
						   "Kết thúc đối thoại/OnExit"});	
			WriteTaskLog("[Lỗi nghiêm trọng]Khôi phục 1 trang bị An bang thất bại:"..aryItem[nSelect][4]);
			return
		end;
		
		CDebug:MessageOut("Nhận được trị số chính xác:"..nCreateResult);
		
		AddItemByIndex(nCreateResult);
		
		WriteTaskLog("Khôi phục nguyên trạng Trang bị An bang thành công:"..aryItem[nSelect][4]);
		
		-- 删除生成的临时装备，除了正确的那个
		for i=1, getn(aryCreateIndex) do
			if aryCreateIndex[i]~=nCreateResult then
				RemoveItemByIndex(aryCreateIndex[i]);
			end;
		end;

		CreateTaskSay({"<dec><npc>Cuối cùng cũng khôi phục món {{"..aryItem[nSelect][3].."}} trở về nguyên trạng, khách quan có thể mang đi được rồi!",
				       "Kết thúc đối thoại/OnExit"});	
		-- 扣钱
		Pay(3000000);
		Msg2Player("Bạn đã giao cho Thợ rèn <color=yellow>300 vạn tiền công<color>!");
		       		
	else
		CreateTaskSay({"<dec><npc>Khôi phục nguyên trạng {{thất bại rồi}}, thật ngại quá, ta {{chỉ nhận một nữa tiền công}} thôi!",
					   "Kết thúc đối thoại/OnExit"});	
					   
		-- 删除生成的临时装备
		for i=1, getn(aryCreateIndex) do
			RemoveItemByIndex(aryCreateIndex[i]);
		end;
		
		-- 扣钱
		Pay(1500000);
		Msg2Player("Bạn đã trả cho Thợ rèn <color=yellow>150 vạn tiền công<color>!");

		WriteTaskLog("Khôi phục nguyên trạng Trang bị An bang thất bại:"..aryItem[nSelect][4]);		
	end;
	
	return
	
end;


-- 极品安邦完美
function top_equipex_dialog()
	CreateTaskSay({"<dec><npc>Giao trang bị An bang Cực phẩm cho ta, ta sẽ giúp chế tao thành {{Trang bị An bang hoàn mỹ cực phẩm}}, dĩ nhiên là rất khó khăn, {{tiền công mỗi lần"..NUM_PAY_TOPITEMTOPERFECT.."  vạn lượng}}, có đồng ý không?",
				   "Tốt quá, hãy giúp ta chế tạo thành trang bị Hoàn mỹ/top_equipex_give",
	               "Để ta suy nghĩ kỹ lại xem/OnExit"});
end;

function top_equipex_give()
	if GetCash()<NUM_PAY_TOPITEMTOPERFECT*10000 then
		CreateTaskSay({"<dec><npc><sex> có mang theo đủ  {{"..NUM_PAY_TOPITEMTOPERFECT.."  vạn lượng}} trên người chứ?", "Kết thúc đối thoại/OnExit"});
	else
		GiveItemUI("Giao trang bị An bang Cực phẩm", "Xin hãy đặt vào Trang bị An bang Cực phẩm", "top_equipex_main", "OnExit", 1);
	end;		
end;

function top_equipex_main(nCount)
	if nCount~=1 then
		CreateTaskSay({"<dec><npc>Ta chỉ cần {{1 món trang bị An bang Cực phẩm}} là đủ rồi, hãy kiểm tra lại!",
					   "Kết thúc đối thoại/OnExit"});
		return
	end;
	
	local nIndex = GetGiveItemUnit(nCount);
	local nQuality = GetGlodEqIndex(nIndex);
	local nAryIndex = 0;
	local nCheck = 0;
	
	-- 检查这件黄金是否有保质期
	local nExpiredTime = ITEM_GetExpiredTime(nIndex);
	if nExpiredTime > 0 then
		CreateTaskSay({"<dec><npc>Khách quan đặt vào không đúng trang bị ta cần!",
					   "Ta đã giao nhầm rồi!/OnExit"});
		return
	end;
	
	for i=1, getn(aryTopItem) do
		if aryTopItem[i][2]==nQuality then
			nAryIndex = i;
			nCheck = 1;
			break;
		end;
	end;
	
	if nCheck==0 then
		CreateTaskSay({"<dec><npc>Vị <sex> này, vật phẩm đặt vào không phải là {{Trang bị An bang Cực phẩm}}, hãy kiểm tra lại!",
					   "Kết thúc đối thoại/OnExit"});		
		return
	end;
	
	Pay(NUM_PAY_TOPITEMTOPERFECT * 10000);
	
	local nItemBindState = GetItemBindState(nIndex)	-- 获取绑定状态
	local nResult = RemoveItemByIndex(nIndex);
	
	if nResult~=1 then return end;

	-- AddItemEx 指令需要将黄金序号 -1
	-- AddGoldItem(0, aryTopItem[nAryIndex][1]);
	local nServerItemIndex = NewItemEx(4, 0, 1, 0, aryTopItem[nAryIndex][1] - 1, 0, 0, 0, 0, 0);	
	
	if nItemBindState~=0 then
		SetItemBindState(nServerItemIndex, nItemBindState)
	end;
	
	AddItemByIndex(nServerItemIndex);
	
	Msg2Player("Bạn đã giao cho Thợ rèn <color=yellow>"..NUM_PAY_TOPITEMTOPERFECT.." vạn tiền công<color>!");
	Msg2Player("Chế tạo thành công: <color=yellow>"..aryTopItem[nAryIndex][3].."<color>!");
	
	WriteTaskLog("Chế tạo thành công:"..aryTopItem[nAryIndex][3]);
end;


-- 极品完美安邦还原
function top_revert_dialog()
	CreateTaskSay({"<dec><npc>Vẫn không cảm thấy hài lòng với {{Trang bị An bang hoàn mỹ [Cực phẩm]}} sao? Thôi được, ta có thể giúp {{Khôi phục nguyên trạng}} thành {{Trang bị An bang Cực phẩm}}, {{Thuộc tính hoàn toàn giống trước đây}}. {{Chi phí là"..NUM_PAY_PERFECTITEM_REVERT.."  vạn lượng}}, có đồng ý không?",
				   "Tốt quá, hãy giúp ta chế tạo thành trang bị Hoàn mỹ/top_revert_give",
	               "Để ta suy nghĩ kỹ lại xem/OnExit"});	
end;


function top_revert_give()
	if GetCash()<NUM_PAY_PERFECTITEM_REVERT*10000 then
		CreateTaskSay({"<dec><npc><sex> có mang theo đủ  {{"..NUM_PAY_PERFECTITEM_REVERT.."  vạn lượng}} trên người chứ?", "Kết thúc đối thoại/OnExit"});
	else
		GiveItemUI("Giao Trang bị An bang Hoàn mỹ [Cực phẩm]", "Xn hãy đặt vào Trang bị An bang Hoàn mỹ [Cực phẩm]", "top_revert_main", "OnExit", 1);
	end;		
	
end;


function top_revert_main(nCount)
	if nCount~=1 then
		CreateTaskSay({"<dec><npc>Ta chỉ cần {{1 món Trang bị An bang Hoàn mỹ [Cực phẩm]}} là đủ rồi, hãy kiểm tra lại!",
					   "Kết thúc đối thoại/OnExit"});
		return
	end;
	
	local nIndex = GetGiveItemUnit(nCount);
	local nQuality = GetGlodEqIndex(nIndex);
	local nAryIndex = 0;
	local nCheck = 0;
	
	CDebug:MessageOut("Mã Trang bị An bang hoàn mỹ cực phẩm là:"..nQuality);
	
	for i=1, getn(aryTopItem) do
		if aryTopItem[i][1]==nQuality then
			nAryIndex = i;
			nCheck = 1;
			break;
		end;
	end;
	
	if nCheck==0 then
		CreateTaskSay({"<dec><npc>Vị <sex> này, vật phẩm đặt vào không phải là {{Trang bị An bang Hoàn mỹ [Cực phẩm]}}, hãy kiểm tra lại!",
					   "Kết thúc đối thoại/OnExit"});		
		return
	end;
	
	Pay(NUM_PAY_PERFECTITEM_REVERT * 10000);
	
	local nItemBindState = GetItemBindState(nIndex)	-- 获取绑定状态
	local nResult = RemoveItemByIndex(nIndex);
	
	if nResult~=1 then return end;
	
	-- AddGoldItem(0, aryTopItem[nAryIndex][2]);
	local nServerItemIndex = NewItemEx(4, 0, 1, 0, aryTopItem[nAryIndex][2] - 1, 0, 0, 0, 0, 0);	
	
	if nItemBindState~=0 then
		SetItemBindState(nServerItemIndex, nItemBindState)
	end;
	
	AddItemByIndex(nServerItemIndex);
		
	Msg2Player("Bạn đã giao cho Thợ rèn <color=yellow>"..NUM_PAY_PERFECTITEM_REVERT.." vạn tiền công<color>!");
	Msg2Player("Không phục nguyên trạng thành công: <color=yellow>"..aryTopItem[nAryIndex][4].."<color>!");
	
	WriteTaskLog("Không phục nguyên trạng thành công:"..aryTopItem[nAryIndex][4]);		
end;


function OnExit()
	
end;