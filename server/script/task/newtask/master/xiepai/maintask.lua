
Include("\\script\\task\\newtask\\newtask_head.lua");
-- Include("\\script\\task\\newtask\\master\\xiepai\\giveaward.lua");
Include("\\script\\task\\newtask\\master\\clearskillpoint.lua");
Include("\\script\\task\\newtask\\master\\newtaskprize.lua")

--   ////////////////////////////
--  //  邪教主线任务模块实例  //
-- ////////////////////////////

-- Edited by peres
-- 2004/12/23

-- 过程函数名命名形式：task_ + level(任务等级)_ + 过程环节ID


--   ///////////////////////////////
--  //  20 级主线任务的处理过程  //
-- ///////////////////////////////

-- 与朱仙镇云儿的对话
function task_level20_00()

		-- 判断玩家的性别说不同的话
		if (GetSex()==0) then
			Talk(10,"task_level20_01","Ô!Chào hiệp khách! Tìm ta có việc gì?","à......Nghe nói muội biết 'Thiên Hoàng Long Khí'?","Ai da! Đừng nhắc đến Long khí Hổ khí, nói chút chuyện vui với nô gia được không?","Việc này...... Nếu muội biết tin tức 'Thiên Hoàng Long Khí'......có thể nói với ta được không......","Hừm! Muốn moi tin của ta đâu có dễ!","Muội muốn thế nào mới chịu nói ra tung tích của Long Khí?","Để xem ngươi có thể làm lão nương vui không?","Chuyện này......","Chuyện này cái gì? Ta chỉ muốn bảo ngươi đến Lâm An tìm <color=yellow>Thái Công Công<color> lấy 1 bình Thiên Hương Ngọc Chi Cao."," Ta tưởng......đơn giản thôi, tìm <color=yellow> Thái Công Công<color> lấy Thiên Hương Ngọc Chi Cao đúng không? Hãy chờ tin ta!");
		else
			Talk(8,"task_level20_01","Tiểu muội tìm tỷ tỷ có việc gì?","à......Tỷ tỷ biết tung tích 'Thiên Hoàng Long Khí'?","Thiên Hoàng Long Khí? Nghe ra hình như là thứ đắt tiền à......Tiểu muội hỏi việc này để làm gì?","Ta rất hiếu kỳ, muốn xem thử nó là cái gì mà ai cũng muốn có vậy?","à......Gần đây ta gặp một chuyện khó khăn, không biết muội muội có thể giúp ta được không?","Được! Tỷ tỷ có chuyện gì xin cứ nói thẳng","Gần đây khí trời se lạnh, Thái Công Công <color=yellow>ở Lâm An<color> có 1 loại Thiên Hương Ngọc Chi Cao có thể chống phong hàn. Muội muội có thể giúp ta đến gặp Thái Công Công lấy 1 bình về không?","Rất đơn giản, Tỷ tỷ hãy đợi ta.");
		end
end

-- 与云儿的对话结束，正式开始邪教主线，弹出任务面版
function task_level20_01()
	nt_setTask(1003,20)
	DelItem(506)
end

-- 与临安的蔡公公对话
function task_level20_02()
	Talk(8,"task_level20_03","Nghe nói Thái Công Công có 1 loại Thiên Hương Ngọc Chi Cao?","Có thì có đấy, nhưng ngươi muốn làm gi?","Xem ra Thái Công Công hôm nay tâm trạng không tốt lắm?","Hôm trước bị 1 tên Tiểu Thái giám lấy trộm của ta 1 pho tượng Kim Phật, đó là Túc Kim Xích Phật, thật là tức quá!","Trong cung cũng có chuyện mất trộm sao? Tên Thái giám đó hiện giờ ở đâu?","Hừm! Tên súc sinh đó đã trốn lên <color=yellow>Phục Ngưu sơn<color>.","Tìm người là trò mà ta thích nhất, nếu ta đem tượng Phật trở về Công Công có thể cho ta 1 bình Thiên Hương Ngọc Chi Cao không?","Chỉ cần ngươi đem tượng Kim Phật về đừng nói 1 bình cả rương ta cũng cho ngươi!");	
end

-- 与汴京的蔡公公对话结束，改变任务变量并弹出任务面版
function task_level20_03()
	nt_setTask(1003,30)
end

-- 杀死小太监后，提示已经拿到金佛（任务变量为 35），改变任务变量并弹出任务面版
function task_level20_04()
	Msg2Player("Bạn nhận được 1 Túc Kim Phật Tượng!")
end

-- 得到金佛后，回到汴京与蔡公公的对话
function task_level20_05()
	Talk(3,"task_level20_06","Thái Công Công! Đây có phải tượng Kim Phật của ông bị cướp đi?","A! Không ngờ ngươi có thể lấy về cho ta!","Bạn trẻ làm tốt lắm! Đây Thiên Hương Ngọc Chi Cao của ngươi.");
