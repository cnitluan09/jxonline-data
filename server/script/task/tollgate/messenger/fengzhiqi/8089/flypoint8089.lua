-------------------------------------------------------------------------
-- FileName		:	enemy_flybugbear.lua
-- Author		:	xiaoyang
-- CreateTime	:	2005-04-13 11:10:14
-- Desc			:  风之骑关卡的定点怪物死亡脚本[80-89级]
-------------------------------------------------------------------------
IncludeLib( "FILESYS" );
Include("\\script\\task\\tollgate\\messenger\\fengzhiqi\\enemy_flypoint.lua") 
Include("\\script\\task\\newtask\\newtask_head.lua") --调用 nt_getTask 同步变量到客户端的类
Include("\\script\\task\\tollgate\\messenger\\messenger_losetask.lua")  --取消任务
Include("\\script\\task\\tollgate\\messenger\\messenger_timeer.lua")    --调用计时器
TabFile_Load( "\\settings\\task\\tollgate\\messenger\\messenger_tollprize.txt" , "tollprize");	 --获得同伴修练的表格

FLYPOINT_EXP = tonumber( TabFile_GetCell( "tollprize" ,3 ,"dingdian_exp"))  --定点小怪经验
FLYPOINT_MAPID= 388  --风之骑的地图id
FLYPOINT_MESSENGEREXP=tonumber( TabFile_GetCell( "tollprize" ,3 ,"dingdian_jifen"))  --风之骑的定点小怪死亡获得信使积分

------信使任务风之骑定点杀怪表格--------------
--小地图坐标x，y，人物名字（60-79级）,
killfly ={
{193,194,"Đại Thiện",1},
{181,183,"Đại Phường",2},
{197,179,"Hoàn Nhan Minh",3},
{197,172,"Đại Diệu",4},
{198,163,"Hoàn Nhan Đan",5},
{190,160,"Gia Luật Hạo Nam",6},
{164,162,"Đại Cổ ",7},
{164,172,"Gia Luật Minh",8},
{178,190,"Gia Luật Khốc Ba",9},
{178,187,"Hoàn Nhan Thuân",10},
{169,190,"Đại Nan",11},
{172,193,"Đại Lại",12},
{165,191,"Hoàn Nhan Hoà Y",13},
{178,2851,"Gia Luật Vụ Nam",14},
{186,183,"Hoàn Nhan Khấu",15},
}


function OnDeath(nNpcIndex)
	local name = GetName()
	local Uworld1214 = nt_getTask(1214)  --定点打怪开关
	local FLY_npcidex = GetNpcParam(nNpcIndex,1)
	
	if (  messenger_middletime() == 10 ) then --玩家在地图中的时间
		Msg2Player("Xin lỗi! "..name.."! Bạn đã hết thời gian thực hiện nhiệm vụ Tín sứ! Nhiệm vụ thất bại!.")
		losemessengertask()
	elseif ( Uworld1214 == 0 ) then  --没有定点杀怪的任务
		Msg2Player("Tên này đã bị người ta đã người ta mua đứt rồi, ngươi đánh hắn cũng không được phần thưởng.")
		return
	elseif ( FLY_npcidex ~= killfly[Uworld1214][4]) then
		Msg2Player("Tên này không phải là người trong thư muốn ngươi đi tìm sao? Xác định rõ có phải là người của Kim Cẩu!")
	else
		messenger_killpoint()
	end
end