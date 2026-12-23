Include("\\script\\lib\\basic.lua");
Include("\\script\\lib\\pay.lua");
Include("\\script\\lib\\awardtemplet.lua");
Include("\\script\\task\\system\\task_string.lua");

VALENTINE2009_START					= 20090213	-- 活动开始日期
VALENTINE2009_END					= 20090215	-- 活动结束日期
VALENTINE2009_ITEM_END				= 20090216	-- 物品有效期
VALENTINE2009_MAX_DRAW_NUM			= 9			-- 最大领取数量
VALENTINE2009_MAX_USE_NUM			= 9			-- 最大使用数量
VALENTINE2009_START_TIME			= 200000	-- 活动开始时间
VALENTINE2009_END_TIME				= 210000	-- 活动结束时间
VALENTINE2009_LEVEL_LIMIT			= 50		-- 等级限制
VALENTINE2009_AWARD_ROSENUM			= 9			-- 奖励的玫瑰数
VALENTINE2009_AWARD_EXP				= 2000000	-- 奖励的经验值
VALENTINE2009_AWARD_EXP_LIMIT		= 54000000	-- 最大的奖励经验

VALENTINE2009_TIME_GROW_B			= 20*18		-- 第一次成长时间			
VALENTINE2009_TIME_WATER_START		= 40*18		-- 开始浇水时间
VALENTINE2009_TIME_WATER_END		= 50*18		-- 结束浇水时间
VALENTINE2009_TIME_GROW_C			= 70*18		-- 第二次成长时间
VALENTINE2009_TIME_GROW_D			= 90*18		-- 开花时间
VALENTINE2009_TIME_DISAPPEAR		= 120*18	-- 消失时间

VALENTINE2009_EDITION				= 1552		-- 活动版本号
VALENTINE2009_DATE					= 1553		-- 活动日期
VALENTINE2009_DRAW_NUM				= 1560		-- 当日领取的数目
VALENTINE2009_USE_NUM				= 1561		-- 当日使用的数目
VALENTINE2009_EXPERIENCE			= 1562		-- 总共获得的经验

VALENTINE2009_NPC_NAME_BOY			= 1			-- 男孩名
VALENTINE2009_NPC_NAME_GIRL			= 2			-- 女孩名
VALENTINE2009_NPC_HAS_WATER			= 3			-- 是否已经浇水
VALENTINE2009_NPC_STEP				= 4			-- 目前处于的步骤
VALENTINE2009_NPC_NAME_BOY2			= 5		-- 男孩名2
VALENTINE2009_NPC_NAME_GIRL2		= 6			-- 女孩名2
VALENTINE2009_NPC_STEP_A			= 1			-- 形态A
VALENTINE2009_NPC_STEP_B			= 2			-- 形态B
VALENTINE2009_NPC_STEP_WATER_START	= 3			-- 开始浇水
VALENTINE2009_NPC_STEP_WATER_END	= 4			-- 结束浇水
VALENTINE2009_NPC_STEP_C			= 5			-- 形态C
VALENTINE2009_NPC_STEP_D			= 6			-- 形态D

VALENTINE2009_ITEM_ZHONGZI		= {6, 1, 1927, 1, 0, 0}		-- 情人种子
VALENTINE2009_ITEM_TIANXIAN		= {6, 1, 1928, 1, 0, 0}		-- 天仙水
VALENTINE2009_ITEM_ROSE			= {6, 0, 20  , 1, 0, 0}		-- 玫瑰花
VALENTINE2009_NPC_ID 			= {1252, 1253, 1254, 1255} 	-- NPC的ID
VALENTINE2009_AREA 				= {11,1,37,176,162,78,80,174,121,153,101,99,100,20,53,54,175,55} -- 活动开放的地图

VALENTINE2009_TALK_MAIN = 
{
	"<color=green>20:00 đến 21:00<color> mỗi ngày từ 13-02-2009 đến 15-02-2009, các vị võ lâm nhân sỹ nhận nhiều nhất <color=green>9<color> hạt giống tình yêu hoặc Thiên Tiên Thủy, các hạ có muốn nhận không?",
	"Ta muốn nhận hạt cây tình nhân.",
	"Ta muốn nhận Thiên Tiên Thủy.",
	"Ta chỉ tiện đường đến chơi.",
}

VALENTINE2009_TALK_GOODS = 
{
	"Hạt cây tình nhân",
	"Thiên Tiên Thủy",
	"Hoa Hồng",
}

VALENTINE2009_TALK_TREENAME			= "Cây tình nhân"
VALENTINE2009_TALK_PLANT			= "Trồng được 1 Cây Tình Nhân"
VALENTINE2009_TALK_WATER			= "Tưới nước thành công"

VALENTINE2009_TALK_ERROR_ANSWER 	= "Ta đã biết rồi. "
VALENTINE2009_TALK_ERROR_SEX		= "Hiệp khách chỉ có thể nhận hạt cây tình nhân, nữ hiệp chỉ có thể nhận Thiên Tiên Thủy, ngươi đừng có nhận nhầm nhé!"
VALENTINE2009_TALK_ERROR_LEVEL		= "Chỉ có người chơi cấp 50 trở lên mới có thể tham gia hoạt động, xin hãy cố gắng hơn nữa!"
VALENTINE2009_TALK_ERROR_PAY		= "Chỉ có người chơi đã nộp thẻ mới có thể tham dự hoạt động."
VALENTINE2009_TALK_ERROR_MAXNUM		= "Mỗi ngày chỉ nhận nhiều nhất 9 lần, xin hãy đợi ngày mai rồi nhận tiếp."
VALENTINE2009_TALK_ERROR_DATE		= "Chỉ có thể nhận ở thời điểm hoạt động từ 13-02-2009 đến 15-02-2009."
VALENTINE2009_TALK_ERROR_TIME		= "Chỉ có thể nhận từ 20:00 đến 21:00"
VALENTINE2009_TALK_ERROR_NOTMAN		= "Chỉ hiệp khách mới có thể sử dụng hạt cây tình nhân!"
VALENTINE2009_TALK_ERROR_DIE		= "Hạt cây tình nhân này đã ở trạng thái khô héo rồi."
VALENTINE2009_TALK_ERROR_MAXUSE		= "Mỗi ngày chỉ có thể sử dụng 9 lần, xin mời đợi ngày mai rồi hãy tiếp tục."
VALENTINE2009_TALK_ERROR_TEAM		= "Chỉ có 1 tổ đội gồm nhân vật nam và nữ mới có thể sử dụng!"
VALENTINE2009_TALK_ERROR_AREA 		= "Chỉ trồng cây được ở tại thôn trấn và thành thị!"
VALENTINE2009_TALK_ERROR_FIGHT		= "Không thể trồng cây ở trạng thái chiến đấu!"
VALENTINE2009_TALK_ERROR_ARID		= "Bình Thiên Tiên Thủy đã cạn nước rồi!"
VALENTINE2009_TALK_ERROR_NOWATER	= "Hành trang của ngươi vẫn chưa có Thiên Tiên Thủy, xin hãy kiểm tra lại nhé!"
