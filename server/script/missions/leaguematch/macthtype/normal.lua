--==============一般比赛相关数据===============
/*
if (not WLLS_HEAD) then
	return
end
*/
-- 奖励规则，奖品表
function tmp_help_award(tbData, nLevel)
	local tbAward	= tbData.award_rank[nLevel]
	local str = "    1. Phần thưởng tích lũy: bên thắng nhận được "..(5*nLevel).." điểm, hòa "..(2*nLevel).." điểm, thua: 0 điểm. Mỗi trận đấu sẽ có thêm <color=red>điểm thưởng kinh nghiệm<color>. Thắng hay thua đều có điểm thương tương ứng\n"
		.."    2. Phần thưởng xếp hạng: Sau khi giai đoạn đấu kết thúc, căn cứ vào thành tích chiến đội, sẽ xếp hạng <color=red> từ 1 đến "..tbAward[getn(tbAward)][1].."<color>, thành viên có thể nhận được phần thưởng xếp hạng (điểm vinh dự).\n"
		.."    <t> Phần thưởng xếp hạng: \n"
		.."   thứ hạng    phần thưởng"
	if (tbData.max_member ~= 1) then
		str	= str.."(Thành viên chiến đội mỗi người)"
	end

	local nLastRank	= 1
	for nAward = 1, getn(tbAward) do
		local nRank	= tbAward[nAward][1]
		local szRank
		if (nLastRank == nRank) then
			szRank	= nRank
		else
			szRank	= nLastRank.."-"..nRank
		end
		str = str.."\n"..strfill_left(format("    thứ %s ", szRank), 16)..tbAward[nAward][2].." điểm vinh dự"
		nLastRank	= nRank + 1
	end

	return str
end

