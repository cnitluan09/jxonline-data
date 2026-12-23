-- zuofanggongren.lua 
-- 作坊工人脚本
-- 2005-09-07 by steve

Include("\\script\\event\\mid_autumn\\mooncake_head.lua")
IncludeLib("TIMER")
IncludeLib("RELAYLADDER")


-- 不同类型月饼的等待时间
tbl_time_wait = {
	[TYPE_SHIJIN		  ] = 600,
	[TYPE_GUOREN		  ] = 300,
	[TYPE_DANHUANGLIANRONG] = 180,
	[TYPE_DANHUANGDOUSHA  ] = 180,
	[TYPE_LIANRONG		  ] = 180,
	[TYPE_DOUSHA		  ] = 180,
};

tbl_finish_stat = {
	[STAT_HUOMIAN_MAKING] = STAT_HUOMIAN_FINISH,	-- 和面完成
	[STAT_BAOXIAN_MAKING] = STAT_BAOXIAN_FINISH,	-- 包馅完成
	[STAT_HONGKAO_MAKING] = STAT_HONGKAO_FINISH,	-- 烘烤完成
};

tbl_making_msg = {
	[STAT_BAOXIAN_MAKING] = "<#> bắt đầu làm <color=yellow>nhân bánh<color>",
	[STAT_HONGKAO_MAKING] = "<#> Bắt đầu <color=yellow>nướng bánh<color>",
};

-- 不同类型的月饼
tbl_mooncake = {
	"<#> Bánh trung thu thập cẩm ",
	"<#> Bánh Trung thu Hạnh nhân",
	"<#> Bánh trung thu đậu trứng",
	"<#> Bánh Trung Thu Đậu Trứng",
	"<#> Bánh Trung Thu Bột Sen",
	"<#> Bánh trung thu nhân đậu ",
};

tbl_mooncake_item = {
	{6, 1, 896, 1, 0, 0, 379}, -- 什锦月饼,
	{6, 1, 895, 1, 0, 0, 251}, -- 果仁月饼,
	{6, 1, 894, 1, 0, 0, 188}, -- 蛋黄莲蓉月饼,
	{6, 1, 893, 1, 0, 0, 187}, -- 蛋黄豆沙月饼,
	{6, 1, 892, 1, 0, 0, 186}, -- 莲蓉月饼,
	{6, 1, 891, 1, 0, 0, 185}, -- 豆沙月饼,
};

-- 月饼是否需要到明月镇中的明月老人处换取奖励
tbl_mooncake_exchangable = {
	1, -- 什锦月饼
	1, -- 果仁月饼
	0, -- 蛋黄莲蓉月饼
	1, -- 蛋黄豆沙月饼
	0, -- 莲蓉月饼
	1, -- 豆沙月饼
};

-- 制作不同类型的月饼需要的材料
tbl_mooncake_material = {
	--蛋 杏仁 花生 椰丝 面粉 砂糖 莲蓉 豆沙
	{0,	1, 1, 3, 4, 4, 1, 1},	-- 什锦月饼：4面粉+4砂糖+豆沙+莲蓉+杏仁+花生+3椰丝
	{0, 1, 2, 0, 6, 6, 0, 0},	-- 果仁月饼：6面粉+6砂糖+1杏仁+2花生
	{2, 0, 0, 0, 5, 6, 2, 0},	-- 蛋黄莲蓉月饼：5面粉+6砂糖+2莲蓉+2蛋
	{2, 0, 0, 0, 6, 5, 0, 2},	-- 蛋黄豆沙月饼：6面粉+5砂糖+2豆沙+2蛋
	{0, 0, 0, 0, 5, 8, 2, 0},	-- 莲蓉月饼：5面粉+8砂糖+2莲蓉
	{0, 0, 0, 0, 8, 5, 0, 2},	-- 豆沙月饼：8面粉+5砂糖+2豆沙
};