end

-- 与汴京的蔡公公对话结束，得到天香玉脂膏，改变任务变量并弹出任务面版
function task_level20_06()
	nt_setTask(1003,50)
	Msg2Player("Bạn nhận được 1 bình Thiên Hương Ngọc Chi Cao!")
end



--   ///////////////////////////////
--  //  30 级主线任务的处理过程  //
-- ///////////////////////////////

-- 拿到天香玉脂膏后与云儿的对话
function task_level30_01()
	Talk(8,"task_level30_02","Sao dạo này nhiều người đến tìm ta hỏi về việc này vậy nhỉ?","Tỷ có biết làm việc này khó khăn lắm không, hãy cho ta biết tỷ thấy 'Trấn Minh Chi Liên' ở đâu?","Ngươi nói sợi dây chuyền này à......Thật ra mấy năm trước ta có nghe một ngươi đàn ông từng nói......","Hoặc là mấy năm trước nghe qua...","Đúng vậy! Cho nên trước tiên bảo ngươi giúp ta tìm bình gì đó mà thôi, nếu như ta có ta đã bảo ngươi đi lấy viên minh châu trên đầu Hoàng Thượng về rồi.","Người chơi:......Thế cô gặp qua người đàn ông có sợi dây chuyền đó không?","Là một vị Tiêu sư đến từ <color=yellow>Dương Châu<color>, ngoài ra ta cũng không được rõ.","Tiêu Sư ở <color=yellow>Dương Châu<color>? Được! Ta đi tìm hắn!");
end

-- 与云儿的对话结束，改变任务变量并弹出任务面版，在此发予奖励
function task_level30_02()

local myText1, myText2, myText3 = "", "", ""
local curCamp = nt_getCamp()

	nt_setTask(1003,100)
	
	myText1 = "Bạn nhận được 30.000 điểm kinh nghiệm"
	myText2 = "1 con ngựa cấp 20"
	myText3 = "Một đôi giày"
	
	
	if (curCamp==2) then
		AddOwnExp(30000)
		AddItem(0,10,2,1,1,1)  --增加20级马
		AddGoldItem(0,184) --增加一双20跑的鞋子
		ex_add_xp_level20();
		
		Msg2Player("Bạn nhận được"..myText1);
		Msg2Player("Bạn nhận được"..myText2);
		Msg2Player("Bạn nhận được"..myText3);
		
		Say("Thấy ngươi cực khổ vì ta, ta tặng ngươi vật này: <enter><enter><color=yellow>"..myText1.."<color><enter><color=yellow>"..myText2.."<color><enter><color=yellow>"..myText3.."<color>",0);		
	else
		AddOwnExp(30000)
		
		Msg2Player("Bạn nhận được"..myText1);
		
		Say("Thấy ngươi cực khổ vì ta, ta tặng ngươi vật này: <enter><enter><color=yellow>"..myText1.."<color>",0);
	end
	
end


-- 与扬州镖师的对话
function task_level30_03()
	Talk(3,"task_level30_03_01"," Xin hỏi vị Đại ca có biết tung tích của 'Trấn Minh Chi Liên' không?","Bạn trẻ, ngươi nghe tin này từ đâu vậy? Trước đây có nghe Tiêu đầu Hạ Hầu Phục có một sợi dây chuyền đặc biệt, nhưng không biết là 'Trấn Minh Chi Liên' gì đó.","Thế bây giờ Hạ Hầu Phục ở đâu?");
end

-- 判断玩家是否已经达到了 30 级
function task_level30_03_01()
	if (GetLevel() >= 30) then
		nt_setTask(1003,109)
		task_level30_03_04()
	else
		task_level30_03_02()
	end
end


-- 如果没有达到 30 级时的对话与改变任务变量
function task_level30_03_02()
	nt_setTask(1003,108)
	Talk(2,"","Hai ngay nữa ta có một chuyến tiêu, đường rất xa, không biết bao giờ mới về.","Ngươi hiện nay còn yếu quá, hay là đợi đến cấp <color=yellow>cấp 30<color> hãy đến tìm hắn.");
end

-- 当上一次等级未够 30 级被拒绝，这次达到条件时再回来与镖师对话
function task_level30_03_03()
	Talk(2,"task_level30_04","Lần trước hỏi Hạ Hầu Phục ở đâu, bây giờ có thể trả lời ta rồi chứ?","Hắn hiện đang chuyển tiêu ở <color=yellow>Thanh Thành sơn<color>, không biết lúc nào mới về.");
end

-- 如果玩家等级达到了 30 级
function task_level30_03_04()
	Talk(1,"task_level30_04","Hắn hiện đang chuyển tiêu ở <color=yellow>Thanh Thành sơn<color>, không biết lúc nào mới về.");
end

-- 与扬州镖师对话结束，改变任务变量并弹出任务面版
function task_level30_04()
	nt_setTask(1003,110)
end