-- 帮助文字
-- 格式1：
--	{"项目名称", "帮助内容", 1/2(限定，可选)},
--	限定：1、只针对单人类型；2、只针对多人；nil、全部（下同）
-- 格式2：
--	{"项目名称", function(返回帮助内容的函数), 1/2(限定，可选)},
-- 格式3：
--	{
--		"项目名称",
--		{
--			"新秀赛帮助内容",
--			"高级赛帮助内容",
--		},
--		1/2(限定，可选)
--	},
tmp_help = {
	{
		"<t> Giới thiệu ",
		{
			"    Loại hình Võ lâm kiệt xuất liên đấu lần này là <color=red><s><color>, người tham gia đẳng cấp phải từ <color=red>80-119<color>. Người chơi đến gặp <color=red>Sứ giả kiệt xuất<color> báo danh thành lập chiến đội, sau đó vào Hội trường liên đấu Kiệt xuất tiến hành thi đấu",
			"    Loại hình Võ lâm liên đấu lần này là <color=red><s><color>, người than gia đẳng cấp phải từ <color=red>80~199 <color>và <color=red>120 trở lên<color>. Đến gặp <color=red>Sứ Giả Liên Đấu<color>, báo danh thành lập chiến đội, sau đó vào Hội trường võ lâm liên đấu tiến hành thi đấu",
			"    Loại hình Võ lâm liên đấu lần này là <color=red><s><color>, người than gia đẳng cấp phải từ <color=red>80~199 <color>và <color=red>120 trở lên<color>. Đến gặp <color=red>Sứ Giả Liên Đấu<color>, báo danh thành lập chiến đội, sau đó vào Hội trường võ lâm liên đấu tiến hành thi đấu",
		}
	},
	{"Quy trình báo danh tham gia thi đấu", "    Trong giai đoạn thi đấu, người chơi có thể báo danh tham gia bất cứ các loại hình thi đấu nào, nhưng không được phép thành lập chiến đội mới", 1},
	{"Quy trình báo danh tham gia thi đấu", "Báo danh tham gia <s>, cần phải thành lập chiến đội. Người chơi có thể lựa chọn chiến đội của mình, cũng có thể gia nhập chiến đội người khác. Sau khi đội trưởng tổ đội với người khác, sẽ nói chuyện với Quan viên <t>, chọn <color=red>chiến đội <t> của ta, chiến đội lập tức được thành lập. Số lượng thành viên tối đa là <color=red><d> người<color><e>.", 2},
	{"Rời khỏi đội thi đấu", "    Trong <color=red>giai đoạn nghỉ cách khoảng<color>, người chơi có thể tùy ý thoát ly chiến đội. Trong giai đoạn thi đấu, nếu chiến đội của mình <color=red>chưa đến lúc thi đấu<color>, người chơi có thể tự ý rời khỏi chiến đội, nếu đã đấu rồi thì không thể rời đội. <color=yellow>Sau khi rời khỏi chiến đội sẽ không được nhận phần thưởng xếp hạng<color>. <color=yellow>Sau khi rời khỏi chiến đội người chơi sẽ không thể quay trở lại thi đấu<color>.", 1},
	{"Rời khỏi đội thi đấu", "    Trong <color=red>giai đoạn nghỉ cách khoảng<color>, người chơi có thể tùy ý thoát ly chiến đội. Trong giai đoạn thi đấu, nếu chiến đội của mình <color=red>chưa đến lúc thi đấu<color>, người chơi có thể tự ý rời khỏi chiến đội, nếu đã đấu rồi thì không thể rời đội. <color=yellow>Sau khi rời khỏi chiến đội sẽ không được nhận phần thưởng xếp hạng<color>. Nếu đội trưởng rời khỏi đội thì quyền đội trưởng sẽ được chuyển giao cho người khác. <color=yellow>nếu chiến đội không còn ai thì sẽ tự động bị giải tán<color>. Mỗi lần liên đấu kết thúc, chiến đội nào không phù hợp cho lần sau cũng sẽ tự động bị giải tán", 2},
	{"Số trận thi đấu", "Mỗi tuần từ thứ Hai đến thứ Sáu, từ <color=red>19h00 - 20h00<color> có thể đấu <color=yellow>4 trận<color>. 2 ngày còn lại từ <color=red>18h:00 - 19h00<color> và <color=red>20h:00 - 21h00<color> có thể đấu <color=yellow>8 trận<color>. Toàn giai đoạn thi đấu <color=red>(Mỗi tháng nghỉ 1 ngày để nhận thưởng)<color> đấu tất cả <color=yellow>108 trận<color>. Mỗi chiến đội tham gia tối đa <color=red>48 trận<color> "},
	{"Lưu trình thi đấu", "    Đội viên của chiến đội đối thoại với <t> để vào hội trường <t>, sau đó tiếp tục đối thoại với quan viên trong hội trường để được đưa vào khu vực chuẩn bị. Đến giờ thi đấu, đội viên tham gia sẽ tự động được đưa vào đấu trường. <color=red>Có thể tự do chọn binh khí và trang bị<color>."},
	{"Quy tắc thi đấu",	-- 单人
[[    1. Trong thời gian thi đấu, hạ gục đối thủ lập tức giành thắng lợi
    2. Trong thời gian thi đấu lập tức bị xử thua <color=red>nếu 1 bên không còn lại 1 thành viên nào<color>  
    3. Nếu kết thúc trận đấu thành viên 2 bên đều bằng nhau, hệ thống sẽ phán bên nào ít bị đánh trúng nhất là đội thắng. Nếu vẫn bằng nhau thì xử hòa
    4. Nếu đội nào không kịp vào đấu trường sẽ bị xử thua, <color=red>đội kia được tính thắng<color>
    5. Tính điểm: đội thắng <pw> điểm; hòa <pt> điểm; thua 0 điểm
    6. Đội viên thi đấu chỉ được phép sử dụng các loại dược liệu mua trong Dược điếm
    7. <color=red>10 giây sau khi vào đấu trường là bắt đầu chiến đấu<color>, thời gian thi đấu là 14 phút 50 giây
    8. cách khoảng nghỉ giữa 2 trận thi đấu là <color=red>10 phút<color>. <color=red>Thời gian chuẩn bị <color> 5 phút
]], 1},
	{"Quy tắc thi đấu",	-- 多人
[[    1. Trong thời gian thi đấu <color=red>bên nào bị tử vong toàn bộ<color> lập tức bị thua, thi đấu kết thúc
    2. Trong thời gian thi đấu <color=red>nếu 1 bên không còn lại 1 thành viên nào thua<color> lập tức bị xử 
    3. Hết thời gian thi đấu <color=red>đội nào còn lại nhiều thành viên nhất là thắng<color>. Nếu số người <color=red>2 bên bằng nhau<color> thì bên nào bị đánh trúng ít nhất sẽ giành phần thắng. Nếu vẫn bằng nhau sẽ xử hòa
    4. Nếu đội nào không kịp vào đấu trường sẽ bị xử thua, <color=red>đội kia được tính thắng<color>
    5. Tính điểm: đội thắng <pw> điểm; hòa <pt> điểm; thua 0 điểm
    6. Đội viên thi đấu chỉ được phép sử dụng các loại dược liệu mua trong Dược điếm
    7. <color=red>10 giây sau khi nhập trường là bắt đầu chiến đấu<color>; thời gian thi đấu là 14 phút 50 giây
    8. thời gian chuẩn bị cho mỗi trận đấu là <color=red>5 phút<color>
]], 2},
	{"Số lần bị đánh trúng",
[[Số lần bị đánh trúng: tức số lần bị tổn thương do đối phương dùng bùa chú, độc hoặc bị đánh trúng

Quy tắc tính số lần bị đánh trúng
    1. Mỗi lần bị đối phương đánh trúng khiến máu bị tụt
    2. Bị trúng bùa của đối phương khiến lượng máu bị mất
    3. Bị phản đòn của đối phương khiến bị tụt máu
    4. Bị trùng độc của đối phương khiến bị tụt máu
    5. Nếu vì sử dụng kỹ năng mà phải tụt máu thì không bị tính vào số lần bị đánh trúng
]]
	},
	{"Quy tắc báo danh", "     <color=red>Điểm tích lũy thi đấu <t> <color>dùng để làm căn cứ xếp hạng <t>. Kết thúc trận đấu, đội thắng nhận được <color=red><pw> <color>điểm, hòa <color=red><pt> <color> điểm, thua <color=red>0<color> điểm. Mỗi lần <t> kết thúc, căn cứ vào <color=red>tổng điểm của chiến đội<color> để xếp thứ hạng. Nếu điểm tương đồng sẽ căn cứ vào <color=yellow>tỷ lệ thắng<color> để xếp hạng. nếu tỷ lệ thắng cũng tương đồng sẽ căn cứ vào <color=green> tổng số thời gian tham gia thi đấu của mỗi chiến đội<color> để xếp hạng. Giai đoạn thi đấu <t> sau, điểm tích lũy sẽ được tình lại từ đầu"},
	{"Quy tắc giải thưởng", tmp_help_award},
}