-- 确定要制作月饼的对话
tbl_mooncake_talk = {
	"<#> <color=red>Bánh Trung Thu Thập Cẩm<color> cần có: 4 bột mì, 4 đường cát, 1 đậu xanh, 1 gói bột sen, 1 hạnh nhân, 1 đậu phộng, 3 cơm dừa. Nghe nói loại cơm dừa này chỉ có ở phương Nam thôi, mắc lắm đấy! Nếu đã vậy, ta sẽ cẩn  thận, bắt đầu chứ?",
	"<#> <color=red>Bánh Trung Thu Hạnh nhân<color> cần có: 6 bột mì, 6 đường cát, 1 hạnh nhân, 2 đậu phộng. Đem một ít đậu phộng xay cho nát sau đó đem bỏ vào trong bánh trung thu, như vậy mới tỏa được hương thơm của bánh từ trong ra. Không nói nhiều nữa, bắt đầu chứ?",
	"<#> <color=red>Bánh Trung Thu Sen Trứng<color> cần có: 5 bột mì, 6 đường cát, 2 gói bột sen, 2 trứng. Cần hai trứng, một trứng ta dùng làm nhân, trứng kia ta bôi lên bề mặt sau khi nướng, cách nửa tiếng bôi lên một lần. Không nói nhiều nữa, bắt đầu chứ?",
	"<#> <color=red>Bánh Trung Thu Đậu Trứng<color> cần có: 6 bột mì, 5 đường cát, 2 đậu xanh, 2 trứng. Ngươi biết không vậy? Cần hai trứng, một trứng ta dùng làm nhân, trứng kia ta bôi lên bề mặt sau khi nướng, cách nửa tiếng bôi lên một lần. Không nói nhiều nữa, bắt đầu chứ?",
	"<#> <color=red>Bánh Trung Thu Bột Sen<color> cần có: 5 bột mì, 8 đường cát, 2 gói bột sen. Bí quyết là phải đem nhụy của hạt sen bỏ đi sau đó xay thành bột sen, đồng thời phải trộn đều với đường cát, như vậy mới làm ra được bánh ngon. Không nói nhiều nữa, bắt đầu chứ?",
	"<#> <color=red>Bánh Trung Thu Đậu Xanh<color> cần có: 8 bột mì, 5 đường cát, 2 đậu xanh. Đừng xem thường loại bánh trung thu này, nhưng muốn làm ngon phải có bí quyết đó, như đậu xanh chẳng hạn sau khi ngâm xong phải bỏ vỏ mới xay nát, như vậy sẽ có vị ngon. Không nói nhiều nữa, bắt đầu chứ?",
};

-- 不同月饼状态的对话
tbl_maketalk = {
	-- 和面完成
	[STAT_HUOMIAN_FINISH] = {
		"<#> Bột đã đánh xong, bây giờ bắt đầu làm nhân, cần một ít thời gian, có thể nhờ ngươi phụ đấy, vì vậy trong lúc làm nhân ngươi đừng rời khỏi Minh Nguyệt trấn, sau khi xong ta sẽ thông báo cho ngươi. Sau khi nghe ta gọi thì lập tức đến đây, nguyên liệu để lâu sẽ bị hỏng!",
		"<#> Ta biết rồi! Bắt đầu đi!/keep_making_mooncake",
		"<#> Lát nữa ta sẽ quay lại!/cancel"},
	-- 包馅完成
	[STAT_BAOXIAN_FINISH] = {
		"<#> Nhân đã làm xong rồi, qua giai đoạn nướng đây, cần một ít thời gian, có thể nhờ sự giúp đỡ của ngươi, trong thời gian này ngươi đừng nên rời khỏi Minh Nguyệt trấn, xong ta sẽ thông báo cho ngươi, nhớ đấy khi nghe ta gọi phải lập tức đến ngay không thì khét bánh đó!",
		"<#> Ta biết rồi! Bắt đầu đi!/keep_making_mooncake",
		"<#> Lát nữa ta sẽ quay lại!/cancel"},
};


