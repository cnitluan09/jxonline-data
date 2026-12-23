Include([[\script\global\特殊用地\梦境\npc\路人_叛僧.lua]])
Include("\\script\\item\\levelup_item.lua")
Include("\\script\\global\\head_qianzhuang.lua")
Include("\\script\\global\\systemconfig.lua")
IncludeLib("SETTING")

TBMONTH = {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31}
strimg = "<link=image[0,1]:\\spr\\npcres\\enemy\\enemy111\\enemy111_pst.spr><link>"
function cg_getnextdate(oldday, num) --获得oldday的第num日的日期，比如060227的第5日为060304
	local nDay = tonumber(oldday)
	local nYear = floor(nDay / 10000)
	local nMonth = floor((nDay - nYear * 10000) / 100)
	nDay = nDay - nYear * 10000 - nMonth * 100 
	nDay = nDay + num
	
	while (nDay > TBMONTH[nMonth]) do
		nDay = nDay - TBMONTH[nMonth]
		if (nMonth == 12) then
			nMonth = 1
			nYear = nYear + 1
		else
			nMonth = nMonth + 1
		end
	end
	return (nYear * 10000 + nMonth * 100 + nDay)
end

function chuangong_main()
	-- VN_MODIFY_20060427
	if (1) then
		Say("Chức năng vẫn chưa Mở ra", 0)
		return
	end
	
	if (gb_GetModule("Truyền công") ~= 1) then
		Say("Xin lỗi! Chức năng truyền công đã đóng lại, thời gian mở lại xem trang chủ để biết thêm thông tin!", 0)
		return 
	end
	if (GetTask(TV_LAST_APPLY_TIME) > 0) then
		Say(": "..GetName().."Đã lâu không gặp! Hôm nay tìm ta có việc gì?",3, "Ta muốn hỏi thăm về chuyện truyền công./chuangong_info", "Ta muốn xin xóa bỏ truyền công!/cg_undo", "Chỉ là đến thăm Minh chủ!/OnCancel")
	else
		Say(": "..GetName().."Đã lâu không gặp! Hôm nay tìm ta có việc gì?",2, "Ta muốn hỏi thăm về chuyện truyền công./chuangong_info", "Chỉ là đến thăm Minh chủ!/OnCancel")
	end
end

function chuangong_info()
	if (gb_GetModule("Truyền công") ~= 1) then
		Say("Xin lỗi! Chức năng truyền công đã đóng lại, thời gian mở lại xem trang chủ để biết thêm thông tin!", 0)
		return 
	end
	local nowday = tonumber(date("%y%m%d"))
	local applytime = GetTask(TV_LAST_APPLY_TIME)
	if (applytime == 0) then
		Describe(strimg.."Người có đẳng cấp từ 100 đến 160 có thể chuyển công lực thành 1 viên 'Nguyên Thần Đơn', người từ cấp 10 trở xuống, chưa gia nhập môn phái và chưa bái sư chỉ cần uống 1 viên Nguyên Thần đơn sẽ cóp được tinh lực hơn người. Người từ 100~120 sau khi truyền công kinh nghiệm sẽ giảm 5%, người từ 121~150 sau khi truyền công kinh nghiệm sẽ giảm 10%, Người từ 150 trở lên sẽ giảm 20%. <color=yellow>Suy nghĩ kỹ chưa?<color>", 2, "Ta ngao du giang hồ đã lâu, muốn rửa tay gác kiếm!/chuangong_do", "Đương nhiên không phải! Chỉ là đến hỏi thăm 1 chút mà thôi!./OnCancel");
	elseif (nowday >= applytime ) then
		Describe(strimg.."Chuẩn bị truyền công! Ngươi quyết dịnh chưa? Đã truyền là không thể rút lại đâu đó!", 3, "Đúng vậy! ý ta đã quyết!./chuangong_dosure","Không! Tta muốn hủy bỏ truyền công! /cg_undo", "Đợi ta suy nghĩ thêm vài ngày./OnCancel");
	else
		Describe(strimg.."Ta đang chuẩn bị các vật liệu cần thiết để truyền công. Ta muốn đến"..(num2datestr(applytime))..", sau đó mới tiến hành", 2, "Quả là phiền Minh chủ, vãn bối cáo biệt tại đây!   /OnCancel", "Không! Tta muốn hủy bỏ truyền công! /cg_undo");
	end
end



function num2datestr(nday)
	local year = floor(nday / 10000) + 2000
	local month = mod( floor(nday / 100) , 100)
	local day = mod(nday, 100)
	return year.."năm"..month.."nguyệt "..day.."nhật "
end

function cg_undo()
	local nowday = GetTask(TV_LAST_APPLY_TIME)
	if (nowday > 0) then
		Describe(strimg.."Ta đến"..num2datestr(nowday).."là có thể truyền công cho ngươi, có thật ngươi không muốn truyền công không?",2,"Không! Ta không muốn truyền công!/cg_undo_sure", "Vâng! Ta muốn truyền công./OnCancel")
	else
		Describe(strimg.."Ngươi chưa xin phép truyền công, cần gì hủy bỏ!",1,"Kết thúc đối thoại/OnCancel")
	end
end

function cg_undo_sure()
	SetTask(TV_LAST_APPLY_TIME, 0)
	Describe(strimg.."Được! Nguyên liệu này ta tạm giữ lại, nếu lần sau muốn truyền công thì đến đây!",1,"Cảm ơn Minh chủ!/OnCancel")
end