tmp_main = {	--officer主对话
	"Giang hồ phong ba loạn khởi, nhưng bỉ cực thái lai. Đến khi có 1 anh hùng kiệt xuất xuất hiện cũng là lúc 1 trang sử mới được viết nên. Ai sẽ là anh hùng hào kiệt thống nhất thiên hạ loạn tranh này về một mối?",
	"Nhằm để tránh anh hùng hào kiệt một lần nữa phân tranh có lợi cho Kim binh, Độc Cô Minh chủ đã cho tổ chức những cuộc tranh hùng quy mô để tìm ra nhân tài phục quốc. ",
	"Nhằm để tránh anh hùng hào kiệt một lần nữa phân tranh có lợi cho Kim binh, Độc Cô Minh chủ đã cho tổ chức những cuộc tranh hùng quy mô để tìm ra nhân tài phục quốc. ",
}

tmp_creat = "    sau khi lập chiến đội tham gia <s>, bạn có thể <color=red>tự mình là đội trưởng<color><enter>"
	.."    Sau khi lập chiến đội, bất cứ lúc nào bạn cũng có thể mời người khác tham gia hoặc tham gia vào tổ đội người khác. Mỗi chiến đội chỉ được tối đa <d> người (cả đội trưởng). <color=red>Nếu chưa đến lúc thi đấu<color> và cũng <color=red>chưa đấu qua trận nào<color>, ngươi có thể tùy ý ly khai chiến đội. Ngươi xác định lập chiến độ của mình chứ?"

