-- 洗潜能的道士.lua （药王谷，跛道人）
-- By Dan_deng(2004-01-06)
-- 变量：GetTask(92): 洗过的次数（目前最多5次）
--			GetTaskTemp(8)：暂存洗潜能价格
--			GetTaskTemp(50): 是否用宝石洗的
-- Update: Dan_Deng(2004-05-24) 名驹奔火任务 (Uworld76 = GetTask(76))
-- Update: Dan_Deng(2004-05-27) 小儿失踪任务 (Uworld42 = GetTask(42))

function main()
	Uworld92 = GetTask(92)
	Uworld76 = GetTask(76)
	Uworld42 = GetTask(42)
	if (Uworld76 == 30) then    -- 名驹奔火任务：找到跛道人，任务进行中
		if (HaveItem(393) == 1) then
			Talk(11,"W76_step","Đạo trưởng! Chúng ta lại gặp mặt rồi","Tìm ta có việc gì? ","ở đây có 1 bức thư, người xem xong rồi nói. ","Ah! Thứ lỗi cho bần đạo đã xem thường","Thì ra là thư của lão Vương, đáng tiếc bần đạo đang vướng bận việc riêng, tạm thời không rời khỏi đây được","Vậy thì phải làm sao đây? Ta đã vỗ ngực chắc chắn trước mặt đại lão gia. ","Đó là lời hứa của ngươi! Liên quan gì đến bần đạo! ","Đạo trưởng nỡ lòng nào thấy chết không cứu! Vậy  ","Ha ha! Ta chỉ đùa với ngươi thôi. Bần đạo đây tuy không đi được, nhưng ngươi có thể đi. Trước hết ngươi hãy đi tìm lấy 3 vật,đó chính là răng ánh điện, nước nhiễm phèn và cánh bạch vân. Các thứ đó là thuốc pha chế, kết hợp với thần dược của bần đạo có thể giải được chứng mất sức.","Tiểu tử hành tẩu giang hồ, nhiều lúc cũng cảm thấy lao lực, đây chẳng phải là phương pháp để chữa trị sao?","Đúng vậy! Đến lúc đó bần đạo sẽ truyền cho ngươi hồi thể kỳ thuật này, ngươi lần này xem như vừa cứu người vừa tự cứu, chỉ là 3 loại dược pha chế không dễ có được, phải nhanh chóng tìm kiếm. ","Đạo trưởng an tâm!")
		else
			Talk(2,"","Ngươi nói lão Bành nhờ ta giúp đỡ, vậy tín vật đâu? ít nhất cũng phải có lấy 1 bức thư chứ?","Ông đừng trợn tròn mắt như vậy, ta sẽ quay về nhờ Bành đại lão gia viết ngay 1 bức cho ông đây. ")
   	end
	elseif (Uworld76 == 40) then
		if (HaveItem(370) == 1) and (HaveItem(371) == 1) and (HaveItem(372) == 1) then
			Talk(6,"W76_end","Đạo trưởng! Những thứ ông cần ta đều đã chuẩn bị đủ",".","Không ngờ ngươi thật sực có bản lĩnh như vậy. Huyết Dũng hoàn đây,mau mau mangđi!","Chẳng phải còn Hồi Thể thuật sao?","Cái gì hồi thể hay không hồi thể? Không hiểu rõ. ","Thôi thế cũng được! Đạo trưởng không chịu truyền thụ tức có lý do bất tiện, nếu cứu được tuấn mã, học hay không học được võ công thì có quan trọng gì đâu")
		else
			Talk(1,"","3 loại dược liệu đó là: răng ánh điện, nước nhiễm phèn và cánh bạch vân. Ngươi phải nhanh lên, nếu không bệnh tình trầm trọng thì không liên quan đến bần đạo đây!")
		end
	elseif (Uworld76 == 50) and (HaveItem(375) == 0) then			-- 名驹奔火任务：血勇丸丢了
		SetTask(76,40)
		Talk(1,"","Huyết Dũng hoàn đánh rơi rồi? Vậy ta cũng không có cách nào khác, ngươi phải lại tìm kiếm 3 loại dược liệu")
	elseif (Uworld42 == 10)  then  								-- 小儿失踪任务：去杀十名穿山
		Talk(4,"","Đạo trưởng! Xin hỏi ông có biết vụ án mất tích trẻ con ở Đại Lý? ","Thế gian này đã trắng đen điên đảo, lòng người thay đổi lâu rồi. Ngươi hà tất đi lo nhiều chuyện không liên can? ","Người khác làm gì thì mặc người khác, ta thì có cách hành sự riêng của ta. Không lẽ nhìn trăm hộ ngàn nhà ngày ngày dùng nước mắt rửa mặt là chính đạo sao","Không ngờ vẫn còn người cứng đầu như ngươi. Dược Vương động có rất nhiều tên Xuyên Sơn rất đáng ghét. Ngươi đi giết 10 tên, nếu còn mạng quay trở lại đây thì ta sẽ nghe ngươi nói chuyện. ")
		SetTask(42,20)
		AddNote("Nhiệm vụ trẻ con mất tích: Đạo nhân què cần bạn đến Dược Vương động giết chết 10 tên sơn tặc ")
		Msg2Player("Nhiệm vụ trẻ con mất tích: Đạo nhân què cần bạn đến Dược Vương động giết chết 10 tên sơn tặc ")
	elseif (Uworld42 == 30) then									-- 小儿失踪任务：完成子任务
		Talk(1,"","Chuyện này ta cũng không giúp được gì! Nhưng ta có 1 người bạn biệt hiệu là Vô Danh Tăng, nếu ngươi tìm gặp được lão ta, chắc chắn mọi việc đều rõ ràng")
		SetTask(42, 40)
		AddNote("Tiếp nhận nhiệm vụ: Đi tìm Vô danh Tăng để hỏi tin tức về việc trẻ con mất tích ")
		Msg2Player("Tiếp nhận nhiệm vụ: Đi tìm Vô danh Tăng để hỏi tin tức về việc trẻ con mất tích ")
	elseif (GetItemCountEx(353) >= 1) then				-- 洗潜能：用宝石洗
		Say("Tinh Hồng bảo thạch? Ta cũng đang định tìm vài viên đây. Như vầy đi,ta sẽ giúp ngươi cải tạo kinh mạch để đổi viên Tinh hồng bảo thạch của ngươi",3,"Học chứ!/tuneprop_jewel","Không hứng thú /no","Tinh Hồng Bảo thạch cần dùng vào việc khác, dùng tiền để nhờ ngươi giúp ta cải tạo kinh mạch có được không? /sele3")
	elseif (GetLevel() >= 50) then			-- and ((GetCamp() == 0) or (GetCamp()== 4)) then		-- 洗潜能的基本要求：过50级，红名或白名（不再限制阵营）
		if (Uworld92 == 0) then			-- 没洗过
			Talk(1,"tuneprop_get","Cải tạo kinh mạch giúp ngươi? Là ai nhiều chuyện bảo ngươi đến tìm ta vậy?")
		elseif (Uworld92 < 5) then		-- 洗过次数未到上限
			Talk(1,"tuneprop_get","Ăn qua một lần ngọt ngào ban đầu thì mãi mãi không quên. Ta phải cảnh báo ngươi, mỗi lần cải tạo kinh mạch cũng đều tổn thất thể khí của ngươi, chuyện này không phải tùy ý lạm dụng được đâu. ")
		elseif (Uworld92 >= 5) then		-- 洗过次数达到上限
			Talk(1,"","Số lần ta giúp ngươi cải tạo kinh mạch đã quá nhiều, hiện nay thể khí của ngươi đã khuyết, nếu tiếp tục cải tạo kinh mạch nữa chắc chắn sẽ gặp những nguy hiểm không lường. Chuyện này ta thật không dám làm, ngươi hãy đi tìm cao nhân khác vậy!")
		else										-- 意外错误，让玩家找GM报BUG
			Talk(1,"","Ta xem ngươi thần sắc ảm ạm, ám khí đầy mặt, sẽ bị đại nạn trong nay mai. Ngươi bây giờ đừng nên tìm ta, nhanh chóng đi tìm <color=red>Thiên thần<color> đi!")
		end
	elseif (Uworld76 == 50) then
		Talk(1,"Bả Đạo nhân: ngày nay thề sự đảo loạn, những người có được lòng nhiệt huyết như tiểu huynh đệ đây không phải là nhiều")			
	else
		Talk(1,"","Trong Dược Vương động bách thảo phong phú, quả thực là 1 nơi tốt. Tây bắc hoang nguyên mà cũng có được 1 nơi như vậy, đủ thấy được sự diệu kỳ của thế gian, sự tuyệt vời của tạo hóa. ")
	end