function chuangong_do()
	local nEndLevel = GetLevel()
	local nRestExp = GetExp()
	if (nEndLevel < 100) then
		Describe(strimg.."Huynh đệ! Theo công lực của ngươi hiện nay không đủ để truyền công. Muốn truyền công phải từ <color=yellow>cấp 100<color> trở lên, ngươi cần phải luyện thêm!",1,"Ta biết rồi!/OnCancel")
		return
	end
	if (nEndLevel >= 160) then
		Describe(strimg.."Đẳng cấp của bạn nhỏ hơn 100 cấp hoặc hơn 160 không thể truyền công!",1,"Ta biết rồi!/OnCancel")
		return
	end
	
	local nLevelFullExp = tonumber(GetTabFileData(FILE_LEVEL, nEndLevel+ 1, 2))
	local fPerc = format("%.2f", (nEndLevel)+(nRestExp/nLevelFullExp))
	
	local str = strimg.."Với võ công của ngươi hiện nay, nếu truyền công sẽ chuyển hóa đẳng cấp <color=yellow> "..fPerc.."<color>sẽ tổn thất kinh nghiệm"..(100 - exp_getRate(nEndLevel)).." %Nguyên Thần đơn"
	str = str..client_main(nEndLevel, nRestExp)
	Describe(str..", nhưng ta cần phải chuẩn bị một tuần, trong thời gian này, ngươi có thể xóa bỏ truyền công, muốn luyện đến một trình độ nhất định thì không dễ, trong thời gian này hãy cố gắng luyện công.",2,"Minh chủ! Ta đã quyết tâm quy ẩn, ông có thể bắt đầu chuẩn bị!/chuangong_doprepair1","Như thế! Để ta suy nghĩ lại xem!/OnCancel")
end

function chuangong_doprepair1()
	local nowday = tonumber(date("%y%m%d"))
	local nextday = cg_getnextdate(nowday, 7)
	SetTask(TV_LAST_APPLY_TIME , nextday);
	WriteLog(" [Truyền công]:"..nowday.." Acc:"..GetAccount().."Role:"..GetName().."Đề nghị truyền công")
	Describe(strimg.."Được! Ta lập tức chuẩn bị thủ tục truyền công của ngươi, 1 tuần sau <color=yellow>"..num2datestr(nextday).."<color> ngươi hãy đến, ta sẽ truyền công cho ngươi! Đương nhiên ngươi lúc nào cũng có thể đến chỗ ta xóa bỏ truyền công.", 1,"Đa tạ Minh chủ! Tuần sau ta sẽ quay lại!/OnCancel")
	Msg2Player("Tuần sau hãy đến gặp Độc cô kiếm để chính thức truyền công, đồng thời nhận được Nguyên Thần Đơn! Cũng có thể xóa bỏ truyền công!")
end

function chuangong_dosure()
	if (GetLevel() < 100 or GetLevel() >= 160) then
		Say("Đẳng cấp của bạn nhỏ hơn 100 cấp hoặc hơn 160 không thể truyền công!",0)
		return
	end
	if (CalcItemCount(2,0,-1,-1,-1) > 0) then
		Say("Lúc truyền công không thể mặc trang bị, xin hãy bỏ trang bị ra!",0)
		return
	end
	Describe(strimg.."Truyền công cần phải trả 2 tấm ngân phiếu, bạn đã bỏ vào hành trang chưa? Bạn xác định muốn truyền công?",2, "2 tấm ngân phiếu đã chuẩn bị xong, xác định!/chuangong_doit1", "Để ta xem lại/OnCancel")
end

function chuangong_doit1()
	if (GetLevel() < 100 or GetLevel() >= 160) then
		Say("Đẳng cấp của bạn nhỏ hơn 100 cấp hoặc hơn 160 không thể truyền công!",0)
		return
	end
	Describe(strimg.."Xác định lại lần nữa!",2, "Xác định!/chuangong_doit", "Để ta xem lại/OnCancel")
end

function chuangong_doit()
	if (GetLevel() < 100 or GetLevel() >= 160) then
		Say("Đẳng cấp của bạn nhỏ hơn 100 cấp hoặc hơn 160 không thể truyền công!",0)
		return
	end
	local result = qz_use_silver(2, " [Truyền công]")
	if ( result == 0) then
		Describe(strimg.."Ngươi không đủ 2 tấm ngân phiếu, ta không thể truyền công!", 1, "Ta sẽ chuẩn bị lại!/OnCancel")	
		return
	elseif (result ~= 1) then
		return 
	end
	SetTask(TV_LAST_APPLY_TIME, 0)
	
	local nowday = tonumber(date("%y%m%d"))
	
	local logstr = " [Truyền công]:"..nowday.." Acc:"..GetAccount().."Role:"..GetName().." Truyền công thành công! Level:"..GetLevel().." Exp:"..GetExp();
	
	
	DoClearSkillCore()
	DoClearPropCore()
	UpdateSkill()
	local endlevel = GetLevel()
	local restexp = GetExp()
	
	ST_LevelUp(80 - endlevel)
	local param5 = chuangong_item(endlevel, restexp)
	logstr = logstr.." ItemParam5:"..param5
	WriteLog(logstr)
end

function chuangong_item(level,restexp)
	if (restexp <0) then
		restexp = 0
	end
	
	nIt = AddItem(6,1,1061,1,0,0,0)
	SetItemMagicLevel(nIt, 1, level)
	SetItemMagicLevel(nIt, 2, restexp)

	m1 = GetByte(restexp, 3)
	m2 = GetByte(restexp, 4)
	m = m1
	m = SetByte(m1, 2, m2)
	
	n1 = SetByte(restexp, 3,0)
	n =  SetByte(n1, 4, 0)

	SetItemMagicLevel(nIt, 3, m)
	SetItemMagicLevel(nIt, 4, n)
	SetItemMagicLevel(nIt, 5, FileName2Id(GetName()))
	SyncItem(nIt)
	return GetItemParam(nIt, 5)
end

function OnCancel()
end