-- 与夏侯复战斗并且胜利后，与其对话
function task_level30_05()
	Talk(6,"task_level30_06","Nghe nói huynh đang giữ 'Trấn Minh Chi Liên'?","Hừ......Thì ra ngươi muốn tìm món đó......Nhưng mười mấy năm trước đã bị người đàn bà đó lấy đi!","Người đàn bà nào? Ông hãy nói rõ hơn!","Chính là Thái Nghê vợ ta......Nhưng Thiên hạ rộng lớn, ngươi muốn tìm bà ta thì hơi khó, ha ha ha......","Thái Nghê......?","Không biết là ai, hay là đi hỏi <color=yellow>Vân Nhi<color>, có thể cô ta biết.")
end

-- 与夏侯复的对话结束后，改变任务变量并弹出任务面版
function task_level30_06()
--	nt_setTask(1003,130)
	Msg2Player("Bạn đã đánh bại Hạ Hầu Phục, quay về tìm Vân Nhi!");
end

-- 回到朱仙镇与云儿的对话
function task_level30_07()
	Talk(9,"task_level30_08","Ngươi vội vã quay lại tìm ta có việc gì?","Ta đến hỏi thăm hành tung 1 người con gái.","Cô gái nào khiến ngươi điên đảo thế?","Hiểu lầm rồi! Người đó là Thái Nghê vợ trước của Tiêu sư Hạ Hầu Phục.","Ngươi muốn biết chuyện gì?","......","Ngươi hãy đến Long Tuyền thôn tìm <color=yellow>Phó Lôi Thư<color>, Y tự xưng là Giang Nam Vạn Sự Thông, cả vùng Giang Nam chuyện gì cũng biết.","Có người như thế ư? Để ta đi xem thử.","Lần sau đừng đi tay không đến!");
end

-- 与云儿的对话结束后，改变任务变量并且弹出任务面版
function task_level30_08()
	nt_setTask(1003,140)
end

-- 来到龙泉村与傅雷书的对话
function task_level30_09()
	Talk(17,"task_level30_10","Khụ! Khụ! Ai da! Nghèo thật là khổ!..","Lão bá bá......","Đến mời lão già này uống ruợu chăng?","Lão trượng phu......","Bộ ta già lắm rồi ư?","Lão tiên sinh...","à...... Bạn trẻ có chuyện gì?","Nghe nói Tiên sinh am hiểu vùng Giang Nam, ta muốn hỏi thăm một người?","Ha ha ha! Bạn trẻ hỏi đúng rồi người rồi! Ta đã có biệt hiệu là Giang Nam Vạn Sự Thông thì không có chuyện gì không biết.","Ha ha! Thế thì cám ơn lão tiên sinh.","Vậy thì đưa tiền đây.","Hả?!","Hả cái gì? Chẳng lẽ muốn biết chuyện mà không phải trả tiền sao?","Việc này......Ta muốn biết Thái Nghê vợ của Dương Châu Tiêu Sư Hạ Hầu Phục hiện đang ở đâu mất bao nhiêu tiền?","Tìm người à......Thân phận người muốn tìm càng cao thì phải trả càng nhiều tiền, cho nên muốn biết Thái Nghê vợ của Hạ Hầu Phục......","Người này lai lịch không đơn giản, vậy phải mất 1 vạn lượng.","Cái gì! Đúng là......#??%%?%");
end

-- 用以判断玩家身上所持有的金钱是否达到要求
function task_level30_10()

local n

n = Pay(10000)

	if (n == 1) then -- 如果成功的扣除了玩家一万两银子
		nt_setTask(1003,150)
		-- 在此置入改变任务面版的选项，但不弹出界面
		Talk(6,"task_level30_11","Vừa đúng 1 vạn lượng. Thái Nghê vốn là vợ của Hạ Hầu Phục, nhưng do Hạ Hầu Phục đam mê tửu sắc, phụ rẫy Thái Nghê. Cuối cùng Thái Nghê quyết định chon con đường của mình","Thái Nghê quyết tâm khổ luyện độc thuật, trong 10 năm ngắn ngủi đã luyện thành......","Thế cô ta đang ở đâu?","Thái Nghê bây giờ là 1 trong Ngũ Đại Hương chủ <color=yellow>Ngũ Độc giáo<color> <color=yellow> Mặc Thù Hương chủ<color>!","Thì ra là vậy....Thế tạm biệt ở đây vậy.","Lần sau nhớ đem nhiều tiền qua..");
	else
		Talk(2,"task_level30_12","Thế......Ông xem nhiêu đây tiền có đủ không?","Bạn trẻ, lão tuy già nhưng mắt vẫn sáng lắm, đủ tiền rồi quay lại.");
	end
	
end

-- 成功的扣除了玩家的银子之后，改变任务变量并弹出任务面版
function task_level30_11()
	nt_setTask(1003,150)
end

