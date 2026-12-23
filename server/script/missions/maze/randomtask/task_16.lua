-- 16.	钰龙医仙柳药师：每个人对话后获得一张字条，根据字条的谜面采集地上的药材（20个箱子，每个箱子代表一种药材），
-- 然后把字条和药材交还，要求所有人都回答正确1题才能过关，如有错误则继续回答，如果答对就不能再继续对话了。
Include("\\script\\missions\\maze\\task.lua")
Include("\\script\\global\\dlgnpc_list.lua")
Include("\\script\\missions\\maze\\progressbar.lua")
Include("\\script\\lib\\player.lua")
Include("\\script\\global\\playerlist.lua")

tbTASK16_RIDDLE = {
	{"Cố Hương", 		"Thục Địa"},
	{"Dị Quốc", 		"Sinh Địa"},
	{"Lão Thực Trung Hậu", 	"Hau Phác"},
	{"bệnh nhập cao hoang ",	"Môi Dược"},
	{"Võ Tòng Sát Tẩu",	"Xuyên Tâm Liên"},
	{"Hài nhi tham kiến phụ vương","Thái Tử Tham"},
	{"Đắng cay chua ngọt nhạt",	"Ngũ Vị Tử"},
	{"Lão Bạng Sinh Châu",	"Bối Mộu"},
	{"Lục Lâm Hảo Hán", 	"Thảo Khấu "},
	{"Tam Tỉnh Ngô Thân", 	"Phòng Dĩ"},
	{"Cửu Quy Nhất", 	"Bách Hợp"},
	{"Khổ Ngạo Tam Cửu", 	"nhẫn đông "},
	{"Cốt Khoa Y Sanh",	"tục đoạn "},
	{"Mưu Sỹ Nan Đương", 	"Khổ Tham"},
	{"Hồng Sắc Cố Vấn", 	"Đơn Tham"},
	{"Thiên Phủ Chi Bảo",	"Xuyên Bối"},
	{"Giả Kỳ Chi Hoàn",	"Đương Quy "},
	{"Lãng Phí Tiền Tài",	"Kim Ngân Hoa"},
	{"Hắc Sắc Hoàn Tử",	"Ô Dược"},
	{"Hồng Trần", 		"Chu Sa "},
}

pTask = Task:New(16)

function pTask:OnStart()
	local mapid = self:GetMapId()
	local pos_npc = self:GetPosition().t16_npc
	local pos_box = self:GetPosition().t16_box
	self.m_NpcIndex = DlgNpcManager:AddNpc("Liễu Dược Sư", 1718, mapid, pos_npc.x, pos_npc.y, self, 0)
	self.m_Box = {}
	for i = 1, 20 do
		local nNpcIndex = DlgNpcManager:AddNpc(tbTASK16_RIDDLE[i][2], 1698, mapid, pos_box[i].x, pos_box[i].y, self, i)
		tinsert(self.m_Box, nNpcIndex)
	end
end

function pTask:OnDestroy()
	if (self.m_NpcIndex > 0) then
		DlgNpcManager:DelNpc(self.m_NpcIndex)
		self.m_NpcIndex = 0
	end
	if (self.m_Box) then
		for i = 1, getn(self.m_Box) do
			DlgNpcManager:DelNpc(self.m_Box[i])
		end
		self.m_Box = nil
	end
end

function pTask:Say(player, index)
	if (index == 0) then
		local caption = "Xin các chư vị hãy đến chỗ của lão phu nhận một Đơn Dược, căn cứ theo lời bí ẩn trên Đơn Dược lấy một loại Dược Liệu, sau đó các chư vị hãy hãy lấy Đơn Dược và Dược Liệu thích hợp giao cho ta, nếu như mỗi người đều tìm đúng Dược Liệu thì có thể qua ải, tìm sai thì hãy đoán lại"
		-- TODO: local options = {""}
	end
end
