--洗技能点的叛僧
-- By: Dan_Deng(2003-08-29)
-- Update: Dan_Deng(2004-02-04) 洗点修改为可以洗255次
-- Update: Dan_Deng(2004-05-27) 小儿失踪任务 (Uworld42 = GetTask(42))
-- 临时变量设定: 初次技能(1),初次水晶(257),多次水晶(10),免费(1024)
Include("\\script\\dailogsys\\dailogsay.lua")
-- [stripped post-SHXT] Include("\\script\\vng_event\\tochieukynang150\\head.lua")


function main()
--	Uworld137 = GetTask(137)
--	UTask_world13 = GetTask(13)
	Uworld42 = GetTask(42)
-- [stripped post-SHXT] 	tbTrainSkill150:ResetDailyTask()
--	SetTaskTemp(1,0)		-- 复位，避免任何干扰
	if (Uworld42 == 40) then					-- 小儿失踪任务
		Talk(12,"","Vô danh đại sư! Ta đến tìm đứa bé mất tích ở Đại Lý, Bả Đạo Nhân giới thiệu ta đến! ","A di đà phật! Lão Tạp Mao này là người trong sạch. Không biết! Không biết. ","Mong đại sư từ bi bỏ qua, nói cho tại hạ biết!","Năm xưa lão nạp bị trục xuất khỏi sư môn,Phương Trượng Hà tăng có từ bi không","Không biết đại sự bị trục xuất vì lý do gì? ","Thật kỳ lạ! Ngươi hỏi nhiều làm gi?Ha! Ha! Lão nạp không những nói cho ngươi biết lý do trục xuất, mà còn sẽ tiết lộ về chuyện mất tích của đứa bé ","Ha! Ha! Thì ra hòa thượng đã phạm giới","Nói nhỏ thôi! A di đà phật! Thiện tai thiện tai!","Rượu thịt đã nếm qua, tâm không hướng Phật tổ nữa. Tham một chút không phải là cái sai quá lớn. ","Ha! Ha! Tốt! Ngươi hợp với ta đấy! Ta nói cho ngươi biết! Kỳ thực đứa bé ăn cắp đó không phải là người xấu gì, chẳng qua nó muốn làm một việc rất quan trọng, chỉ mượn một chút sau đó sẽ trả!","Đại sư! Mười mạng người không phải là đồ vật, nói mượn là sao?","Được! Ngươi đi tìm một người tên là Long Truy Vũ. Năm xưa hắn, ta, Phả Tạp Mao, thằng bé ăn cắp hợp lại thành 'Võ Lâm Tứ Kỳ'. Chỉ có hắn mới biết người kia hiện thời ở đâu")
		SetTask(42,50)
		AddNote("Nhiệm vụ đứa bé mất tích: Đi tìm Long Truy vũ hỏi tin tức về đứa bé mất tích. ")
		Msg2Player("Nhiệm vụ đứa bé mất tích: Đi tìm Long Truy vũ hỏi tin tức về đứa bé mất tích. ")
--	elseif (GetLevel() >= 50) then				-- and (GetCamp() == 4) then		-- 允许洗点（不再限制红名洗点）
--		if (Uworld137 > 20) and (Uworld137 <= 30) then			-- 2004-06-11技能更新给一次免费洗点（不包括白名）
--			Say("释明：看在你也是老江湖的份上，没有水晶我也给你重设技能1次，要不要把握这个机会？",2,"好，我要重设技能/rollback_0611","我还是迟点再来吧/no")
--		elseif (UTask_world13 == 0) then				-- 未洗过点（允许用技能或宝石洗）
--			Talk(1,"rollback_get","释明：接受<color=red>易筋洗髓<color>对你的根骨会造成一定的损伤，你仍然想要我替你洗髓？")
--		elseif (UTask_world13 == 511) then		-- 洗点已达上限，不可再作任何洗点操作
--			Talk(1,"","释明：你洗髓的次数实在太多，不可再做了。如果还要强行再洗髓的话，恐怕会经脉尽断，成为废人！")
--		elseif (UTask_world13 == 255) then	-- 洗点已达上限，但尚未用宝石换回技能点
--			Say("释明：你洗髓的次数实在太多，不可再做了。另外你如果能找到三颗聚天地万物之元气水晶的话，还能利用它修补一下你在第一次洗髓时受损的经脉。",2,"我已经带了三颗水晶来了/found_jewel_yes","那就算了/no")
--		elseif (UTask_world13 >= 257) and (UTask_world13 < 511) then		-- 多次洗点（无宝石换回技能功能）
--			Say("释明：还想洗髓的话，除了十万两银子还必须要有水晶护住你的心脉，否则以你那已有损伤的经脉实在太过凶险。",2,"诸般事物已准备妥当/NEWpay_yes","那就算了/rollback_no")
--		elseif (UTask_world13 >= 1) and (UTask_world13 < 256) then		-- 多次洗点（并且可用宝石换回技能点）
--			Say("释明：还想洗髓的话，除了十万两银子还必须要有水晶护住你的心脉，否则以你那已有损伤的经脉实在太过凶险。另外，如果你有了三颗水晶，最好还是先把一次洗髓时经脉中留下的损伤先给修补了，长则不利。",3,"请帮我修补上次受损的经脉/found_jewel_yes","我想先再洗一次髓/NEWpay_yes","那就算了/rollback_no")
--		else
--			Talk(1,"","开发者：洗点状态出现了错误，请与游戏管理员(GM)联系。")
--		end
	else		
		-- 缺省对话（解释洗点改变）
		local szTitle = "Bây giờ người chỉ cần tìm một người Xa phu nào đó, đều có thể đưa ngươi đi 'Tẩy Tủy đảo', bần tăng giúp ngươi tẩy tủy!"
		szTitle = szTitle .. "Có điều ta có thể đưa các ngươi đi <color=yellow> Vo Danh Mật Cảnh <color>, tại đó có thể sử dụng kinh nghiệm để đổi lấy độ tu luyện của kỹ năng."
		
		local tbOpt = {}
		--- Thêm Nộp vật phẩm tăng độ tu luyên skill 150 -- Modified By NgaVN - 20121207