-- 身上的钱不够，记录变量并弹出任务面版的过程
function task_level30_12()
	nt_setTask(1003,151)
end

-- 之前没有钱，等身上有了足够的银子给傅雷书后的对话
function task_level30_13()
	Talk(10,"task_level30_11","Thế nào? Đem tiền đi hỏi người khác à?","......Ông đếm thử xem.?Đau lòng?","Bạn trẻ? Ngươi làm sao thế? Tại sao lại rơi nước mắt?","Không sao......bị cát vô mắt thôi......","Vừa đúng 1 vạn lượng. Thái Nghê vốn là vợ của Hạ Hầu Phục, nhưng do Hạ Hầu Phục đam mê tửu sắc, phụ rẫy Thái Nghê. Cuối cùng Thái Nghê quyết định chon con đường của mình","Thái Nghê quyết tâm khổ luyện độc thuật, trong 10 năm ngắn ngủi đã luyện thành......","Thế cô ta đang ở đâu?","Thái Nghê là một trong Ngũ Đại Hương chủ Ngũ Độc giáo Mặc Thù Hương chủ!","Thì ra là vậy....Thế tạm biệt ở đây vậy.","Lần sau nhớ đem nhiều tiền qua..");
end

-- 来到五毒教后与桑珠的对话
function task_level30_14()
	Talk(10,"task_level30_14_01","Sao ngươi dám tự tiệm xông vào đây?","Mặc Hương chủ thứ lỗi! Tại hạ mạo muội đến hỏi thăm tung tích  'Trấn Minh Chi Liên'.","Trấn Minh Chi Liên? Ta chưa từng nghe qua món này.","Ta nghe..... chồng trước của bà nói, lúc bà bỏ ông ta có đem theo sợi dây chuyền đó.","Hừ! Thì ra là thế! Ta cũng muốn biết tung tích của nó, nó ở trên mình đứa con đã bị thất lạc của ta!","Mặc Hương chủ còn có một đứa con?","Hừ......Năm đó sau khi rời khỏi tên phụ bạc đó ta đã mang thai..Lúc đứa con chưa đủ tuổi trong một lần chiến loạn ta đã thất lạc nó. Bao năm trôi qua cứ nghĩ đến chuyện này thì ta..","Thì ra là thế......Ta có thể giúp bà tìm tung tích của đứa con gái.","Nếu ngươi có thể giúp ta tìm được đứa con thì quá tốt!","Vậy Mặc Hương chủ cứ đợi tin tức của ta.");
end


function task_level30_14_01()
	Talk(1,"task_level30_15","Người chơi:?Thảm rồi! Thiên hạ lớn như vậy biết đến đâu mà tìm đứa con thất lạc nhiều năm hay là quay về gặp ông già giữ đồ hỏi xem.?");
end

-- 与桑珠对话结束后，改变任务变量并弹出任务面版
function task_level30_15()
	nt_setTask(1003,160)
end

-- 回到龙泉村与傅雷书的对话
function task_level30_16()
	Talk(9,"task_level30_17","Lão......tiên sinh.?lại tốn tiền rồi!?","Bạn trẻ, lần này lại muốn hỏi gì?","Ta muốn biết con gái của Tang Chu đang ở đâu? Muốn bao nhiêu tiền cứ nói!","ừ......Cái này......ta không lấy tiền.","Ôi! Vạn lần cảm ơn!","Bởi vì ta cũng không biết.","Lão...","Ta đùa thôi! Ngươi hãy đến <color=yellow>Võ Đang phái<color>, không chừng có chút manh mối.","Cảm ơn lão tiên sinh!");
end

-- 回到龙泉村与傅雷书的对话结束后，改变任务变量并弹出任务面版，在此发予奖励
function task_level30_17()

local myText1, myText2, myText3 = "", "", ""
local curCamp = nt_getCamp()

	nt_setTask(1003,170)
	
	myText1 = "80.000 điểm kinh nghiệm"
	myText2 = "Bạn nhận được 1 khôi mão"
	
	if (curCamp==2) then
	
		AddOwnExp(80000)	
		AddGoldItem(0,177)
		ex_add_xp_level30();
		
		Msg2Player("Bạn nhận được"..myText1);
		Msg2Player("Bạn nhận được"..myText2);
		
		Say("Bạn trẻ! Giang hồ rất nguy hiểm! Ta có vật này có thể giúp được ngươi.<enter><enter><color=yellow>"..myText1.."<color><enter><color=yellow>"..myText2.."<color>",0);
	else
	
		AddOwnExp(80000)
		Msg2Player("Bạn nhận được"..myText1);
		
		Say("Bạn trẻ! Giang hồ rất nguy hiểm! Ta có vật này có thể giúp được ngươi.<enter><enter><color=yellow>"..myText1.."<color>",0);
	
	end
	
end


--   ///////////////////////////////
--  //  40 级主线任务的处理过程  //
-- ///////////////////////////////