tbl_stoptalk = {
	-- 正在和面
	[STAT_HUOMIAN_MAKING] = {
		"<#> Nếu vậy ta bắt đầu pha bột đây, cần một ít thời gian, có thể nhờ ngươi phụ đấy, vì vậy trong lúc làm nhân ngươi đừng rời khỏi Minh Nguyệt trấn, sau khi xong ta sẽ thông báo cho ngươi. Sau khi nghe ta gọi thì mau lập tức đến đây, nguyên liệu để lâu sẽ bị hỏng!",
		"<#> Ta biết rồi! Bắt đầu đi!/resume_making_mooncake",
		"<#> Lát nữa ta sẽ quay lại!/cancel"},
	-- 正在包馅
	[STAT_BAOXIAN_MAKING] = {
		"<#> Bột đã đánh xong, bây giờ bắt đầu làm nhân, cần một ít thời gian, có thể nhờ ngươi phụ đấy, vì vậy trong lúc làm nhân ngươi đừng rời khỏi Minh Nguyệt trấn, sau khi xong ta sẽ thông báo cho ngươi. Sau khi nghe ta gọi thì lập tức đến đây, nguyên liệu để lâu sẽ bị hỏng!",
		"<#> Ta biết rồi! Bắt đầu đi!/resume_making_mooncake",
		"<#> Lát nữa ta sẽ quay lại!/cancel"},
	-- 正在烘烤
	[STAT_HONGKAO_MAKING] = {
		"<#> Nhân đã làm xong rồi, qua giai đoạn nướng đây, cần một ít thời gian, có thể nhờ sự giúp đỡ của ngươi, trong thời gian này ngươi đừng nên rời khỏi Minh Nguyệt trấn, xong ta sẽ thông báo cho ngươi, nhớ đấy khi nghe ta gọi phải lập tức đến ngay không thì khét bánh đó!",
		"<#> Ta biết rồi! Bắt đầu đi!/resume_making_mooncake",
		"<#> Lát nữa ta sẽ quay lại!/cancel"},
};

-- 步骤名称
tbl_stepname = {
	[STAT_HUOMIAN_MAKING] = "<#> Pha bột",	-- 正在和面
	[STAT_BAOXIAN_MAKING] = "<#> Làm nhân",	-- 正在包馅
	[STAT_HONGKAO_MAKING] = "<#> Nướng",	-- 正在烘烤
};

tbMOONCAKE_LADDERID = {
				{ 10189, 40 },
				{ 10190, 41 },
				{ 10191, 42 },
				{ 10192, 43 },
				{ 10193, 44 },
				{ 10194, 45 },
}


function resume_making_mooncake()
	TM_ResumeTimer(TIMER_MOONCAKE)
	
end

-- 确定要制作的月饼类型
function confirm_mooncake(ltype)
	Say(tbl_mooncake_talk[ltype], 2,
		"Đúng rồi./" .. format("#make_mooncake(%d)", ltype),
		"Không! Để ta suy nghĩ lại!/cancel")
end

-- 对话：制作月饼
function talk_makemooncake()
	local caption = "<#> Thợ bánh: Xưởng chúng ta có bí quyết làm bánh riêng có thể tạo ra những chiếc bánh hợp khẩu vị người khó tính nhất. ngươi muốn làm bánh trung thu loại nào?"
	Say(caption,
		7,
		"<#> Ta muốn làm Bánh Trung Thu Đậu Xanh/" .. format("#confirm_mooncake(%d)", TYPE_DOUSHA),
		"<#> Ta muốn làm Bánh Trung Thu Bột Sen/" .. format("#confirm_mooncake(%d)", TYPE_LIANRONG),
		"<#> Ta muốn làm Bánh Trung Thu Đậu Trứng/" .. format("#confirm_mooncake(%d)", TYPE_DANHUANGDOUSHA),
		"<#> Ta muốn làm Bánh Trung Thu Sen Trứng/" .. format("#confirm_mooncake(%d)", TYPE_DANHUANGLIANRONG),
		"<#> Ta muốn làm Bánh Trung Thu Hạnh nhân/" .. format("#confirm_mooncake(%d)", TYPE_GUOREN),
		"<#> Ta muốn làm Bánh Trung Thu Thập Cẩm/" .. format("#confirm_mooncake(%d)", TYPE_SHIJIN),
		"<#> Ta chỉ đi dạo thôi/cancel")