-- [stripped post-SHXT] 		tinsert(tbOpt, {"Nộp vật phẩm Tu chân yếu quyết", tbTrainSkill150.LoadItem, {tbTrainSkill150}})
		-- 进去之前需要判断 是否具有150级技能，否则不送
		
		-- Mở tính năng đưa ta đi Vô Danh Mật Cảnh - - Modified By NgaVN - 20121207
		tinsert(tbOpt, {"Đưa ta đi Vô Danh Mật Cảnh", toWumingmijin})	
		tinsert(tbOpt, {"Để ta suy nghĩ lại", no})
		
		CreateNewSayEx(szTitle, tbOpt)
		
				
--		i = random(0,2)
--		if (i == 0) then
--			Talk(1,"","释明：自从有了更好的洗髓去处，我这里立刻就变得门可罗雀了。")
----			Talk(1,"","释明：易筋洗髓的功夫出自易筋经，但是想修炼这门功夫的人自身却必须散尽全身功力，完全是为人作嫁。可恨我为少林而修习这门功夫，到头来却被逐出少林！")
----		elseif (i == 1) then
----			Talk(1,"","释明：贪点财又有什么不对了，难道出家人就必须餐风饮露了吗？居然为了这就把我逐出少林。不过也好，现在我这样反而更逍遥自在！")
--		else
--			Talk(2,"","释明：你是来找我洗髓的吗？贫僧我虽然贫财，不过也不忍骗你。","释明：现在你只要找随便哪个城市的车夫，都可以送你去“洗髓岛”，比贫僧洗髓更加方便。")
----			Talk(1,"","释明：易筋洗髓虽然神妙，但被洗髓之人根骨却仍然有一定损伤，因此想要洗髓的话一定要考虑清楚。")
--		end
	end
end;

function toWumingmijin()
	local tbSkill_150 = {1055,1056,1057,1059,1060,1058,1066,1067,1069,1070,1071,1061,1062,1114,1063,1065,1075,1076,1074,1073,1079,1078,1080,1081,}
	local bResult = 0
	for i=1, getn(tbSkill_150) do
		if HaveMagic(tbSkill_150[i]) ~= -1 then
			bResult = 1
			break
		end
	end

	if bResult == 1 then
		NewWorld(967,1634, 3231)
	else
		Talk(1,"","Đợi sau khi học được kỹ năng 150 ròi hãy đi Vô Danh Mật Cảnh!")
	end
end

function rollback_0611()		-- 为(2004-06-11)设计的免费洗点
	if (GetCash() >= 100000) then
		SetTaskTemp(1,1024)		-- 此次洗点增量为1024
		rollback_prise()
	else
		Talk(1,"","Ngươi hành tẩu giang hồ lâu như vậy, chỉ 100000 ngân lượng cũng không có sao?")
	end
end

function rollback_1212()		-- 为(2003-12-12)设计的免费洗点（已取消）
	if (GetCash() >= 100000) then
		SetTaskTemp(1,1)		-- 此次洗点增量为1
		rollback_prise()
	else
		Talk(1,"","Tý tiền đó cũng không có, làm sao bôn ba giang hồ!")
	end