-- 来到武当派后与姚石门的对话
function task_level40_01()
	Talk(9,"task_level40_01_01"," (Trên cổ hắn đeo sợi dây chuyền gì lạ quá??","Sợi dây chuyền này huynh từ đâu mà có?","Sợi dây chuyền này? Ta cũng không rõ......Sư phụ nói lúc nhặt ta về trên người đã có nó "," (Đúng là huynh rồi! Vậy sợi này nhất định là Trấn Minh Chi Liên rồi!?","Thế Thiếu hiệp có từng nghĩ sẽ đi tìm mẹ không?","Chuyện này ta trước giờ chưa nghĩ tới, Sư phụ hiện nay Quốc gia lâm nạn, chúng ta những người tập võ nên góp một phần sức lực.","Nhưng có thể mẹ ngươi đang chờ ngươi? Ta tưởng có thể giúp huynh tìm lại mẹ mình.","Thật à? Ngươi đã gặp qua mẹ ta?","Có lẽ có một người đúng thật là mẹ ngươi......ta cũng không chắc lắm, hay là cùng ta đi thăm bà ta một chuyến?");
end

-- 对话扩展
function task_level40_01_01()
	Talk(3,"task_level40_02","Nhưng bây giờ không được! Võ Đang phái ta hiện có một tên phản đồ, y đã lấy lược đồ quân sự cả vùng Giang Nam đưa cho Kim quốc! Hiện Võ lâm Trung nguyên tất cả đều truy bắt tên này. Ngày nào chưa lấy lại Chiến lược đồ ta ăn ngủ không yên!"," (Đây đâu phải là việc của một mình ngươi!) ","Chi bằng thế này, ta giúp ngươi xử lý tên bại hoại của Võ Đang, sau đó có thể cùng ta đi tìm mẹ ngươi?");
end

-- 判断玩家当前等级是否达到了 40 级
function task_level40_02()

	if (GetLevel() >= 40) then
		nt_setTask(1003,209)
		Talk(3,"task_level40_04","Nếu ngươi tìm được tên phản đồ đó thật sự là phúc lớn của Võ lâm! Ta nghĩ ngươi cũng nên góp chút sức cho Đại Tống!","Đúng vậy!?Chỉ cần lấy được sợi dây chuyền của huynh cái gì cũng dễ nói?","Phản đồ đó tên <color=yellow>Tiêu Vô Thường<color>, đang trốn trên <color=yellow>Thục Cương Sơn<color>.",0);
	else
		Talk(1,"task_level40_03","Nhưng mà ngươi không rành võ nghệ, ta nghĩ ngươi địch không lại hắn đâu, đợi ngươi đạt đến <color=yellow>cấp 40<color> rồi tính.",0);
	end
	
end

-- 玩家等级不够 40 级，所以暂存变量
function task_level40_03()
	nt_setTask(1003,208)
end

-- 玩家等级已经达到了 40 级，保存任务变量并且弹出任务面版
function task_level40_04()
	nt_setTask(1003,210)
end

-- 玩家战胜了肖无常后，保存任务变量并且弹出任务面版
function task_level40_05()
--	nt_setTask(1003,220)
	Msg2Player("Bạn nhận được Bản đồ chiến lược của Trung nguyên từ Tiêu Vô Thường!");
-- 任务变量在肖无常身上直接改变，此处仅弹出任务面版
end

-- 玩家战胜了肖无常后回到武当山与姚石门对话
function task_level40_06()
	Talk(10,"task_level40_06_01","A! Đã doạt lại Chiến lược đồ! Ngươi đã giúp Võ lâm thanh trừ tên bại loại đó! Thật sự đáng chúc mừng!","Ha ha! Chuyện nhỏ thôi mà! Chúng ta đi tìm mẹ của huynh đi!","Bà ta hiện đang ở đâu?","Chính là Mặc Thù Ngũ Độc giáo Tang Chu.","Cái gì?","Ơ? Sao vậy?"," Ngươi bảo ta đi gặp người của Ngũ Độc giáo!? Không bao giờ!","?......Không cần thay đổi nhanh vậy??","Nhưng......bà ta là mẹ của huynh! Dây chuyền trên cổ huynh chính là lúc bà sinh huynh đã để lại","Xưa nay Chính Tà bất phân lưỡng lập, ta thà không có người mẹ này!");
end

-- 对话的第二行
function task_level40_06_01()
	Talk(2,"task_level40_07","Sợi dây chuyền này đưa ngươi, nói với bà ta sau này sẽ gặp lại ở trên chiến trường!","Công Tử đã quyết như......vậy ta không làm phiền nữa. (Ha ha! Thật không phí công, Võ Đang lại có nhân tài như thế??");
end

-- 玩家拿到了镇冥之链后，保存任务变量，
function task_level40_07()

