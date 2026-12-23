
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


function GetItemDescription(name, magiclevel1, magiclevel2, magiclevel3, magiclevel4, magiclevel5, magiclevel6)

local nRow = magiclevel1;

	if magiclevel2==0 then
		return "<enter>Một bức địa đồ, hình như hướng dẫn đường đến kho báu.<enter> Tuy nhiên đã quá cũ không thể xem được, chỉ còn cách đến <color=green>Long Tuyền Thôn<color> tìm <color=green>Phó Lôi Thư<color> nhờ giúp đỡ";
	else
		return showTreasureText(nRow)
	end;

end;

-- 显示藏宝图具体的位置信息
function showTreasureText(nRow)

local strInfo = tabTreaPos:getCell("Text", nRow);
local picPath = tabTreaPos:getCell("Pic", nRow);

	return "<enter>Một bức địa đồ, hình như hướng dẫn đường đến kho báu.<enter><enter>"..
		   "Trên tranh ẩn ẩn hiện hiện ra nơi đây là<color=green>"..strInfo.."<color><enter><enter>"..
		   "<color=yellow>Nhấn chuột phải có thể bắt đầu đào<color><enter>";

end;