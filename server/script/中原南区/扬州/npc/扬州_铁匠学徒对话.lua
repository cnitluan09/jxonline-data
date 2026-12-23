--中原南区 扬州府 铁匠学徒对话
Include("\\script\\global\\fantasygoldequip\\fantasygoldequip_npc.lua")

function main()
	local nNpcIndex = GetLastDiagNpc()
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbOption = {"<dec><npc>Một ngày làm trò suốt đời làm trò.Sư phụ nói rồi,ông ấy không có con trai,100 năm sau cái tiệm rèn này sẽ là của ta"}
	if IS_FANTASY_OPEN == 1 then
		tinsert(tbOption, "Tìm hiểu thông tin trang bị Huyền Kim/fantasygoldequip_entry")
	end
	tinsert(tbOption, "Ta chỉ đến chơi/Cancel")

	CreateTaskSay(tbOption);
end

function fantasygoldequip_entry()

	local tbOption = {
		"<dec><npc>Đã bao nhiêu năm rồi,không ngờ đến từ ngày ta thoát khỏi đảo Nguyệt Ca đã mai danh ẩn tích đến nay nhưng ngươi vẫn tìm được ta,ngươi có ý gì?",
		"Nâng cấp Huyền Kim hoặc Huyền Kim Chi Tinh/fantasygold_upgrade",
		"Ta tìm được Huyền Kim Chi Tinh rồi,xin chế tạo trang bị Huyền Kim cho ta/gen_fantasygoldequip",
		"Ta tìm được Huyền Kim rồi,xin nâng cấp trang bị Huyền Kim cho ta/upgrade_fantasygoldequip",
		"Xin tháo trang bị Huyền Kim cho ta/split_fantasygoldequip",
		"Nguồn gốc trang bị Huyền Kim/fantasygoldequip_history",
		"Ta chỉ đến chơi/calcel",
	};
	CreateTaskSay(tbOption);
end

function gen_fantasygoldequip()
	local tbOption = {
		"<dec><npc>Có thể tìm được Huyền Kim Chi Tinh,thật không dễ dàng.Lại tìm được ở chỗ ta vậy ta sẽ thử một lần",
		"Ta muốn biết thuộc tính của trang bị Huyền Kim sau khi chế tạo/newgold_to_fantasygold_preview",
		"Xin chế tạo trang bị Huyền Kim cho ta/newgold_to_fantasygold",
		"Ta chỉ đến chơi/cancel",
	};
	CreateTaskSay(tbOption);
end

function upgrade_fantasygoldequip()
	local tbOption = {
		"<dec><npc>Có thể tìm được số lượng lớn Huyền Kim,thật không dễ dàng.Lại tìm được ở chỗ ta vậy ta sẽ thử một lần",
		"Ta muốn biết thuộc tính của trang bị Huyền Kim sau khi nâng cấp/fantasygoldequip_upgrade_preview",
		"Xin nâng cấp trang bị Huyền Kim cho ta/fantasygoldequip_upgrade",
		"Ta chỉ đến chơi/cancel",
	};
	CreateTaskSay(tbOption);
end

function split_fantasygoldequip()
	local tbOption = {
		"<dec><npc>Sau khi tháo bỏ trang bị Huyền Kim thì sẽ căn cứ theo trạng thái khóa mà mở thời gian khóa tương đương.Trang bị Huyền Kim cũng sẽ về trạng thái +0 và sẽ trả một số nguyên liệu Huyền Kim.Có cần ta giúp không?",
		"Hãy giúp ta tháo bỏ trang bị Huyền Kim/split_fantasygoldequip_configm",
		"Ta không tháo bỏ nữa/cancel",
	};
	CreateTaskSay(tbOption);
end

function fantasygoldequip_history()
	local tbOption = {
		"<dec><npc>Cha ta là thợ rèn binh nhất trên đảo Nguyệt Ca,không muốn đời đời kiếp kiếp phải làm nô trên đảo nên đã nghĩ trăm cách cho ta rời khỏi đảo và truyền bí kíp rèn lại cho ta.Ta mai danh ẩn tính đến nay chỉ muốn làm một người bình thường nhưng ngươi vẫn tìm đến được nếu không giúp ngươi ta nghĩ ngươi sẽ không để yên như vậy",
		"Xin hãy giúp ta,ta sẽ không tiết lộ bí mật này/fantasygoldequip_entry",
		"Một đứa học trò nhỏ dám lừa dối ta/cancel",
	};
	CreateTaskSay(tbOption);
end