end

-- 对话：检查月饼制作状态
function talk_querymooncake(varv)
	local ltype = floor(varv / 1000)	-- 月饼类型
	local stat = mod(varv, 1000)	-- 月饼状态
	name = tbl_mooncake[ltype]
	-- 月饼烤焦了
	if (stat == STAT_PARCHED or stat == STAT_HUOMIAN_PARCHED) then
		Say("<#> Thật xin lỗi vị khách quan này, ta thấy ngươi lâu quá chưa đến đã làm khét bánh rồi!",
			1,
			"<#> Nhận bánh trung thu bị khét/#take_parched_mooncake("..stat..")")
	-- 月饼做好了
	elseif (stat == STAT_HONGKAO_FINISH) then
		close_hint()
		local caption = ""
		if (tbl_mooncake_exchangable[ltype] == 1) then
			caption = "<#> Vị khách quan này, <color=red>" .. tbl_mooncake[ltype] .. "<color> đã làm xong rồi, có thơm không vậy? Mau thưởng thức xem! Nghe đâu trong thị trấn có vị Minh Nguyệt lão nhân thích ăn bánh trung thu lắm, ngươi đem đến cho ông ta đi biết đâu có tặng phẩm bất ngờ!"
		else
			caption = "<#> Vị khách quan này, <color=red>" .. tbl_mooncake[ltype] .. "<color> đã được làm xong, thơm không vậy? Mau thưởng thức đi nào!"
		end
		Say(caption, 1, "<#> Nhận bánh trung thu/" .. format("#take_mooncake(%d)", ltype))
	elseif (tbl_stoptalk[stat] ~= nil) then		-- 制作中
		-- 暂停
		if (TM_IsTimerSuspending(TIMER_MOONCAKE) == 1) then
			Say(tbl_stoptalk[stat][1], 2, tbl_stoptalk[stat][2], tbl_stoptalk[stat][3])
		-- 月饼制作中
		else
			local talk = "<#> Vị khách quan này đừng gấp, <color=red>" .. tbl_mooncake[ltype] .. "<color> còn đang <color=red>" .. tbl_stepname[stat] .. "<color>, sau khi xong giai đoạn này ta sẽ thông báo cho!"
			Talk(1, "", talk)
		end
	elseif (tbl_maketalk[stat] ~= nil) then		-- 步骤完成
		close_hint()
		-- 暂停计时
		TM_SuspendTimer(TIMER_MOONCAKE)
		Say(tbl_maketalk[stat][1], 2, tbl_maketalk[stat][2], tbl_maketalk[stat][3])
	else
		print("MOONCAKE: something is wrong!!!")
	end
end

-- 计算当前步骤需要的制作时间
function get_make_time()
	return random(30, 60)
end

-- 消耗玩家身上的月饼原料
function consume_material(ltype)
	local material_list = tbl_mooncake_material[ltype]
	-- 检查原料是否充足
	for i = 1, getn(material_list) do
		local want_count = material_list[i]
		local material_item = tbl_material[i]
		if (want_count ~= 0) then
			local curr_count = CalcEquiproomItemCount(material_item[2], material_item[3], 1, -1)
			if (curr_count < want_count) then
				Talk(1, "", "<#> Vị khách quan này, nguyên liệu trên người ngươi không đủ, đợi tìm đủ nguyên liệu rồi hãy đến!")
				return 0
			end
		end
	end
	-- 消耗原料
	for i = 1, getn(material_list) do
		local want_count = material_list[i]
		local material_item = tbl_material[i]
		if (want_count ~= 0) then
			ConsumeEquiproomItem(want_count, material_item[2], material_item[3], 1, -1)
		end
	end
	return 1