end

function sele3()
	Talk(2,"","Ngươi tưởng giúp người khác cải tạo kinh mạch là công việc nhẹ nhàng à? Ta phải tốn rất nhiều sức lực, xong việc lại phải mất thời gian rất dài để tĩnh dưỡng! Viên Tinh Hồng bảo thạch của ngươi có thể giúp ta khôi phục nguyên khí!","Nếu không cho xem thì thôi vậy, rõ ràng đã mang ra cho ta nhìn thấy rồi, vậy mà còn tiếc không dám đem 1 viên Tinh Hồng bảo thạch ra! Vậy mà còn muốn ta giúp ngươi cải tạo kinh mạch sao? Hừm! Thôiđừng nghĩ đến nữa!")
end

function W76_step()
	DelItem(393)
	SetTask(76,40)
	Msg2Player("Đạo nhân què nói với ngươi, muốn trị bệnh này, phải cần răng ánh điện, nước nhiễm đỏ và cánh bạch vân 3 loại thuốc pha chế ")
	AddNote("Đạo nhân què nói với ngươi, muốn trị bệnh này, phải cần răng ánh điện, nước nhiễm đỏ và cánh bạch vân 3 loại thuốc pha chế ")
end

function W76_end()                                   -- 名驹奔火任务结束
	Talk(1,"","Không ngờ lại có người nhiệt huyết đạo nghĩa như ngươi, truyền lại cho nhà ngươi cũng không phản lại sư đạo! ")
	DelItem(370)                  -- 失去闪电之牙
	DelItem(371)                  -- 失去丹泽之水
	DelItem(372)                  -- 失去白云之翼
	AddEventItem(375)                  -- 得到血勇丸
	AddMagic(396)          -- 学会“春风雨露”
	SetTask(76,50)
	Msg2Player("Đưa các thuốc pha chế đó cho đạo nhân què, lấy được Huyết Dũng Đơn, đồng thời học được kỹ năng  Xuân Phong Vũ Lộ ")
	AddNote{"Bả Đạo nhân cảm kích lòng nhiệt huyết của bạn, đã truyền thụ cho bạn Huyết Dũng hoàn và 'Vũ lộ Trùng sinh', hãy mau đi cứu trị Bôn Hỏa đi! "}
