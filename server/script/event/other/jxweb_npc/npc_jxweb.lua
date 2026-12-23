-- ====================== 文件信息 ======================

-- 剑侠情缘网络版越南收费版 - JxWeb沟通使者
-- 文件名　：npc_jxweb.lua
-- 创建者　：子非魚
-- 创建时间：2009-04-13 15:24:37

-- ======================================================
IncludeLib("ITEM");
Include("\\script\\event\\other\\jxweb_npc\\jxweb_head.lua");		-- 头文件

function main()
	local n_date = tonumber(GetLocalDate("%Y%m%d"));
	local tb_Msg = {};
	
	if (n_date >= JxWeb_Start_Date and n_date <= JxWeb_End_Date) then
		tb_Msg = {"<dec><npc>".."Hiện đang trong thời gian diễn ra hoạt động Open Beta của JX WebCác vị đại hiệp nhanh chân tham gia vào thế giới của JX Web để nhận lấy nhiều phần thưởng hấp dẫn."};
		tinsert(tb_Msg, "Hoạt động Hỗ trợ tân thủ/jxweb_take_bag_1");
		tinsert(tb_Msg, "Hoạt động Đua TOP phồn vinh/jxweb_other_dec");
	else
		jxweb_other_dec()
		return 0;
	end
	
	tinsert(tb_Msg, "Kết thúc đối thoại/OnCancel");
	
	CreateTaskSay(tb_Msg);
end

function OnCancel()
end


function jxweb_take_bag_1()
	CreateTaskSay({"<dec><npc>".."Hoạt động {{Hỗ trợ tân thủ}}:diễn ra từ ngày 01-05-2009 đến 24:00 22-05-2009. Trong thời gian hoạt động, ngày hôm trước hoàn thành 1 nhiệm vụ thu thập thì bắt đầu 10h-24h ngày hôm sau đại hiệp sẽ có thể nhận được {{Liên Tâm Đan}}.", 
					format("Nhận %s/jxweb_take_bag_2", "Liên Tâm Đơn"), 
					"Kết thúc đối thoại/OnCancel"});
end

function jxweb_take_bag_2()
	local ext_pointid = 5;
	local ext_value = GetExtPoint(ext_pointid);
	
	if (ext_value ~= 1) then
		CreateTaskSay({"<dec><npc>Các hạ chưa thể nhận thưởng lần này.", "Kết thúc đối thoại/OnCancel"});
		return 0;
	end
	
	if (CalcFreeItemCellCount() < 2) then
		Talk(1, "", "Hành trang phải có hai ô trống.");
		return
	end
	
	PayExtPoint(ext_pointid, 1);
	
	local nIdx = AddItem(6,1,2023,1,1,0);
	ITEM_SetExpiredTime(nIdx, JxWeb_Item_Expire_Date);
	SyncItem(nIdx);
	SetItemBindState(nIdx, -2);
	
	local szMsg = format("Thu được 1 %s",GetItemName(nIdx))
	
	Msg2Player(szMsg);
	CreateTaskSay({"<dec><npc>"..szMsg, "Đa tạ huynh ".."/OnCancel"});
	
	WriteLog(format("%s\tName:%s\tAccount:%s\t%s",
			GetLocalDate("%Y-%m-%d_%X"),
			GetName(),
			GetAccount(),
			szMsg	));
end


function jxweb_other_dec()
	CreateTaskSay({"<dec><npc>".."Hoạt động {{Đua Top điểm phồn vinh}}:diễn ra từ ngày 01-05-2009 đến 24:00 22-05-2009. 10 người có điểm phồn vinh cao nhất sẽ có thể nhận được phần thưởng hấp dẫn.", 
					"Kết thúc đối thoại/OnCancel"});
end