end

-- 开始制作月饼
function make_mooncake(ltype)
	if (consume_material(ltype) == 1) then
		local varv = ltype * 1000 + STAT_HUOMIAN_MAKING
		nt_setTask(VARV_MOONCAKE, varv)
		-- DEBUG
		--print(format("make_mooncake: nt_setTask(%d, %d)", VARV_MOONCAKE, varv))
		local resttime = get_make_time()
		TM_SetTimer(resttime * 18,
			TIMER_MOONCAKE,
			1,	-- 定时器只执行一次 
			2);	-- 计时以玩家在线时间为准
		-- DEBUG
		--print(format("TM_SetTimer(%d, %d, %d, %d)", resttime * 18, TIMER_MOONCAKE, 1, 2))
		TM_SuspendTimer(TIMER_MOONCAKE)
		
		Say("<#> Nếu vậy ta bắt tay <color=red>pha bột<color>, cần một ít thời gian, có thể nhờ ngươi phụ đấy, vì vậy trong lúc làm nhân ngươi đừng rời khỏi Minh Nguyệt trấn, sau khi xong ta sẽ thông báo cho ngươi. Sau khi nghe ta gọi thì lập tức đến đây, nguyên liệu để lâu sẽ bị hỏng!",
			2,
			"<#> Ta biết rồi! Bắt đầu đi!/resume_mooncake",
			"<#> Lát nữa ta sẽ quay lại!/cancel")
	end
end

-- 恢复制作月饼
function resume_mooncake()
	Msg2Player("<#> Bây giờ bắt đầu <color=yellow>pha bột <color>đây!")
	TM_ResumeTimer(TIMER_MOONCAKE)
end

-- 继续制作月饼
function keep_making_mooncake()
	local varv = GetTask(VARV_MOONCAKE)
	local ltype = floor(varv / 1000)
	local stat = mod(varv, 1000)
	if (stat < STAT_MAX) then
		stat = stat + 1
		nt_setTask(VARV_MOONCAKE, ltype * 1000 + stat)
		
		if (tbl_making_msg[stat] ~= nil) then
			Msg2Player(tbl_making_msg[stat])
		end
	
		local nExp = makecake_addexp(GetLevel(), 0.20)
		if (nExp ~= 0 and nExp ~= nil) then
			AddOwnExp(nExp)
		end
		-- DEBUG
		--print(format("keep_making_mooncake: nt_setTask(%d, %d)", VARV_MOONCAKE, ltype * 1000 + stat))
		
		TM_SetTimer(get_make_time() * 18,
			TIMER_MOONCAKE,
			1,	-- 定时器只执行一次 
			2);	-- 计时以玩家在线时间为准
	end
end

-- 领取烤焦的月饼
function take_parched_mooncake(stat)
	local varv = GetTask(VARV_MOONCAKE)
	local lstat = mod(varv, 1000)		-- 月饼状态
	if (lstat == STAT_HUOMIAN_PARCHED or lstat == STAT_PARCHED) then
		nt_setTask(VARV_MOONCAKE, 0)
		AddItem(6,1,890,1,0,0)
		Msg2Player("<#> ngươi nhận được một bánh trung thu nướng xong")
		CastSkill(358, 1)
		local nExp = 0;
		if (stat == STAT_PARCHED) then
			nExp = makecake_addexp(GetLevel(), 0.20)
		else
			nExp = makecake_addexp(GetLevel(), 0.10)
		end
		if (nExp ~= 0 and nExp ~= nil) then
			AddOwnExp(nExp)
		end
	end
end