end

function tuneprop_get()				-- 接任务
	pay_money = {20,40,60,80,100}		-- 定义价格，实际使用时要*10000
	i = (GetTask(92) + 1)
	SetTaskTemp(8,pay_money[i]*10000)
	SetTaskTemp(50,0)
	Say("Thành thật, số tiền ít ỏi này để kính lão Đạo trưởng mới được. "..GetTaskTemp(8).."Đó không phải là con số nhỏ, ta phải đi kiếm mới được. ",2,"Coi như ngươi cũng có tấm lòng đó, thôi được, ngươi muốn trị khỏi phần nào? /tuneprop_go","Sức mạnh /no")
end

function tuneprop_jewel()
	SetTaskTemp(50,1)			-- 使用宝石
	SetTaskTemp(8,0)			-- 免费
	tuneprop_go()
end

function tuneprop_go()
	pay_money = GetTaskTemp(8)
	if (GetCash() >= pay_money) then
		Say("Thân pháp ",5,"Sức mạnh/tune_str","Thân pháp/tune_dex","Việc này. ta còn phải về suy nghĩ lại /tune_vit","Nội công/tune_eng","Sức lực của ngươi đã đến mức cao nhất rồi, vẫn còn chưa vừa ý sao? Thế thì quả thực ta cũng hết cách.  /no")
	else
		Talk(1,"","Thật ra không có tiền cũng không sao, dù sao ngươi vẫn là một hảo hán!")
	end