end

function found_jewel_yes()		-- 找到宝石，换回技能点
	if (GetCash() >= 100000) then
		j238 = GetItemCountEx(238)
		j239 = GetItemCountEx(239)
		j240 = GetItemCountEx(240)
		if (j238+j239+j240 == 3) then
			Pay(100000)
			SetTask(13,GetTask(13) + 256)	-- 把变量改成用过宝石的状态
			for i = 1,j238 do DelItemEx(238) end
			for i = 1,j239 do DelItemEx(239) end
			for i = 1,j240 do DelItemEx(240) end
			AddMagicPoint(3)		-- 补回洗点扣除的3点。
			Talk(1,"KickOutSelf","Xong rồi! Trước mắt ngươi nên ngồi tịnh dưỡng một chút lấy lại sức!")
		elseif (j238+j239+j240 > 3) then
			Say("Ngươi hãy đưa ta 3 viên Thủy tinh trước, ta mới có thể giúp ngươi được!",1,"Vậy để ta đi cất bớt đồ, rồi quay lại gặp đại sư. /rollback_no")
		else
			Talk(1,"","Ngươi rõ ràng không có đủ 3 viên Thủy tinh")
		end
	else
		Talk(1,"","Xong rồi! Trước mắt ngươi nên ngồi tịnh dưỡng một chút lấy lại sức!")
	end
end

function rollback_get()
	Say("Xong rồi! Ta mệt quá! Ngươi đấm lưng cho ta chút đi!",2,"Đây là 10 vạn lượng, xin đại sư nhận cho. /pay_yes","Vậy thôi đi/rollback_no")
end;

function rollback_no()
	Talk(1,"","Đang mong chờ đại giá quang lâm, thì được 10 vạn lượng, Ha! Ha! Ha!. ")
end;

function pay_yes()					-- 初次洗点，是用的宝石（不扣技能）
	if (GetCash() >= 100000) then
		if (GetByte(GetTask(13),2) == 0) then		-- 若用过水晶就不再允许用水晶洗点
			Say("Ngươi hãy đưa ta 3 viên Thủy tinh trước, ta mới có thể giúp ngươi được!",3,"Ta có ba hạt /pay_jewel","Ta không viên đá quý đó, kinh mạch bị thương cũng không chịu nỗi nữa rồi. /jewel_none","Vậy thì ta sẽ thay gân đổi cốt muộn một chút /rollback_no")
		else
			jewel_none()
		end
	else
		Talk(1,"","Đây là thành ý của ngươi sao?Như thế thì ngươi quay về đi! ")
	end
end

function pay_jewel()
	j238 = GetItemCountEx(238)
	j239 = GetItemCountEx(239)
	j240 = GetItemCountEx(240)
	if (j238+j239+j240 == 3) then
		SetTaskTemp(1,257)		-- 记住是用宝石洗的点（洗点变量值为257，非1）
		Talk(2,"rollback_prise","Xong rồi! Trước mắt ngươi nên ngồi tịnh dưỡng một chút lấy lại sức!","Bây giờ hãy ngồi trước mặt ta")
	elseif (j238 + j239 + j240 > 3) then
		Say("Ngươi hãy đưa ta 3 viên Thủy tinh trước, ta mới có thể giúp ngươi được!",1,"Vậy để ta đi cất bớt đồ, rồi quay lại gặp đại sư. /rollback_no")
	else
		Talk(1,"","Ngươi rõ ràng không có đủ 3 viên Thủy tinh")
	end
end

function NEWpay_yes()		-- 第二次（及以后）洗点时调用，直接检查钱和宝石，不再记录是否宝石洗
	if (GetCash() >= 100000) then
		j238 = GetItemCountEx(238)
		j239 = GetItemCountEx(239)
		j240 = GetItemCountEx(240)
		if (j238+j239+j240 == 3) then
			SetTaskTemp(1,10)		-- 已经开始洗点流程
			Talk(2,"rollback_prise","Xong rồi! Trước mắt ngươi nên ngồi tịnh dưỡng một chút lấy lại sức!","Bây giờ hãy ngồi trước mặt ta")
		elseif (j238 + j239 + j240 > 3) then
			Say("Ngươi hãy đưa ta 3 viên Thủy tinh trước, ta mới có thể giúp ngươi được!",1,"Vậy để ta đi cất bớt đồ, rồi quay lại gặp đại sư. /rollback_no")
		else
			Talk(1,"","Ngươi rõ ràng không có đủ 3 viên Thủy tinh")
		end
	else
		Talk(1,"","Chỉ 100000 ngân lượng cũng không có, làm sao ta giúp ngươi được?")
	end
