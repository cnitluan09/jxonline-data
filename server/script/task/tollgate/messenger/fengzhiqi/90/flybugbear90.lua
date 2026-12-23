-------------------------------------------------------------------------
-- FileName		:	enemy_flybugbear90.lua
-- Author		:	xiaoyang
-- CreateTime	:	2005-04-13 11:19:14
-- Desc			:   风之骑关卡的小怪脚本[90以上级]
-------------------------------------------------------------------------
IncludeLib( "FILESYS" );
Include("\\script\\task\\tollgate\\messenger\\fengzhiqi\\enemy_flybugbear.lua") 
Include("\\script\\task\\newtask\\newtask_head.lua") --调用 nt_getTask 同步变量到客户端的类
Include("\\script\\task\\tollgate\\messenger\\messenger_losetask.lua")  --取消任务
Include("\\script\\task\\tollgate\\messenger\\messenger_timeer.lua")    --调用计时器
TabFile_Load( "\\settings\\task\\tollgate\\messenger\\messenger_tollprize.txt" , "tollprize");	 --获得同伴修练的表格
Include("\\script\\task\\newtask\\newtask_head.lua") --调用 nt_getTask 同步变量到客户端的类
Include("\\script\\task\\tollgate\\messenger\\posthouse.lua") --包含玩家任务数据表格的类
Include("\\script\\task\\tollgate\\messenger\\lib_messenger.lua") --调用组队判断
Include("\\script\\event\\birthday_jieri\\200905\\class.lua");

FLYBUGBEAR_EXP =tonumber( TabFile_GetCell( "tollprize" ,4 ,"bug_exp"))  --小怪经验
FLYBUGBEAR_MAPID= 389  --风之骑的地图id
FLYBUGBEAR_MESSENGEREXP= tonumber( TabFile_GetCell( "tollprize" ,4 ,"bug_jifen"))--风之骑的小怪死亡获得信使积分


function OnDeath()
	dofile("/script/task/tollgate/messenger/fengzhiqi/flybugbear90.lua");
		local Uworld3000 = nt_getTask(3000) + 5
		nt_setTask(3000,Uworld3000)
--		Msg2SubWorld("Cao thủ <color=yellow>"..GetName().."<color> <color=red> tiêu diệt <color=orange>Kim Quốc Gian Tế<color> trong Tín Sứ nhận được <color=yellow>5 điểm<color> Tín Sứ  .")
	local name = GetName()
	if (  messenger_middletime() == 10 ) then --玩家在地图中的时间
		Msg2Player("Xin lỗi! "..name.."! Bạn đã hết thời gian thực hiện nhiệm vụ Tín sứ! Nhiệm vụ thất bại!.")
		losemessengertask()
	else
		messenger_killbugbear()
	end
end