--====Functions====
--返回当前角色可以参加的比赛类型，nil为不能参赛
function tmp_player_type()
	local nLevel = wlls_player_level()
	return iif(nLevel > 0, nLevel, nil)
end

--检查当前角色是否可以加入指定的战队
function tmp_check_addmem(n_capidx, n_lid, n_mtype)
	if (n_mtype ~= wlls_player_type()) then
	 	return "Xin lỗi! Đội viên trong nhóm:"..GetName().." và <color=red>loại hình tham gia thi đấu<color> của chiến đội bạn không phù hợp! Cho nên không thể vào chiến đội của bạn!"
	end
end

function tmp_str(str, tbData)
	str	= gsub(str, "<s>", tbData.name)
	str	= gsub(str, "<d>", tbData.max_member)
	str	= gsub(str, "<e>", tbData.addmem_ex)
	return str
end

function tmp_process_data(tbData)
	-- 默认值
	if (not tbData.addmem_ex) then
		tbData.addmem_ex	= ""
	end
	if (not tbData.text_creat) then
		tbData.text_creat	= tmp_str(tmp_creat, tbData)
	end
	if (not tbData.player_type) then
		tbData.player_type	= tmp_player_type
	end
	if (not tbData.check_addmem) then
		tbData.check_addmem	= tmp_check_addmem
	end

	--建立地图索引（快速找到某一地图对应的比赛类型、场地组编号、场地类型）
	local tbMapIdx = {}
	for nMType, tbMType in tbData.match_type do
		for nGroup, tbGroup in tbMType.map do
			for i = 1, 3 do
				tbMapIdx[tbGroup[i]] = {nMType, nGroup, i}
			end
		end
	end
	tbData.map_index = tbMapIdx

	-- 处理帮助文字
	local nCount = 0
	local nMultiple = iif(tbData.max_member == 1, 1, 2)
	local tbSpecialHelp	= tbData.help_msg	-- 特定帮助信息
	if (not tbSpecialHelp) then
		tbSpecialHelp	= {}
	end
	tbData.help_msg	= {}
	for _, tbTopic in tmp_help do
		local szTitle	= tmp_str(tbTopic[1], tbData)
		local varText, nLimit
		if (tbSpecialHelp[tbTopic[1]]) then	-- 有自定义帮助信息
			varText	= tbSpecialHelp[tbTopic[1]]
			nLimit	= nil
		else
			varText	= tbTopic[2]
			nLimit	= tbTopic[3]
		end
		if (not nLimit or nLimit == nMultiple) then
			nCount	= nCount + 1
			local szType	= type(varText)
			local tbText	= {"", ""}
			if (szType == "function") then
				tbText[1]	= varText(tbData, 1)
				tbText[2]	= varText(tbData, 2)
			elseif (szType == "table") then
				tbText[1]	= varText[1]
				tbText[2]	= varText[2]
			else
				tbText[1]	= tostring(varText)
				tbText[2]	= tbText[1]
			end

			tbData.help_msg[nCount]	= {}
			for nLevel = 1, 2 do
				tbText[nLevel]	= tmp_str(tbText[nLevel], tbData)
				tbText[nLevel]	= gsub(tbText[nLevel], "<t>", WLLS_LEVEL_DESC[nLevel])
				tbText[nLevel]	= gsub(tbText[nLevel], "<pw>", 5*nLevel)
				tbText[nLevel]	= gsub(tbText[nLevel], "<pt>", 2*nLevel)
				tbData.help_msg[nCount][nLevel]	= {
					gsub(szTitle, "<t>", WLLS_LEVEL_DESC[nLevel]),
					tbText[nLevel],
				}
			end
		end
	end

	-- 处理Officer主对话文字
	tbData.text_main[1]	= tmp_main[1]..tbData.text_main[1]
	tbData.text_main[2]	= tmp_main[2]..tbData.text_main[2]
end
