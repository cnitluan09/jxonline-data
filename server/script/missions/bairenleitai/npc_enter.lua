-- ====================== 文件信息 ======================

-- 剑侠情缘网络版大陆版 - 
-- 文件名　：npc_enter.lua
-- 创建者　：子非魚
-- 创建时间：2011-05-03 16:50:24

-- ======================================================
Include("\\script\\activitysys\\npcdailog.lua")
Include("\\script\\missions\\basemission\\lib.lua")
Include("\\script\\lib\\log.lua")

function bairen_dialog()
	local tbOpt = {};
	tinsert(tbOpt, {"Ta muốn vào Lôi Đài Hoàng Thành Tư", onEnterHunbredArena});
	tinsert(tbOpt, {"Về Lôi Đài Hoàng Thành Tư", onHelpHunbredArena})
	tinsert(tbOpt, {"Kết thúc đối thoại", oncancel})
	CreateNewSayEx("<npc>Lôi Đài Hoàng Thành Tư là để cho những cao thủ trên giang hồ có một cơ hội vang danh của mình trong thiên hạ. Nêu như làm Lôi Chủ liên tiếp đánh bại những người khiêu chiến, sẽ vang danh thiên hạ, thậm chí có thể trực tiếp đI vào Hoàng Thành, vì nước mà báo đền ơn.", tbOpt)
end

function onEnterHunbredArena()
	
	DynamicExecuteByPlayer(PlayerIndex, "\\script\\missions\\bairenleitai\\hundred_arena.lua", "HundredArena:NpcEnter")	
	tbLog:PlayerActionLog("TinhNangKey","BaoDanhBachNhanLoiDai")
end

function onHelpHunbredArena()
	local tbOpt = {};
	tinsert(tbOpt, {"Ta muốn vào Lôi Đài Hoàng Thành Tư", onEnterHunbredArena});
	tinsert(tbOpt, {"Kết thúc đối thoại", oncancel});
	
	CreateNewSayEx("<npc>Lôi Đài Hoàng Thành Tư {{sẽ được mở mỗi ngày vào lúc 12:00 đến 0:00 sẽ kết thúc }}. <enter> Lôi Đài Hoàng Thành Tư tạm thời thiết kế 5 lôi đài, trong đó {{Lôi Đài 1 }} là Lôi Đài Chủ, chỉ có giành thắng lợi ở Lôi Đài này mới có thể được nhân sỹ võ lâm công nhận."
		.."Mỗi lần lên đài là {{3 phút }}, nếu như trong khoảng thời gian này hai bên bất phân thắng bại, lúc đó {{sẽ lấy người chịu sát thương ít hơn }} làm lôi chủ, và tiếp nhận khiêu chiến tiếp tục của các cao thủ khác."
		.."Nếu không có cao thủ nào dám khiêu chiến với Lôi Chủ, Hoàng thành Tư sẽ phái ra cao thủ của thập đại môn phái lên đài khiêu chiến, Lôi Chủ cần phải trong vòng {{ 3 phút }} đánh bại, nếu không sẽ bị tính là bại trận"
		.."<enter>Chú ý: cần phải sử dụng khinh công nhảy lên lôi đài tỷ võ.",
		tbOpt);
end
