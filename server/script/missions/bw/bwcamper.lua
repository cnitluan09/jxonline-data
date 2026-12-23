Include("\\script\\missions\\bw\\bwhead.lua");

function main()
	Say("Các hạ muốn rời lôi đài phải không",3,"Đúng vậy, ta muốn rời khỏi đây!/yes","Ta là đội trưởng, ta muốn biết thứ tự thi đấu./OnShowKey","Không cần/no")
end;

function yes()
	LeaveGame();
	NewWorld(GetTask(BW_SIGNPOSWORLD), GetTask(BW_SIGNPOSX), GetTask(BW_SIGNPOSY));
end

function no()
end