local myText1, myText2, myText3 = "", "", ""
local curCamp = nt_getCamp()

	nt_setTask(1003,230)
	
	myText1 = "280.000 điểm kinh nghiệm"
	myText2 = "Bạn đã được tẩy toàn bộ điểm kỹ năng!"	
	
	Msg2Player("Bạn nhận được Trấn Minh Chi Liên!");
	
	if (curCamp==2) then
		AddOwnExp(280000)
		ex_add_xp_level40();
		ClearMagicPoint()  --增加40级时洗点的功能
		Talk(1,"task_level40_08","Lần này may nhờ ngươi giúp, những thứ này ta tặng ngươi <enter><enter><color=yellow>"..myText1.."<color><enter><color=yellow>"..myText2.."<color>");
	else
		AddOwnExp(280000)
		Talk(1,"task_level40_08","Lần này may nhờ ngươi giúp, những thứ này ta tặng ngươi <enter><enter><color=yellow>"..myText1.."<color>");
	
	end
	
-- 在这里弹出任务面板

end

-- 告诉玩家下一步应怎样做
function task_level40_08()
	Talk(2,0,"......","Sợi dây chuyền có bí mật gì đó...... Hay là tìm <color=yellow>ông già giữ đồ<color> hỏi thăm lai lịch của 'Thiên Hoàng Long Khí'.");
end


--   ///////////////////////////////
--  //  50 级主线任务的处理过程  //
-- ///////////////////////////////

-- 在龙泉村与傅雷书的对话
function task_level50_01()
	Talk(5,"task_level50_01_01","Tiên sinh! Ông biết lai lịch của dây chuyền này?","Vật này......không phải là 'Trấn Minh Chi Liên' trong 'Thiên Hoàng Long Khí' sao?","Vậy cuối cùng Long Khí có bí mật gì?","Ngươi có biết  'Thiên Hoàng Long Khí' tổng cộng có 8 cái, được chế tạo tại Hàm Dương. Sau đó Tần Thủy Hoàng qua đời nó cũng mất tích theo. Nếu tập hợp đủ 8 món sẽ biết được 1 bí mật kinh người.","Một bí mật kinh người? Vậy cuối cùng là thế nào?");
end


function task_level50_01_01()
	Talk(9,"task_level50_02","Việc này...... Ngươi chỉ có tìm đủ 8 món Long Khí mới có thể biết.","Ông biết tung tích các món Long Khí còn lại không?","Nếu như ta biết ta còn có mạng trên đời sao? Trong Võ lâm gần đây số người chết vì mấy món đồ này không ít......","Lẽ nào thật sự hiểm nguy đến vậy sao?","Bạn trẻ nghe nói ngươi rất có chí? Tin tức Long Khí hầu như ai cũng biết chút ít......","Nhưng phải nộp tiền đúng không?","Khà! Khà! Chỉ là đủ uống rượu thôi mà! Tin tức không đúng ta không lấy tiền.","Kim  quốc đang phát sinh không ít chuyện, hình như có liên quan đến 'Bàn Long Côi'!","Kim quốc?.....ta sẽ đến <color=yellow>Biện Kinh<color> tìm chút manh mối! Cám ơn tiên sinh!");
end


-- 与傅雷书对话后，保存任务变量并且弹出任务面版
function task_level50_02()
	nt_setTask(1003,300)
end

-- 在汴京与如玉的对话
function task_level50_03()
	Talk(5,"task_level50_04","Gần đây Kim binh không biết đang làm gì, cả ngày triệu tập binh mã trong thành, hình như đang tìm thứ gì......","Cô biết bọn ta đang tìm gì à?","Chuyện của người Kim ta nào dám hỏi! Nếu nhiều chuyện sẽ bị đi tù nữa năm, ta còn phải lo việc nhà nữa!","Thời nay chỉ có những kẻ chịu luồn cúi Kim quốc mới được sống an nhàn, ngươi hãy nhìn <color=yellow>Trần Tam Bảo<color> xem, hắn được bao nhiêu người ngưỡng mộ.","Thế à......xem ra <color=yellow>Trần Tam Bảo<color> tiếp xúc với người Kim không ít.");
end

-- 与如玉对话结束后，保存任务变量并且弹出任务面版
function task_level50_04()
	nt_setTask(1003,310)
end

-- 在汴京与陈三宝对话
function task_level50_05()
	Talk(8,"task_level50_06"," Ai......","Vị đại ca này sao lại ở đây than ngắn thở dài?","Xem ra tính mạng cả gia đình mất trong tay ta......","Chuyện gì mà nghiệm trọng thế?","Đồ Đơn Đại nhân trong triều muốn một bình Lam Hoa, ai ngờ ta nhờ người vận chuyển từ Cảnh Đức trấn bị giặc cướp đi!","Lần nay e rằng tính mạng cả gia đình khó bảo toàn......","Xem ra lần này tính mạng cả nhà ôngthật sự mong manh! Không sao đâu, ta sẽ giúp ông.","Thật à......?");
end

