-- Tính năng đổi tên - by AloneScript

Include("\\script\\lib\\itemblue.lua")
Include("\\script\\misc\\eventsys\\type\\npc.lua");

function TrangBiXanh()
	GetItemBlue()
end

pEventType:Reg("Tính năng thử nghiệm", "Trang bị xanh", TrangBiXanh);
pEventType:Reg("Lệnh bài Tân Thủ", "Trang bị xanh", TrangBiXanh);