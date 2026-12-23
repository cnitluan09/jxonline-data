--zero 20070712 令牌制造

Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\lib\\pay.lua");

function main()
	if(tonumber(GetLocalDate("%Y%m%d"))>=20070728 and tonumber(GetLocalDate("%Y%m%d"))<=20070813) then
		CreateTaskSay({"<dec><npc>Hoan nghênh đến với hoạt động 'Triệu Hồi Mãnh Tướng' diễn ra từ 28-07-2007 đến 24:00 13-08-2007. Trong thời gian hoạt động, người chơi cấp 90 trở lên (bao gồm cấp 90) đã nạp thẻ có thể tham gia chế tạo lệnh bài. Xem nội dung chi tiết trên trang chủ.",
			"Ta muốn chế tạo Mộc Bài/#lingpaizhizao_do(1)",
			"Ta muốn chế tạo Đồng Bài/#lingpaizhizao_do(2)",
			"Ta muốn chế tạo Ngân Bài/#lingpaizhizao_do(3)",
			"Ta muốn chế tạo Kim Bài/#lingpaizhizao_do(4)",
			"Ta muốn chế tạo Ngọc Bài/#lingpaizhizao_do(5)",
			"Cách chế tạo lệnh bài/lingbaizhizao_content",
			"Hủy bỏ /OnCancel"});	
	else
		Say("Hoạt động 'Triệu Hồi Mãnh Tướng' diễn ra từ 28-07-2007 đến 24:00 13-08-2007. Trong thời gian hoạt động, người chơi cấp 90 trở lên (bao gồm cấp 90) đã nạp thẻ có thể tham gia chế tạo lệnh bài.",0)
	end
	
end


lingpai_id={1477,1478,1479,1480,1481}
lingpai_success_rate={30,25,50,90,100};
lingpai_pay={5000,10000,20000,30000,1000000};
lingpai_name={"Mộc Bài","Đồng Bài","Ngân Bài","Kim Bài","Ngọc Bài"};
function lingpaizhizao_do(lingpai_level)
	if( IsCharged() == 0) then --充值
		Say("Chỉ có người chơi cấp 90 trở lên (bao gồm cấp 90) đã nạp thẻ mới có thể tham gia chế tạo lệnh bài.",0);
		return 
	end
	if( GetLevel() <90) then --等级
		Say("Ngươi hãy còn nhỏ lắm, chưa đủ sức để tham gia nhiệm vụ nguy hiểm này. Đạt đến cấp 90 rồi hãy đến tìm ta!",0);
		return 
	end
	
	if( CalcFreeItemCellCount() < 1) then -- 空间
		Say("Hành trang đã đầy, hãy sắp xếp lại cho ngăn nắp.",0);
		return 
	end
	
	if( CalcEquiproomItemCount(6,1,lingpai_id[lingpai_level],-1) < 5) then --材料
		Say("Nguyên liệu mang theo không đủ!",0);
		return 
	end
		
	if( Pay(lingpai_pay[lingpai_level]) == 0) then  -- 去掉钱
			Say("Thật đáng tiếc, ngân lượng mang theo không đủ!",0);
		return 
	end
	
	for i=1,4 do ConsumeEquiproomItem(1,6,1,lingpai_id[lingpai_level],-1);	end --去掉4个材料
	if(random(1,100)<=lingpai_success_rate[lingpai_level]) then --成功的话
		ConsumeEquiproomItem(1,6,1,lingpai_id[lingpai_level],-1); --去掉一个材料
		AddItem(6,1,lingpai_id[lingpai_level]+1,1,0,0);
		Say(format("Chúc mừng bạn đã nhận được 1 %s.",lingpai_name[lingpai_level]),0);
		WriteLog(format("[Triệu hồi mãnh tướng]\t%s\tAccount:%s\tName:%s\t Chế tạo %s thành công",
			GetLocalDate("%Y-%m-%d %H:%M:%S"),
			GetAccount(),
			GetName(),
			lingpai_name[lingpai_level]));
	else
		Say("Thật đáng tiếc, chế tạo thất bại, hao tổn nguyên liệu và ngân lượng!",0);
	end
end

function lingbaizhizao_content()
	CreateTaskSay({"<dec><npc><enter>Để chế tạo Mộc Bài cần có 5 Võ Lâm Mật Thư và 5000 lượng, nếu chế tạo thất bại sẽ tổn thất 4 Võ Lâm Mật Thư và 5000 lượng.<enter><enter>Để chế tạo Đồng Bài cần có 5 Mộc Bài và 1 vạn lượng, nếu chế tạo thất bại sẽ mất 4 Mộc Bài và 1 vạn lượng.<enter><enter>Để chế tạo Ngân Bài cần có 5 Đồng Bài và 2 vạn lượng, nếu chế tạo thất bại sẽ mất 4 Đồng Bài và 2 vạn lượng.<enter><enter>Để chế tạo Kim Bài cần có 5 Ngân Bài và 3 vạn lượng, nếu chế tạo thất bại sẽ mất 4 Ngân Bài và 3 vạn lượng.<enter><enter>Để chế tạo Ngọc Bài cần có 5 Kim Bài và 100 vạn lượng. Chế tạo Ngọc Bài có xác suất thành công là 100%.",
		"Trở lại/main",
		"Biết rồi/OnCancel"
		});
end
function OnCancel()
end