end

function tune_str()
	base_str = {35,20,25,30,20}			-- 五行人物的天生力量，洗潜能时不允许低于此值
	i = GetSeries() + 1
	if (GetStrg(1) < base_str[i] + 5) then		-- 洗完后力量会低于天生力量，不允许洗
		Talk(1,"","Sức lực của ngươi đã đến mức cao nhất rồi, ngươi vẫn còn chưa vừa ý sao? Thế thì quả thực ta cũng hết cách!")
	else											-- 开始洗潜能，完成后自动踢下线
		AddStrg(-5)
		check_jewel()			-- 检查是否需要消耗宝石，或是扣钱计洗潜能次数
		Say("Được rồi! Theo ý ngươi vậy! Ta mệt chết đi được! Để ta nghỉ ngơi một lát nhé!",1,"Đa tạ /no")
	end
end

function tune_dex()
	base_dex = {25,35,25,20,15}
	i = GetSeries() + 1
	if (GetDex(1) < base_dex[i] + 5) then		-- 洗完后身法会低于天生身法，不允许洗
		Talk(1,"","Sức lực của ngươi đã đến mức cao nhất rồi, ngươi vẫn còn chưa vừa ý sao? Thế thì quả thực ta cũng hết cách!")
	else											-- 开始洗潜能，完成后自动踢下线
		AddDex(-5)
		check_jewel()			-- 检查是否需要消耗宝石，或是扣钱计洗潜能次数
		Say("Được rồi! Theo ý ngươi vậy! Ta mệt chết đi được! Để ta nghỉ ngơi một lát nhé!",1,"Đa tạ /no")
	end
end

function tune_vit()
	base_vit = {25,20,25,30,25}
	i = GetSeries() + 1
	if (GetVit(1) < base_vit[i] + 5) then		-- 洗完后外功会低于天生，不允许洗
		Talk(1,"","Sức lực của ngươi đã đến mức cao nhất rồi, ngươi vẫn còn chưa vừa ý sao? Thế thì quả thực ta cũng hết cách!")
	else											-- 开始洗潜能，完成后自动踢下线
		AddVit(-5)
		check_jewel()			-- 检查是否需要消耗宝石，或是扣钱计洗潜能次数
		Say("Được rồi! Theo ý ngươi vậy! Ta mệt chết đi được! Để ta nghỉ ngơi một lát nhé!",1,"Đa tạ /no")
	end
end

function tune_eng()
	base_eng = {15,25,25,20,40}
	i = GetSeries() + 1
	if (GetEng(1) < base_eng[i] + 5) then		-- 洗完后内功会低于天生，不允许洗
		Talk(1,"","Sức lực của ngươi đã đến mức cao nhất rồi, ngươi vẫn còn chưa vừa ý sao? Thế thì quả thực ta cũng hết cách!")
	else											-- 开始洗潜能，完成后自动踢下线
		AddEng(-5)
		check_jewel()			-- 检查是否需要消耗宝石，或是扣钱计洗潜能次数
		Say("Được rồi! Theo ý ngươi vậy! Ta mệt chết đi được! Để ta nghỉ ngơi một lát nhé!",1,"Đa tạ /no")
	end
end

function check_jewel()
	if (GetTaskTemp(50) == 1) then			-- 是宝石洗的
		DelItemEx(353)
	else
		Pay(GetTaskTemp(8))
		SetTask(92,GetTask(92)+1)
	end
	SetTaskTemp(50,0)			-- 复位临时变量
	SetTaskTemp(8,0)
	return
end

function no()
end
