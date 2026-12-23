Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\event\\zhongqiu_jieri\\200808\\sanyue\\hecheng.lua")
Include("\\script\\event\\zhongqiu_jieri\\200808\\longzhu\\hecheng.lua")
Include("\\script\\event\\zhongqiu_jieri\\200808\\taskctrl.lua")
function main()
	zhongqiu0808_npc_main()
end
function zhongqiu0808_npc_main()
	if zhongqiu0808_IsActDate() ~= 1 then
		return Say("Hoạt động đã kết thúc.", 0)
	end
	local tbSay = 
	{
		"<dec><npc>Hoạt động trung thu diễn ra từ 05-09-2008 đến 24:00 ngày 05-10-2008, bao gồm 6 hoạt động, muốn tìm hiểu hoạt động nào?",
		"Hoạt động bánh trung thu Thưởng Nguyệt/zhongqiu0808_hecheng_dialog",
		"Hoạt động Long châu - Phụng vũ/zhongqiu0808_longzhuhecheng_dialog",
		"Hoạt động đèn kéo quân/#zhongqiu0808_ActContent(1)",
		"Hoạt động Bắc đẩu lão nhân/#zhongqiu0808_ActContent(4)",
		"Hoạt động huy chương chiến công/#zhongqiu0808_ActContent(3)",
		"Hoạt động ủy thác thu thập/#zhongqiu0808_ActContent(2)",
		"Tại hạ chỉ tiện đường qua đây!/OnCancel",
	}
	CreateTaskSay(tbSay);
end



function zhongqiu0808_ActContent(nStep)
	local tbSay = nil
	if nStep == 1 then
		tbSay = 
		{
			"<dec><npc>Hoạt động đèn kéo quân diễn ra từ 05-09-2008 đến 24 giờ ngày 05-10-2008. Thời gian cụ thể: Từ thứ hai đến thứ năm mỗi tuần: 19:00 - 19:59, 21:30 - 22:29; Thứ sáu, thứ bảy và chủ nhật mỗi tuần: 11:00 - 11:59, 19:00 - 19:59, 21:30 - 22:29. Sau khi hoạt động được bắt đầu, đèn kéo quân sẽ xuất hiện trên tất cả bản đồ, người chơi có thể dùng nến đỏ (có thể mua tại NPC hàng rong) để thắp đèn (phải căn cứ theo tuần tự Đông Tây Nam Bắc để thắp đèn) thì mới có thể nhận được giải thưởng.",
			"Kết thúc đối thoại/OnCancel"
		}
		
	elseif nStep == 2 then
		tbSay = 
		{
			"<dec><npc>Từ 05-09-2008 đến 24:00 ngày 05-10-2008, người chơi ủy thác trên mạng bằng các loại Bạch Cầu Hoàn sẽ nhận được hộp Tiên Vũ.",
			"Kết thúc đối thoại/OnCancel"
		}
	elseif nStep == 3 then
		tbSay = 
		{
			"<dec><npc>Trong thời gian hoạt động từ 05-09-2008 đến 24:00 ngày 05-10-2008, 20 người đứng đầu chiến trường đoạt danh hiệu Đại tướng phe Kim hoặc Đại tướng phe Tống sẽ nhận được huy chương chiến công. Ngoài ra người chơi có thể đến NPC Quân Nhu Quan bên Tống hoặc bên Kim, sử dụng 2000 điểm tích lũy Tống Kim để đổi 1 Công trạng lệnh bài. Sử dụng Chiến công huy chương và Công trạng lệnh bài sẽ nhận được điểm kinh nghiệm và vật phẩm giá trị.",
			"Kết thúc đối thoại/OnCancel"
		}
		
	elseif nStep == 4 then
		tbSay = 
		{
			"<dec><npc>Trong thời gian hoạt động (05-09-2008 đến 24:00 ngày 05-10-2008), vào thứ sáu, thứ bảy, chủ nhật hàng tuần sẽ diễn ra hoạt động Bắc đẩu lão nhân.",
			"Kết thúc đối thoại/OnCancel"
		}
	end
	CreateTaskSay(tbSay);
end


function OnCancel()
	
end