-- 领取做好的月饼
function take_mooncake(ltype)
	local varv = GetTask(VARV_MOONCAKE)
	local stat = mod(varv, 1000)		-- 月饼状态
	local type = floor(varv / 1000)		-- 月饼类型
	if (type == ltype and stat == STAT_HONGKAO_FINISH) then
		nt_setTask(VARV_MOONCAKE, 0)
		local cakename = tbl_mooncake[ltype]
		local item = tbl_mooncake_item[ltype]
		AddItem(item[1], item[2], item[3], item[4], item[5], item[6])
		Msg2Player("<#> Bạn nhận được một <color=yellow>" .. cakename .. "<color>")
		if (ltype == 1) then
			AddGlobalNews("<#> Chúc mừng người chơi"..GetName().."<#> làm được Bánh Trung Thu Thập Cẩm")
		end
		ladder_mooncake_ladder(ltype)
		local nExp = makecake_addexp(GetLevel(), 0.60)
		if (nExp ~= 0 and nExp ~= nil) then
			AddOwnExp(nExp)
		end
		WriteLog(date("%y-%m-%d,%H:%M,") .. GetAccount() .. "(".. GetName().. ") get a " .. cakename)
		CastSkill(item[7],1)
	end
end

-- 制作完成的响应函数
function timeout_make(ltype, stat)
	local finish_stat = tbl_finish_stat[stat];
	-- DEBUG
	--print(format("Msg2Player(%s)", tbl_notice[finish_stat]))
	Msg2Player(tbl_notice[finish_stat])

	-- 当前阶段完成了，等待玩家执行下一步骤
	-- DEBUG
	--print(format("timeout_make(%d, %d)", ltype, stat))
	nt_setTask(VARV_MOONCAKE, ltype * 1000 + finish_stat)
	-- DEBUG
	--print(format("timeout_make: nt_setTask(%d, %d)", VARV_MOONCAKE, ltype * 1000 + finish_stat))
	TM_SetTimer(tbl_time_wait[ltype] * 18,
		TIMER_MOONCAKE,
		1,	-- 定时器只执行一次 
		2);	-- 计时以玩家在线时间为准
	-- 启动提醒领取月饼的定时器
	start_hint()
end

-- 等待超时的响应函数
function timeout_wait(ltype, stat)
	close_hint()
	-- 等待的时间到了，玩家还没有执行下一步则月饼烤焦
	if (stat == STAT_HONGKAO_FINISH ) then
		--yuebing guoshi 
		nt_setTask(VARV_MOONCAKE, ltype * 1000 + STAT_PARCHED)
		-- DEBUG
		--print(format("timeout_wait: nt_setTask(%d, %d)", VARV_MOONCAKE, ltype * 1000 + STAT_PARCHED))
	else
		nt_setTask(VARV_MOONCAKE, ltype * 1000 + STAT_HUOMIAN_PARCHED)
		-- DEBUG
		--print(format("timeout_wait: nt_setTask(%d, %d)", VARV_MOONCAKE, ltype * 1000 + STAT_HUOMIAN_PARCHED))
	end

end

-- 不同状态的定时器
tbl_timer = {
	[STAT_HUOMIAN_MAKING] = timeout_make,	-- 正在和面
	[STAT_HUOMIAN_FINISH] = timeout_wait,	-- 和面完成
	[STAT_BAOXIAN_MAKING] = timeout_make,	-- 正在包馅
	[STAT_BAOXIAN_FINISH] = timeout_wait,	-- 包馅完成
	[STAT_HONGKAO_MAKING] = timeout_make,	-- 正在烘烤
	[STAT_HONGKAO_FINISH] = timeout_wait,	-- 烘烤完成
};

-- 定时器
function OnTimer()
	local varv = GetTask(VARV_MOONCAKE)
	local ltype = floor(varv / 1000)
	local stat = mod(varv, 1000)
	if (ltype >= TYPE_MIN and
		ltype <= TYPE_MAX and
		stat >= STAT_MIN and
		stat <= STAT_MAX) then
		timer = tbl_timer[stat]
		if (timer ~= nil) then
			timer(ltype, stat)
		end
	end
