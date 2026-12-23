Include("\\script\\global\\login_head.lua")
Include("\\script\\global\\head_qianzhuang.lua")
TV_LAST_APPLY_TIME = 1571 -- 上次申请传功时间
TBMONTH = {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31}
strimg = "<link=image[0,1]:\\spr\\npcres\\enemy\\enemy111\\enemy111_pst.spr><link>"

function chuangong_login()
	if (GetTask(TV_LAST_APPLY_TIME) > 0) then
		local nowday = tonumber(date("%y%m%d"))
		local applytime = GetTask(TV_LAST_APPLY_TIME)
		if (nowday >= applytime ) then
			Describe(strimg.."Hiện ngươi <color=yellow>đã chuẩn bị xong truyền công<color>, có thể đến chỗ ta truyền công bất kỳ lúc nào!", 2, "Ta biết rồi!/cg_OnCancel", "Ta không muốn truyền công!/cg_undo");
		else
			Describe(strimg.."Bạn hiện đã <color=yellow>chuẩn bị hoàn tất"..(num2datestr(applytime)).." <color>, đã có thể lập tức truyền công!", 2, "Đa tạ Minh chủ thức tỉnh! Vãn bối cáo biệt!/cg_OnCancel", "Ta không muốn truyền công!/cg_undo");
		end
	end
end

function chuangong_msg()
	print("msgmsg")
	if (GetTask(TV_LAST_APPLY_TIME) > 0) then
		local nowday = tonumber(date("%y%m%d"))
		local applytime = GetTask(TV_LAST_APPLY_TIME)
		if (nowday >= applytime ) then
			Msg2Player("Hiện tại <color=yellow>bạn đã đăng ký thành công truyền công<color=>, có thể đến chỗ Độc Cô Kiếm để truyền thụ. Truyền công cần 2 Ngân phiếu, xin hãy chuẩn bị!")
		else
			Msg2Player("Hiện tại <color=yellow>bạn đã đăng ký thành công truyền công, thời gian truyền công tại"..(num2datestr(applytime)).."<color>. Truyền công cần 2 Ngân phiếu, xin hãy chuẩn bị!")
		end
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
		Describe(strimg.."Ta đến"..num2datestr(nowday).."là có thể truyền công cho ngươi, có thật ngươi không muốn truyền công không?",2,"Không! Ta không muốn truyền công!/cg_undo_sure", "Vâng! Ta muốn truyền công./cg_OnCancel")
	else
		Describe(strimg.."Ngươi chưa xin phép truyền công, cần gì hủy bỏ!",1,"Kết thúc đối thoại/cg_OnCancel")
	end
end

function cg_undo_sure()
	SetTask(TV_LAST_APPLY_TIME, 0)
	Describe(strimg.."Được! Nguyên liệu này ta tạm giữ lại, nếu lần sau muốn truyền công thì đến đây!",1,"Cảm ơn Minh chủ!/cg_OnCancel")
end

function cg_OnCancel()
		
end

if (GetProductRegion() ~= "vn") then
	login_add(chuangong_msg, 2)
end
