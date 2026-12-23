--CheckCondition() 需要该函数用于检查是否符合加入条件
Include("\\script\\missions\\csbattlelib\\csbattlehead.lua");

function main()

	if (GetMissionV(1) == 1) then 
			--未进入战场旁观
			if (GetTaskTemp(JOINSTATE) == 0) then
				Say("Bạn muốn tham gia phe Vàng hay phe Tím?", 4, "ta muốn gia nhập vào phe vàng /ChooseCamp", "ta muốn gia nhập vào phe tím /ChooseCamp", "Ta muốn quan sát trước đã, sẽ nói chuyện sau! /ChooseCamp", "Để ta nghĩ lại xem /OnCancel");
				return
			--正在旁观
			else
				if (GetCurCamp() == 0) then 
					Say("Bạn muốn tham gia phe Vàng hay phe Tím?", 4, "ta muốn gia nhập vào phe vàng /ChooseCamp", "ta muốn gia nhập vào phe tím /ChooseCamp", "Để ta nghĩ lại xem /OnCancel", "Ta muốn rời khỏi chiến trường. /ChooseLeave");
					return
				else
					Say("Ngươi muốn rời khỏi chiến trường ư?", 2, "Vâng, Ta muốn ra /ChooseLeave", "Ta vẫn chưa đánh xong, chưa muốn ra. /OnCancel");	
					return
				end
			end
	else
		Say("Hiện vẫn chưa đến thời gian chiến đấu!",0);
		return
	end;
end;

function ChooseCamp(nSel)
	
	if (CheckCondition() == 0) then
		return 
	end;
	
	if (nSel == 0) then
		JoinCamp(1)	
	elseif (nSel == 1) then
		JoinCamp(2)
	else 
		SetTaskTemp(JOINSTATE, 1);
		SetPos(CS_CampPos0[2], CS_CampPos0[3]);
	end;
end;

function OnCancel()

end;

function ChooseLeave()
	LeaveGame(0)	
end;