end

function jewel_none()
--	SetTask(13,GetTask(13) + 1)
	SetTaskTemp(1,1)		-- 记住是用技能点数洗的点（洗点变量值为1，非257）
	Talk(2,"rollback_prise","Xong rồi! Trước mắt ngươi nên ngồi tịnh dưỡng một chút lấy lại sức!","Bây giờ hãy ngồi trước mặt ta")
end

function rollback_cancel()		-- 已放弃的无用函数
	i = GetTaskTemp(1)
	if (i > 0) then		-- 如果已经开始流程，返还10W两银子
		Talk(1,"","Ta trả lại tiền cho ngươi đây!")
		Msg2Player("Thích Minh trả lại 10 vạn lượng cho bạn. ")
	end
end

function rollback_prise()
--- 先扣钱和宝石、置变量
	UTask13 = GetTask(13)
	j238 = GetItemCountEx(238)
	j239 = GetItemCountEx(239)
	j240 = GetItemCountEx(240)
	addon = GetTaskTemp(1)
	if (addon == 1024) then			-- 是免费特殊洗点
		Uworld137 = GetTask(137) + 40
		SetTask(137,Uworld137)
		AddMagicPoint(3)
	elseif (addon == 257) then		-- 是初次洗点，并且是用宝石洗的
		for i = 1,j238 do DelItem(238) end
		for i = 1,j239 do DelItem(239) end
		for i = 1,j240 do DelItem(240) end
		AddMagicPoint(3)		-- 加3点技能，抵销洗点扣除的3点正好对上。
		SetTask(13,UTask13 + 257)	-- 洗点变量的改变为原本值加上此次增加值（免费特殊洗点的+0）
	elseif (addon == 10) then		-- 不是初次洗点，必有宝石。也加3点技能
		for i = 1,j238 do DelItem(238) end
		for i = 1,j239 do DelItem(239) end
		for i = 1,j240 do DelItem(240) end
		AddMagicPoint(3)
		SetTask(13,UTask13 + 1)	-- 洗点变量的改变为原本值加上此次增加值
	elseif (addon == 1) then		-- 初次洗点，用的是技能
		SetTask(13,1)	-- 洗点变量的改变为原本值加上此次增加值
	else
		Talk(1,"","Tình trạng Tẩy tủy có chút sai sót! Xin lập tức liên hệ với GM để được xử lý!")
		return 0
	end
	Pay(100000)
--- 然后开始洗点
	i = HaveMagic(210)		-- 轻功另外操作
	j = HaveMagic(400)		-- “劫富济贫”另外操作
	n = RollbackSkill()		-- 清除技能并返回所有技能点（包括轻功等特殊技能）
	x = 0
	if (i ~= -1) then x = x + i end		-- 这两句判断是排除从未学过轻功的人返回-1从而导致点数计算错误情况
	if (j ~= -1) then x = x + j end
	rollback_point = n - x - 3			-- 把技能点当做空闲点数返还，但先扣除轻功等
	if (rollback_point + GetMagicPoint() < 0) then		-- 如果洗成了负数，则当作0（为以后多次洗点保留）
		 rollback_point = -1 * GetMagicPoint()
	end
	AddMagicPoint(rollback_point)
--	AddMagic(53,1)				-- 隐藏的基础技能（长兵、短兵、远程）不必处理
--	AddMagic(1,1)
--	AddMagic(2,1)
	if (i ~= -1) then AddMagic(210,i) end			-- 如果学过轻功则加回原有等级
	if (j ~= -1) then AddMagic(400,j) end			-- 如果学过“劫富济贫”同样处理
	if (UTask13 == 254) or (UTask_13 == 510) then		-- 已经没有洗点机会了，提醒一下玩家
		Msg2Player("Dùng 3 viên Thủy Tinh tiến hành tẩy điểm kỹ năng. Bạn nên về nhà nghỉ một lát!")
		Say("Ngươi đã Tẩy tủy quá nhiều lần, kinh mạch loạn hết. Bây giờ <color=red>không thể tẩy tủy<color> được nữa!",1,"Ta biết rồi!, ta sẽ chú ý. /KickOutSelf")
	else
		Msg2Player("Đã tẩy xong điểm kỹ năng! Bạn có thể tiến hành phân phối lại!")
		Say("Đã tẩy xong điểm kỹ năng! Bạn có thể tiến hành phân phối lại!",1,"Được. /KickOutSelf")
	end
--	KickOutSelf()
end;

function no()
end
