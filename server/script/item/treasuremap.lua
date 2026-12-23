
-- ====================== 文件信息 ======================

-- 剑侠情缘online 随机任务藏宝图物品使用处理文件
-- Edited by peres
-- 2005/10/19 PM 14:22

-- 只有晚上他们是在一起的
-- 他靠近她，拥抱她
-- 他的手指和皮肤
-- 她看着他，心里柔软而疼痛
-- 她想，她还是爱他
-- 她不想抱怨什么
-- 每天晚上他们都在做爱
-- 她不知道，除了这种接触，她的安全感和温暖，还能从哪里取得
-- 她喜欢那一瞬间。仿佛在黑暗的大海上，漂向世界的尽头

-- ======================================================

Include("\\script\\task\\random\\treasure_head.lua");  -- 藏宝图鉴赏功能
Include("\\script\\activitysys\\g_activity.lua")			--活动编辑器
Include("\\script\\activitysys\\playerfunlib.lua")		--活动编辑器

function main(nIndex)

local nRow = GetItemMagicLevel(nIndex, 1);

	if nRow==0 or nRow==nil then
		Msg2Player("<color=Orange>Tấm bản đồ kho báu này đã cũ rách, không thể sử dụng được nữa.<color>");
		return 1;
	end;

local strInfo = tabTreaPos:getCell("Text", nRow);
local picPath = tabTreaPos:getCell("Pic", nRow);

local nMapState = GetItemMagicLevel(nIndex, 2);

local nResult = 0;
local picLink = "";

	if nMapState==0 then
		Msg2Player("<color=Orange>Bạn dựa theo tấm bản đồ kho báu này tìm kiếm khắp vẫn không thu hoạch được gì, khuyên bạn nên đến Long Tuyền Thôn tìm Phó Lôi Thư chỉ giáo đi!<color>");
		return 1;
	else
		picLink = "<link=image:"..picPath..">Thông tin về Tàng Bảo Đồ:<link> Sau khi bỏ một số tiền lớn, cuối cùng bạn cũng đã được Phó Lôi Thư chỉ coh vị trí kho báu<color=yellow>"..strInfo.."<color>.";
		Describe(picLink, 2,
				 "bắt đầu khai quật/#useTreasureMap("..nIndex..")",
				 "Đóng/OnExit");
		return 1;
	end;

end;

function useTreasureMap(nIndex)

local nResult = MapCheckTreasurePos(nIndex);
local nDelResult = 0;

	if nResult==1 then
		
		-- 如果成功挖出东西了，则将该物品删除
		nDelResult = RemoveItemByIndex(nIndex);
		
		if nDelResult==1 then
			UseTreasurePos();
			
			G_ACTIVITY:OnMessage("FinishCangBaoTu");
			
			return 1;
		else
			Msg2Player("<color=Orange>Nhìn tấm bản đồ kho báu đào qua đào lại ở đây vẫn không tìm được gì...<color>");
			return 1;	
		end;
		
	elseif nResult==0 then
		Msg2Player("<color=Orange>Nhìn tấm bản đồ kho báu đào qua đào lại ở đây vẫn không tìm được gì...<color>");
		return 1;
	elseif nResult==2 then
		Msg2Player("Nhìn <color=yellow>hình vẽ<color> trên <color=green>bản đồ kho báu<color> dường như không hiểu gì, có thể đến <color=yellow>Long Tuyền Thôn<color> <color=green>tìm<color> <color=yellow>Phó Lôi Thư<color> giám định xem sao!");
		return 1;
	end;
		
end;


function OnExit()

end;