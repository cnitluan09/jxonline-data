-- 华山 绝顶 建帮NPC
-- ByÊºDan_Deng(2003-09-23)
--edit by 小浪多多(2007-09-14)
Include("\\script\\global\\repute_head.lua")
Include("\\script\\misc\\league_cityinfo.lua")
Include("\\script\\tong\\tong_check.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
--Include("\\script\\task\\metempsychosis\\translife_6.lua")
--Include("\\script\\task\\metempsychosis\\translife_7.lua")
--Include("\\script\\task\\metempsychosis\\translife_8.lua")

function about_tong()
	Talk(6,"","Ngươi hỏi lập bang hội cần có những điều kiện gì? Để từ từ ta giải thích cho nghe!","Phải là người đã xuất sư, không ở trong bất cứ bang hội nào. Lực thống soái thấp nhất 30 điểm!","Sau khi hội đủ những yêu cầu trên, ngươi có thể tham gia chiến trường Tống Kim lấy được cây Vũ Vương kiếm để làm tín vật bang chủ, sau đó tiến hành lập bang hội","Trước tiên ngươi phải có năng lực, trong 3 ngày phải tìm ít nhất 16 người cùng chí hướng gia nhập, nếu không cũng chẳng có cách nào. 3 ngày đó có thể gọi là 'Thời kỳ khảo nghiệm'.","Sau khi bang hội của ngươi được ít nhất 16 người, trên giang hồ sẽ tiến hành khảo nghiệm. Nếu sau 3 ngày vẫn chưa đủ 16 người thì giang hồ vẫn chưa thừa nhận bang hội này","Cuối cùng! Để lập được bang phái thì cần phải có số vốn lớn. Hãy nỗ lực đạt được mục tiêu nhé!")
end



function main(sel)
	Tong_name,oper = GetTong()
	if (oper == 0) and (GetTask(99) == 1) then
		Say("Tiếp tục lập bang hội của ngươi, bắt đầu sự nghiệp giang hồ đi!",2,"Bắt đầu lập bang/Direct_CreateTong","Đợi thêm một chút/wait_a_moment")
	elseif (oper == 0) and (GetCamp() == 4) and (GetLevel() >= 50) and (GetReputeLevel(GetRepute()) >= 6) and (GetLeadLevel() >= 30) and (HaveItem(195) == 1) then
		Talk(6,"create_pay","Cho hỏi ta làm sao có thể giống như ngài, lập bang phái và làm bang chủ?","Trước tiên ngươi phải có năng lực, trong 3 ngày phải tìm ít nhất 16 người cùng chí hướng gia nhập, nếu không cũng chẳng có cách nào. 3 ngày đó có thể gọi là 'Thời kỳ khảo nghiệm'.","Sau khi bang hội của ngươi được ít nhất 16 người, trên giang hồ sẽ tiến hành khảo nghiệm. Nếu sau 3 ngày vẫn chưa đủ 16 người thì giang hồ vẫn chưa thừa nhận bang hội này","Sau khi ngươi có đủ năng lực lãnh đạo và uy tín giang hồ, thì tìm một vật phẩm đặc biệt để làm tín vật của chưởng môn. Ví dụ như tham gia Tống Kim lấy được Nhạc Vương kiếm","Nhạc Vương kiếm? Ngài nói là cây kiếm này phải không?","Hoá ra ngươi đã có nó! Không sai! Quả là tuổi trẻ tài cao!")
	else				-- 此部份为缺省对话，待扩充。
		local tbOpt = {
			{"Hỏi về việc thành lập bang hội", about_tong},
			--{"Ta Hỏi xem làm thế nào để trùng sinh 6", TransLife6.ShowMainDlg, {TransLife6}},
			--{"Hỏi xem làm thế nào Trùng sinh 7", TransLife7.ShowMainDlg, {TransLife7}},
			--{"Muốn hỏi về trùng sinh 8", TransLife8.ShowMainDlg, {TransLife8}},
			{"Không có việc gì", nothing},
		}
		CreateNewSayEx("<npc> Ngươi có chuyện gì không vậy?", tbOpt)
	end
end

function create_pay()
	Say("Bây giờ chỉ cần ngươi có thêm số vốn lớn là được, có thể là 100 vạn lượng",2,"Không thành vấn đề, ta đã có đủ 100 vạn lượng rồi./create_pay_yes","Sao nhiều thế? ít lại một chút được không?/create_pay_no")
end

function create_pay_yes()
	if (GetCash() >= 1000000) then
		if not %tong_check_create()then
			return
		end
		Pay(1000000)				-- 收费
		DelItem(195)			-- 删除相关道具
		SetTask(99,1)				-- 并打上标记（同时定义为帮派中的第一个人（即帮主本人））
		Direct_CreateTong()		-- 开始建帮
	else
		Talk(1,"","Dường như ngươi không có đủ tiền, như thế không ổn, đợi khi ngươi có đủ tiền thì đến tìm ta.")
	end
end

function create_pay_no()
	Talk(1,"","Để duy trì bang hội hoạt động bình thường thì mất rất nhiều tiền, nếu ngươicòn ở đây trả giá thì ta e bang hội sẽ khó thành lậ ")
end

function Direct_CreateTong()
	CreateTong(1)				-- 弹出建帮对话框，结束脚本控制
end

function wait_a_moment()
end

--得到一个玩家所在帮会占领的城市,返回索引值
function gettongownercity()
	--得到玩家帮会名称
	local strTongName = GetTongName()
	if (strTongName == nil or strTongName == "") then
		return 0
	end

	--分别得到七大城市的帮会名称与玩家帮会名称对比
	local strCityTongName

	for nCityID=1, 7 do
		strCityTongName = GetCityOwner(nCityID)
		if (strCityTongName ~= "" and strCityTongName == strTongName) then 
			return nCityID
		end
	end
	
	--表示玩家所在的帮会没有占领城市
	return 0
end

-- 检查领奖条件
function check_award_condition(city_index, show_talk)
	if (city_index == 0) then
		if (show_talk == 1) then
			Talk(1, "", "<#> Chỉ có bang phái chiếm được thành thị mới nhận được phần thưởng, hãy dẫn anh em của mình đi chiếm một thành nào đi!")
		end
		return 0
	end
	
	local tong_master = GetTongMaster()
	local player_name = GetName()
	if (tong_master ~= player_name) then
		if (show_talk == 1) then
			Talk(1, "", "<#> Chỉ có bang chủ mới mới lãnh được phần thưởng của bang phái, gọi bang chủ của các ngươi tới đây")
		end
		return 0
	end
	
	local wday = tonumber(date("%w"))	-- 今天是星期几？
	local hour = tonumber(date("%H"))
	if (wday ~= 1 or hour < 9 or hour >= 20) then
		if (show_talk == 1) then
			Talk(1, "", "<#>9:00~20:00 thứ hai hằng tuần mới là thời gian nhận thưởng, xin hãy nhẫn nại chờ đợi")
		end
		return 0
	end

	local date = tonumber(date("%Y%m%d"))
	if (date == get_citybonus_date(city_index)) then
		if (show_talk == 1) then
			Talk(1, "", "<#> Phần thưởng tuần này đã lãnh rồi, hẹn tuần sau hãy tới")
		end
		return 0
	end

	return 1
end

-- 领取城主帮会奖励
function talk_citytong_award()
	local city_index = gettongownercity()
	if (check_award_condition(city_index, 1) == 1) then
		Say("<#> Nhận phần thưởng Thành chủ bang phái",
			2,
			"<#> ta muốn lãnh 60 cái/#take_tong_award(60)",
			"<#> Tạm thời ta không lãnh đâu/nothing")
	end
end

-- 领取红包
function take_tong_award(count)
	-- 一个红包占一个格子
	if (CalcFreeItemCellCount() < count) then
		Talk(1, "", "<#> Hành trang của ngươi đã đầy, chỉnh lý lại xong mới đến lãnh thưởng.")
		return
	end
	
	local city_index = gettongownercity()
	if (check_award_condition(city_index, 0) == 0) then
		return
	end
	
	local today = tonumber(date("%Y%m%d"))
	set_citybonus_date(city_index, today)
	-- 给红包
	for i = 1, count do
		AddItem(6,1,1535,1,1,1)
	end
	local msg =	date("[%y-%m-%d %H:%M] ") .. GetAccount() .. "(".. GetName().. ") get " .. count .. " <#>Đại hồng bao from Kim Sơn Chưởng Môn Nhân"
	WriteLog(msg);
	Talk(1, "", "<#> Đây là phần thưởng của các ngươi nhận lấy đi")
end