-- 判断玩家等级是否达到 50 级，之后再接着做任务
function task_level50_06()
	if (GetLevel() >= 50) then
		nt_setTask(1003,329)
		Talk(3,"task_level50_08","Đương nhiên, cái bình ông nói bị cướp ở đâu?","Có một tên đạo tặc tên <color=yellow>Lục Phi<color=> ở gần <color=yellow>Nhạn Đãng Sơn<color>......","Được rồi! Hãy chờ ở đây ta giúp ông lấy lại!");
	else
		Talk(1,"task_level50_07","Ngươi......thật sự có thể giúp ta? Thấy ngươi như thế ta cũng không nhẫn tâm nhìn ngươi chịu chết. Hay là ngươi luyện đến cấp 50 hãy tính.");
	end
end

-- 如果玩家等级没有达到 50 级的对话，并保存任务变量
function task_level50_07()
	nt_setTask(1003,328)
end

-- 玩家等级到了 50 级，接下了陈三宝的任务，弹出任务面版
function task_level50_08()
	nt_setTask(1003,330)
end

-- 玩家战胜了陆非后保存任务变量，弹出任务面版
function task_level50_09()
--	nt_setTask(1003,340)
	Msg2Player("Bạn đánh thắng Lục Phi lấy được bình Lam Hoa!");
-- 任务变量在陆非身上直接改变，此处仅弹出任务面版
end

-- 玩家拿到了蓝花瓷瓶后回来与陈三宝的对话
function task_level50_10()
	Talk(8,"task_level50_11","Đây là bình Lam Hoa ông đặt mua không? Ta đã đem về rồi.","A! Đúng là bình Đồ Đơn Đại nhân thích! Ta thật không dám tin vào mắt mình!","Ngươi đã cứu tính mạng cả nhà ta, không biết đền ơn ngươi thế nào?","Chỉ là chuyện nhỏ! Ta chỉ muốn biết gần đây Đồ Đơn Đại nhân đang làm gì?","Đồ Đơn Đại nhân gần đây nhận được 1 bảo vật, nhưng hình như ông ta không muốn ai biết chuyện này.","A? Chẳng lẽ đó là 'Bàn Long Côi'? Vậy Đồ Đơn Đại nhân thường đi đâu?","Ông ta gần đây hay đi <color=yellow>Thiết Tháp<color>, ngươi đến đó có thể gặp","Được! Cảm ơn tiên sinh!");
end

-- 玩家在与陈三宝对话结束后，改变任务变量并弹出任务面版
function task_level50_11()
	nt_setTask(1003,350)
end

-- 玩家在战胜了徒单大人后，改变任务变量
function task_level50_12()

local curCamp = nt_getCamp()

--	nt_setTask(1003,360)
	Msg2Player("Bạn chiến thắng Đồ Đơn Đại nhân!");
	-- 玩家在与徒单大人对话结束后，弹出任务面版
	if (curCamp==2) then
		AddOwnExp(350000)
		AddExp_Skill_Extend(350000)
		AddItem(6,1,71,1,1,1)  --增加一个仙草露
		ex_add_xp_level50();
	
		Msg2Player("Bạn nhận được 350.000 điểm kinh nghiệm");
		Msg2Player("Bạn nhận được một bình Tiên Thảo Lộ ");
	else
		AddOwnExp(350000)
		AddExp_Skill_Extend(350000)
		Msg2Player("Bạn nhận được 350.000 điểm kinh nghiệm");
	end
	
	Talk(8,"","Ngươi......Tại sao ngươi lại truy sát ta?","Rất đơn giản! Ta muốn lấy 'Bàn Long Côi' của ông","Hừ......Thì ra là vì thứ này.","Rất tiếc một tháng trước đã bị Hoàn Nhan Hùng Khang cướp đi......","Hoàn Nhan Hùng Khang?","Là Quốc sư Đại Kim Hoàn Nhan Hùng Khang! Có bản lĩnh thì hãy đến tìm hắn!","......","Sợ gì chứ! Ta sẽ đến <color=yellow>Thiên Nhẫn Giáo<color> xem thử!");
end


--   ///////////////////////////////
--  //  60 级主线任务的处理过程  //
-- ///////////////////////////////

-- 玩家在天忍教大堂与端木睿的对话
function task_level60_01()
	Talk(6,"task_level60_02","Người tìm Hoàn Nhan Hùng Khang làm gì?","Vì muốn một món đồ.","Ha ha ha...... Lần đầu tiên thấy một người như ngươi.","Tại sao?","Dám trước mặt Quốc sư Đại Kim đòi vật, trên thế gian này e là chỉ có mình ngươi.","Nhưng ta thích tính cách của ngươi,  ngươi đến <color=yellow>Long Môn Trấn<color> tìm muội muội của ta <color=yellow> Đoan Mộc Thanh<color>, chỉ có cô ta mới biết Hoàn Nhan Hùng Khang ở đâu.");
