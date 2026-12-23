Include("\\script\\event\\jiefang_jieri\\200904\\taskctrl.lua");
Include("\\script\\event\\jiefang_jieri\\200904\\denggao\\denggao.lua");


function main()
	jf0904_InitTaskctrl();
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	if (nDate < jf0904_act_dateS or nDate >= jf0904_act_dateE) then
		Say("Không thuộc trong thời gian hoạt động.", 0);
		return
	end
	Say("Hoàng Liên Lão Lão: Từ 28-04-2009 đến 31-05-2009 các vị đại hiệp có thể tham gia cuộc thi “Chinh phục đỉnh Fanxipan”. Đỉnh Fanxipan còn được gọi là “Nóc nhà Đông Dương”,là đỉnh núi cao nhất Đông Dương,con đường chinh phục đỉnh Fanxipan rất khó khăn gian khổ,bằng cả sức mạnh và ý chí mới có thể thành công.Người chiến thắng sẽ được phần thưởng hấp dẫn.Đại hiệp có muốn tham dự cuộc chinh phục này không?", 5,
		"Nộp các item để nhận điểm tích lũy./item_exchange_score",
		"Xem số điểm đã tích lũy./view_score",
		"Xem danh sách TOP 10 người điểm cao nhất./view_top10_player",
		"Nhận thưởng top 10 chinh phục đỉnh FanXiPan/get_award",
		"Ta chỉ đến xem!/");
end