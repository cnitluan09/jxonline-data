Include("\\script\\dailogsys\\dailogsay.lua");
Include("\\script\\misc\\eventsys\\type\\npc.lua");

function main()
	local tbSay = {"Ngươi muốn đổi tên nhân vật đung chứ?"}
		tinsert(tbSay, "Bước 1: Kiểm tra tên nhân vật đã tồn tại không?/CheckPlayerName")
		tinsert(tbSay, "Bước 2: Tiến hành đổi tên nhân vật đã kiểm tra!/ChangePlayerName")
		tinsert(tbSay, "Kết thúc đối thoại./no")
	CreateTaskSay(tbSay)
end

function CheckPlayerName()
	AskClientForString("CheckPlayerName_Enter", "", 1, 20, "<#> Xin nhập tên nhân vật cần tìm hiểu");
end

function CheckPlayerName_Enter(szPlayerName)
	QueryRoleName(szPlayerName);
end

function ChangePlayerName()
	local tbSay = {"Các bước cụ thể: Rời Bang Hội nếu có, đối thoại với NPC, nhập tên nhân vật cần thay đổi vào, bạn sẽ tự động rời mạng. Sau 3 phút đăng nhập lại, nếu tên nhân vật đã thay đổi thì được xem đổi tên thành công; nếu chưa thay đổi, mời bạn thực hiện lại các bước trên. Nếu xuất hiện một số hiện tượng lạ xin liên hệ GM giải quyết."};
		tinsert(tbSay, "Bắt đầu thay đổi tên nhân vật/ChangePlayerNameEnter")
		tinsert(tbSay, "Thôi để khi khác đi, ta bận rồi./no")
	CreateTaskSay(tbSay)
end

function ChangePlayerNameEnter()
	local _, nTongId = GetTongName()
	if (nTongId ~= 0) then
		Msg2Player(" <color=green>Bạn đã có Bang Hội không thể tiến hành thao tác này!<color>")
		return
	end
	AskClientForString("OnChangePlayerName", "", 1, 20, "Tên nhân vật mới:");
end

function OnChangePlayerName(szPlayerName)
	local nMoney = CalcEquiproomItemCount(4,417,1,-1);
	if (nMoney < 50) then
		Talk(1, "", "Cần <color=red>50<color> tiền đổng mới có thể đổi tên.")
	return 1
	end
	if (GetName() == szPlayerName) then
		Talk(1, "", "Bạn muốn đổi tên gì?")
	else
		RenameRole(szPlayerName);
		ConsumeEquiproomItem(50, 4, 417, 1, 1)
	end
end

-- pEventType:Reg("Tính năng thử nghiệm", "Học kỹ năng môn phái", HocKyNangMonPhai);