end

-- 与端木睿的对话结束，改变任务变量并弹出任务面版
function task_level60_02()
	nt_setTask(1003,400)
end

-- 在龙门镇与端木清的对话
function task_level60_03()
	Talk(10,"task_level60_03_01","Cô là Tả Hộ sứ của Thiên Nhẫn Giáo muội muội của Đoan Mộc Duệ?","Hừ, chắc là anh ta bảo ngươi đến phải không? Ngươi về nói với huynh ấy, ta không bao giờ trở về!","......","Tuy anh cô bảo ta đến, nhưng y không có bảo cô quay về.","Vậy ngươi đến đây làm gì?","Ta muốn biết tung tích của Hoàn Nhan Hùng Khang.","Ngươi tìm Hùng Khang để làm gì?","Vì trong tay hắn có món đồ ta cần.","Hà? Việc đó còn phải xem ngươi có khả năng lấy món đồ trong tay hắn không.","Ta phải làm thế nào mới có thể gặp y?");
end

-- 对话扩展
function task_level60_03_01()
	Talk(4,"task_level60_04","Việc này......để  ta nghĩ xem,  Tướng lĩnh Liêu Định nước Tống đang chống lại Đại Kim ta, nếu ngươi có thể đánh thắng hắn có lẽ ta sẽ cho ngươi gặp Hùng Khang.","Tại sao ta phải nghe lời cô?","Ha ha! Chỉ sợ trên thế gian này ngoài ta ra không có ai biết hành tung của Hùng Khang.","Vậy được, cho ta biết Liêu Định đang ở đâu?");
end

-- 判断玩家等级是否达到 60 级
function task_level60_04()
	if (GetLevel() >= 60) then
		nt_setTask(1003,409)
		Talk(2,"task_level60_05","Tên không biết trời cao đất rộng đang ở <color=yellow> Linh Cốc động<color>, ngươi đến lấy thủ cấp hắn về cho ta.","......");
	else
		nt_setTask(1003,408)
		Talk(1,"","Hừ! Ngươi dựa vào cái gì mà muốn giết Liêu Định? Đừng vọng tưởng! Đến <color=yellow> cấp 60<color> hãy quay lại đây!");
	end
end

-- 如果玩家等级达到 60 级，保存任务变量并弹出任务面板
function task_level60_05()
	nt_setTask(1003,410)
end


-- 如果玩家战胜了廖定
function task_level60_06()

--	nt_setTask(1003,420)
	Msg2Player("Bạn đã đánh thắng Liêu Định!");
	
	AddOwnExp(800000)
	AddExp_Skill_Extend(800000)
	Msg2Player("Bạn nhận được 800.000 điểm kinh nghiệm!");
	
	Talk(10,"",":......",".....Chẳng ngờ Liêu Định ta......cuối cùng chết dưới tay người Tống!","Liêu tướng quân, ta với ngươi vốn không thù không oán, nhưng vì thủ cấp ngươi có thể giúp ta có được món đồ đang cần.","Ha ha......Ta chẳng ngờ đầu của Liêu Định ta chỉ đáng đổi một vật gì thôi sao?","Bàn Long Côi trong Thiên Hoàng Long Khí.",":......","Bạn trẻ......Lời của bọn Kim không đáng tin......","Thiên Hoàng Long Khí mà ngươi muốn tìm...một khi tập hợp đủ có thể giúp Đại Tống đoạt lại giang sơn, cũng có thể giúp Đại Kim xâm chiếm đại giang nam bắc, bá tánh sinh linh đồ thán!"," Tà chính xưa nay vốn không đội trời chung! Thật uổng cho ngươi.....","......");
end

-- 玩家战胜了廖定之后回到龙门镇与端木清的对话
function task_level60_07()
	Talk(11,"task_level60_08","?ném đầu Liêu Định xuống đất?","Đây là đầu của Liêu Định.","Rất tốt! Quả nhiên không phụ lòng ta.","Đừng nhiều lời! Hoàn Nhan Hùng Khang hiện đang ở đâu?","Hùng Khang đang bận, tạm thời không thể gặp hắn được.","Ngươi giỡn với ta hả?","Ha ha...... Ngươi tưởng bổn cô nương là kẻ hai lời sao? Thật ra Hùng Khang đã sớm biết ngươi muốn gì.","Vậy là ý gì?","Y biết được ngươi là người dám bán mạng vì Đại Kim, cho nên dặn ta tặng ngươi món đồ này.","Nhớ lấy! Sau này làm việc cho Đại Kim sẽ không thiệt thòi đâu. Ha! Ha! Ha!","......");
end

-- 玩家得到磐龙瑰，邪教主线正式结束
function task_level60_08()
	nt_setTask(1003,430)
	ex_add_xp_level60();
	Msg2Player("Bạn nhận được Bàn Long Côi!");
	AddSkillState( 509, 1, 0, 180);
end