end

-- 帮助说明
function about_mooncake(step)
	if (step == 1) then
		Talk(1,"#about_mooncake(2)","<#> Thợ bánh: Làm bánh trung thu cần tiến hành <color=red>3<color> giai đoạn. Chọn loại hình bánh trung thu cần làm, chuẩn bị đủ các thứ nguyên liệu, các bước được tiến hành như sau: <color=red>'Pha bột<color>', <color=red>'Làm nhân'<color>, <color=red>'Nướng'<color>. Qua ba giai đoạn trên hoàn thành bánh trung thu.")
	elseif (step == 2) then
		Talk(1, "#about_mooncake(3)","<#> Mỗi một giai đoạn đều có một thời gian làm nhất định, sau mỗi giai đoạn làm xong, sẽ có hạn sử dụng (Làm ra bánh càng ngon thì bảo quản được càng lâu) , <color=red>cấp 50 và cấp 50 trở lên <color>người chơi sau khi trải qua mỗi giai đoạn làm sẽ nhận được điểm kinh nghiệm nhất định.")
	elseif (step == 3) then
		Talk(1, "","<#> Nếu trong thời gian làm, chưa trải qua giai đoạn tiếp theo hoặc nhận bánh, thì xem như thất bại, chỉ nhận được <color=red>bánh trung thu bị khét<color>.")

	end
end

function main()
	local varv = GetTask(VARV_MOONCAKE)
	-- DEBUG
	--print(format("GetTask(%d):%d", VARV_MOONCAKE, varv))
	if (varv == 0) then
		local caption = "<#> Bánh ở Minh Nguyệt trấn nổi tiếng khắp nơi. Bánh trung thu chúng ta làm ra bảo đảm khẩu vị thơm ngon. Vị khách quan này có mua không?"
		Say(caption,
			3,
			"<#> Ta muốn làm một vài bánh trung thu/talk_makemooncake",
			"<#> Liên quan đến việc làm bánh trung thu/#about_mooncake(1)",
			"<#> Để ta suy nghĩ lại!/cancel")
	else
		talk_querymooncake(varv)
	end
end

function makecake_addexp(level, percent)
	if ( percent == nil or percent == 0 ) then
		return 0
	end
	local ratio = random( 15, 20 ) * percent ;
	local nExp = 0;
	if ( level == 50 ) then
		nExp = floor( 700 * ratio )
	elseif ( level > 50 and level < 100 ) then
		nExp = floor(( 700 + floor((level - 50)/5) * 100) * ratio )
	elseif ( level > 100 ) then
		nExp = floor( 1700 * ratio )
	else
		nExp = 0
	end
	return nExp
end

function nt_setTask(taskid, value)
	SetTask(taskid, value)
	SyncTaskValue(taskid) -- 同步到客户端
end

	
function ladder_mooncake_ladder(ltype)
	local RoleName = "";
	local Data = "";
	local mooncake_data = 0;
	local mapid = SubWorldIdx2ID(SubWorld);
	local ladderid = tbMOONCAKE_LADDERID[ltype][1]
	local glbvalueid = tbMOONCAKE_LADDERID[ltype][2]
	
	SetGlbValue(glbvalueid, GetGlbValue(glbvalueid) + 1)
	if (ltype == 4 or ltype == 5 or ltype == 6 ) then
		if ( GetGlbValue(glbvalueid) ~= 5) then
			return
		end
	end
	
	for i = 1, 10 do
		RoleName, Data = Ladder_GetLadderInfo(ladderid, i);
		if ( RoleName == tostring(mapid) ) then
			mooncake_data = tonumber(Data)
			break
		end
	end
	
	if (mooncake_data == "" or mooncake_data == nil) then
		mooncake_data = 0
	end
	
	Ladder_NewLadder(ladderid, tostring(mapid), mooncake_data + GetGlbValue(glbvalueid), 1)
	SetGlbValue(glbvalueid, 0)
end
	
	
