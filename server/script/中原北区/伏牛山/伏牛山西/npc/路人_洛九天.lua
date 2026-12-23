-- 中原北区 伏牛山 伏牛山西 路人_洛九天.lua　（拳倾天下任务(野球拳任务)）
-- By: Dan_Deng(2004-05-24)

Include("\\script\\global\\repute_head.lua")

function main(sel)
	Uworld75 = GetTask(75)
	U75_sub1 = GetTask(52)
	U75_sub2 = GetTask(53)
	U75_sub3 = GetTask(54)
	U75_sub4 = GetTask(55)
	U75_sub5 = GetTask(56)
--	if (Uworld75 < 10) and (GetLevel() >= 30) and (GetCamp() == 0) and (GetReputeLevel(GetRepute()) >= 3) then		-- 任务启动
--		Talk(10,"U75_get","洛九天：拳法天，掌法地，指法心。夕日龙战于野，卫老一拳得天地灵气，劲由心生，顿时王霸之气奔涌，破巨龙于无形，拳试天下！邃改名卫天下，拳名野球。","玩家：请问尊驾刚刚念的是什么？在下为何在四书五经中从未见识。","洛九天：呵，小侠不知，此乃前代武林神话“拳豪”卫天下的自传。","玩家：在下曾听说前代武林四奇中的“一枪屠龙”龙追舞擅使杀龙枪法，不知先生所说大侠可与之功法相似？","洛九天：哈哈哈哈……龙氏小儿，岂可与酷月争辉。卫老当年扁舟渡海，于蓬莱大战神龙，在澎湃自然中领悟野球拳法，三招绝杀恶龙。实为古今第一人，那是何等的豪勇！龙小子枪名屠龙，恐怕连龙的影子都没见过。","玩家：没想到江湖中还有如此厉害的人物，为何从未听说？","洛九天：卫老以天下为重，又怎会在这种跳梁小丑的舞台中出现。更何况当年拳试天下后，江湖黑道心胆俱裂，惶惶不可终日。几十年的太平盛世，又怎值得卫先生再出拳。","玩家：居然有如此奇招？不知大侠可晓得此套拳谱下落。","洛九天：不才洛某，正是先师弟子，也曾习得皮毛。","玩家：啊！望先生教我！")
	if (Uworld75 == 10) and (U75_sub1 == 20) and (U75_sub2 == 20) and (U75_sub3 == 20) and (U75_sub4 == 20) and (U75_sub5 == 20) and (HaveItem(384) == 1) then			-- 任务完成
		DelItem(384)
		Talk(2,"U75_prise","Hảo tiểu tử! Quả nhiên ta không nhìn lầm ngươi! Đến đây nào! Học nhanh thôi."," Võ học nhất đạo, thiên ngoại hữu thiên. Ngươi phải không ngừng luyện tập, bên cạnh có cái bia thử công phu có thể thử công lực. Chỉ cần tung một quyền có thể đánh vỡ nó, lúc đó quyền năng của ngươi đã thuộc vào bậc thần tiên của thiên hạ rồi. ")
	elseif (Uworld75 == 10) and (HaveItem(384) == 0) then			-- 任务中，信丢了
		AddEventItem(384)
		Msg2Player("Lại nhận được bức thư giới thiệu của Lạc Cửu Thiên. ")
		Talk(1,"","Cứ làm mất thế này, sao có thể làm chuyện lớn được? Thôi được, cho ngươi thêm một cơ hội nữa, ta viết lại một bức thư khác cho ngươi, nhớ đừng làm mất nữa nhé!")
	elseif (Uworld75 == 10) then
		Talk(1,""," Trước tiên ngươi phải vượt qua năm sư đệ khác, ta mới có thể dạy cho ngươi!")
	elseif (Uworld75 == 255) then
		Talk(1,""," Dã Cầu Quyền phải luyện tập hàng ngày mới có thể luyện thành tài được, ngươi cần có lòng nhẫn nại.")
	else
		Talk(1,""," Quyền Pháp Thiên, Chưởng Pháp Địa, Chỉ Pháp Tâm. Quyền Pháp....khó nhớ quá!")
	end
end;

function U75_get()
	Say(" Bộ quyền pháp này không thể cùng luyện tập với các chiêu nội công khác. Nếu ngươi muốn gia nhập vào các môn phái khác, thì không thể học được. Ngươi đã cân nhắc kỹ chưa?",2,"Ta đã nghĩ kỹ rồi, hãy cho ta học Dã Cầu Quyền. /U75_get_yes","Để ta suy nghĩ lại!/no")
end

function U75_get_yes()
	Talk(5,"U75_go","Tại muốn học Dã Cầu Quyền, không muốn nhập phái khác."," Ha ha! Đúng là Thiên tứ kỳ tài! Ta thấy gân cốt ngươi rất khỏe, thật hiếm có trên chốn giang hồ. Nhưng tất phải nhờ đến các huynh đệ khác mới có thể dạy ngươi được.","Đa tạ Sư phụ! ","ở đây ta có một bức thư, ngươi đem đến Thành Đô, Đại Lý, Phượng Tường, Biện Kinh tìm Phương Thích, Hoa Nông, Thái đại thúc, Phó Nam Băng và Trương Tuấn. Năm người này có vẻ đều đã đồng ý cho ngươi luyện tập kỹ năng này. ","Vâng! Sư bá.")
end

function U75_go()
	Talk(1,""," Đường đi rất hiểm trở khó khăn, ngươi nên chuẩn bị kỹ. Từ xưa đến nay những người làm nên nghiệp lớn, chưa ai là chưa từng nếm qua đau khổ. ")
	AddEventItem(384)				-- 洛九天介绍信
	SetTask(75,10)
	SetTask(52,0)					-- 子变量初始化
	SetTask(53,0)
	SetTask(54,0)
	SetTask(55,0)
	SetTask(56,0)
	AddNote("Nhận nhiệm vụ Quyền Khuynh Thiên Hạ: Cầm thư giới thiệu của Lạc Củu Thiên, đi Thành Đô tìm phương Thích, Đại Lý tìm Hoa Nông, Phượng Tường tìm Thái đại thúc, Biện Kinh tìm Phụ Nam Băng, Lâm An tìm Trương Tuấn, cầu học Dã Cầu Quyền. ")
	Msg2Player("Nhận nhiệm vụ Quyền Khuynh Thiên Hạ: Cầm thư giới thiệu của Lạc Củu Thiên, đi Thành Đô tìm phương Thích, Đại Lý tìm Hoa Nông, Phượng Tường tìm Thái đại thúc, Biện Kinh tìm Phụ Nam Băng, Lâm An tìm Trương Tuấn, cầu học Dã Cầu Quyền. ")
end

function U75_prise()
	Talk(1,"","Đệ tử xin nhận lời chỉ dạy.")
	DelItem(384)
	SetTask(75,255)
	AddRepute(30)
	if (HaveMagic(395) == -1) then		-- 必须没有技能的才给技能
		AddMagic(395)
	end
	AddNote("Nhiệm vụ Quyền Khuynh Thiên Hạ: Nhiệm vụ hoàn thành, học được kỹ năng Dã Cầu Quyền, danh vọng của bạn tăng thêm 30 điểm. ")
	Msg2Player("Nhiệm vụ Quyền Khuynh Thiên Hạ: Nhiệm vụ hoàn thành, học được kỹ năng Dã Cầu Quyền, danh vọng của bạn tăng thêm 30 điểm. ")
end

function no()
end
