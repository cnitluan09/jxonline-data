--========文件定义==================================--
--文件名：/script/event/playerlvlup/event.lua
--作者：yfeng
--创建日期：2005-3-31
--最后修改日期：
--功能叙述：
--	全区全服闪电冲级行动
--
--游戏脚本·剑侠情缘网络版
--金山软件股份有限公司，copyright 1992-2005
--==================================================--
if not EVENTHEAD_LUA then
	Include ("\\script\\event\\eventhead.lua")
end	

TKID_PLAYERLEVELUP = 1081	--任务变量编号，记录冲级活动的各种状态
TKVAL_PLAYERLEVELUP_OPEN = 1 --参加冲级活动

SKILLS = {
	{	{318,1},{319,1},{321,1}}, --少林
	{	{322,1},{323,1},{325,1}}, --天王
	{	{339,1},{302,1},{342,1},{351,0}}, --唐门
	{	{353,1},{355,1},{390,0}}, --五毒
	{	{328,1},{380,1},{332,0}}, --峨嵋
	{	{336,1},{337,1}}, --翠烟
	{	{357,1},{359,1}}, --丐帮
	{	{361,1},{362,1},{391,0}}, --天忍
	{	{365,1},{368,1}}, --武当
	{	{372,1},{375,1},{394,0}}, --昆仑
}

--========类定义====================================--
--类名：EPlayerLevelUp
--作者：yfeng
--创建日期：2005-3-21
--最后修改日期：
--功能叙述：
--	全区全服玩家闪电冲级活动的具体功能
--成员变量：
--成员函数：
--.GiveTask()
--.PlayerLevelUp()
--==================================================--
EPlayerLevelUp = {
--========函数定义==================================--
--函数原形：.GiveTask()
--作者：yfeng
--创建日期：2005-3-21
--最后修改日期：
--功能叙述：
--	给玩家发闪电冲级任务
--==================================================--
	GiveTask = function()
		if not validateDate(DATESPLAYERLEVELUP,DATEEPLAYERLEVELUP) then
			Talk(1,"","Xin lỗi! Thời gian hoạt động đã hết rồi!")
			return
		end
		local flag = GetTask(TKID_PLAYERLEVELUP)
		if (flag == TKVAL_PLAYERLEVELUP_OPEN) then
			Talk(1,"","Có phải ngươi đã báo danh tham gia 'Hoạt động luyện cấp' không? Sao lại còn đến đây?")
			return
		end
		local level = GetLevel()
		if(	level > 49 and level < 71 ) then
			SetTask(TKID_PLAYERLEVELUP,TKVAL_PLAYERLEVELUP_OPEN)
			Talk(1,"","Ngươi đã báo danh tham gia hoạt động luyện cấp. Cố gắng thăng cấp đến cấp 80 đi!")
			Msg2Player("Bạn đã tiếp nhận nhiệm vụ luyện cấp, hãy mau đi luyện công!")
			return
		end
		Talk(1,"","Xin lỗi! Đẳng cấp của bạn không phù hợp tham gia 'Hoạt động luyện cấp'!")
		return
	end,
--========函数定义==================================--
--函数原形：EPlayerLevelUp.OnLevelUp()
--作者：yfeng
--创建日期：2005-3-21
--最后修改日期：
--功能叙述：
--	参加活动的玩家，每升一级，得到2小时经验翻倍
--==================================================--
	OnLevelUp = function ()
		if not validateDate(DATESPLAYERLEVELUP,DATEEPLAYERLEVELUP) then
			return
		end
		local level = GetLevel()
		local flag = GetTask(TKID_PLAYERLEVELUP)
		if(flag == TKVAL_PLAYERLEVELUP_OPEN) then
			if(level < 80 and level > 49 ) then
				EPlayerLevelUp.payDoubleExp()
				return	
			elseif(level == 80) then
				EPlayerLevelUp.payAdvSkills()
			end
		end
	end,
	
	payDoubleExp = function()
		AddSkillState(531,10,1,2*60*60*18)
		AddSkillState(461,1, 1,2*60*60*18)
		Msg2Player("Chúc mừng bạn trong chương trình 'Hoạt động luyện cấp' đã được thăng cấp, phần thưởng hệ thống tặng cho bạn là tăng đôi điểm kinh nghiệm trong 2 giờ.")
	end,
	
	payAdvSkills = function()
		local faction = GetLastFactionNumber()
		if(faction ~= -1) then
			for i=1,getn(SKILLS[faction+1]) do
				AddMagic(SKILLS[faction+1][i][1],SKILLS[faction+1][i][2])
			end
			Msg2Player("Chúc mừng bạn lần này tại 'Hoạt động luyện cấp' thành công hoàn thành nhiệm vụ, đồng thời học được kỹ năng cấp 90")
			AddGlobalNews("Mọi người cùng nhau chúc mừng"..GetName().."Trong chương trình 'Hoạt động luyện cấp' đã thành công hoàn thành nhiệm vụ, đồng thời lãnh ngộ được kỹ năng cấp 90")
			return
		end
		Msg2Player("Chúc mừng bạn trong chương trình 'Hoạt động luyện cấp' thành công hoàn thành nhiệm vụ.")
	end,
}

--========函数定义==================================--
--函数原形：PlayerLevelUp
--作者：yfeng
--创建日期：2005-3-21
--最后修改日期：
--功能叙述：
--	礼官开启活动的对话
--参数：
--返回值：
--用例：
--==================================================--
function BTNPlayerLevelUp()
	local msg = "Hoan nghênh tham gia 'Hoạt động luyện cấp'. Người chơi cấp 50 đến cấp 70 đều có thể báo danh tham gia, chỉ cần trong thời gian hoạt động đẳng cấp tăng đến cấp 80, thì lập tức học được các kỹ năng cấp 90"
	local btns = {
		"Ta muốn báo danh tham gia/JoinPlayerLevelUp",
		"Ta muốn tìm hiểu rõ hơn/AboutPlayerLevelUp"
	}
	Describe(LIGUAN_TAG(msg),getn(btns),btns)
end

--========函数定义==================================--
--函数原形：JoinPlayerLevelUp
--作者：yfeng
--创建日期：2005-3-21
--最后修改日期：
--功能叙述：
--	报名参加活动
--==================================================--
function JoinPlayerLevelUp()
	EPlayerLevelUp.GiveTask()
end

--========函数定义==================================--
--函数原形：AboutPlayerLevelUp()
--作者：yfeng
--创建日期：2005-3-21
--最后修改日期：
--功能叙述：
--	关于冲击活动的介绍
--==================================================--
function AboutPlayerLevelUp()
	local msg = ": Đẳng cấp từ 50 đến 70 (Bao gồm cả cấp 50 và 70) có thể đến Lễ Quan báo danh tham gia 'Hoạt động luyện cấp'. Lễ Quan sẽ hướng dẫn mục tiêu các nhiệm vụ 80. Trong thời gian báo danh tham gia đẳng cấp người chơi mỗi khi lên một cấp, có thể nhận tăng đôi điểm kinh nghiệm trong 2 giờ (Sau khi chết, sẽ mất đi hiệu quả nhân đôi) , đến khi đạt đẳng cấp 80, sau khi đã đạt được mục tiêu luyện cấp, người chơi sẽ học được kỹ năng cấp 90 (Trừ tên màu trắng ra) ."
	local btns ={
		"Trở lại/BTNPlayerLevelUp",
		"Đóng/Quit",
	}
	Describe(LIGUAN_TAG(msg),getn(btns),btns)
end

