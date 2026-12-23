--2007越南国庆活动
--2007-08-08
--by 小浪多多
--获取百宝箱

TB_Material = {
 --1.物品名	2.数量
	["0,10,5"] = "Ngựa cấp 80",
	["4,490,1"] =	"Mảnh Tàng Bảo Đồ 1",
	["4,491,1"] =	"Mảnh Tàng Bảo Đồ 2",
	["4,492,1"] =	"Mảnh Tàng Bảo Đồ 3",
	["4,493,1"] =	"Mảnh Tàng Bảo Đồ 4",
	["4,494,1"] =	"Mảnh Tàng Bảo Đồ 5",
	["4,495,1"] =	"Mảnh Tàng Bảo Đồ 6",
	["4,496,1"] =	"Mảnh Tàng Bảo Đồ 7",
	["4,497,1"] =	"Mảnh Tàng Bảo Đồ 8",
	["4,498,1"] =	"Mảnh Tàng Bảo Đồ 9",
	["4,499,1"] =	"Mảnh Tàng Bảo Đồ 10",
	["4,500,1"] =	"Mảnh Tàng Bảo Đồ 11",
	["4,501,1"] =	"Mảnh Tàng Bảo Đồ 12",
}
function BaiBaoXiang_Give_UI()
	GiveItemUI("Bách bảo rương","Điều kiện để đổi Bách bảo rương là phải mở rộng rương thứ hai, cùng với một con ngựa cấp 80 bất kỳ và một bộ mảnh Tàng bảo đồ từ 1 đến 12.","BaiBaoXiang_Get","no",1)
end			

function BaiBaoXiang_Get(nItemCount)
	if CheckStoreBoxState(2) > 0 then
		Say("Thần bí thương nhân: Đại hiệp đã có Bách bảo rương rồi, cần gì đến ta nữa.",1,"Đồng ý!/no");
		return 1;
	end
	if	CheckStoreBoxState(1) == 0 then
		Say("Thần bí thương nhân: Đại hiệp vẫn chưa mở rương thứ hai, ta không thể trao đổi Bách bảo rương được. Hãy đến Ba Lăng Huyện mở rương thứ hai trước rồi hãy tìm ta.",1,"Đồng ý!/no");
		return 1;	
	end
	local tb_enhanceitem_count = {};
	for szkey, tb_item in TB_Material do
		tb_enhanceitem_count[szkey] = {};
		tb_enhanceitem_count[szkey][1] = 0;
	end
	--检测物品匹配
	for i = 1, nItemCount do
		local nCurItemIdx = GetGiveItemUnit(i);
		local nCurItemName = GetItemName(nCurItemIdx);
		local nCurItemQuality = GetItemQuality(nCurItemIdx);
		local tbCurItemProp = pack(GetItemProp(nCurItemIdx));
		
		local szItemKey = tbCurItemProp[1]..","..tbCurItemProp[2]..","..tbCurItemProp[3];
		
		
		if (TB_Material[szItemKey] == nil) then
				Say("Thần bí thương nhân: Không được rồi, ta chỉ cần 1 bộ tàng bảo đồ và 1 con ngựa cấp 80, không cần những thứ khác.",2,"Ha ha, để ta thử lại vậy./BaiBaoXiang_Give_UI","Thật ngại quá, ta sẽ quay lại sau./no");
				return
		end
		tb_enhanceitem_count[szItemKey][1] = tb_enhanceitem_count[szItemKey][1] + GetItemStackCount(nCurItemIdx);
	end
	
		for szkey, tb_item in TB_Material do
				if (tb_enhanceitem_count[szkey][1] ~= 1) then
					Say("Thần bí thương nhân: Không được rồi, vật phẩm ta yêu cầu không vẫn chưa đủ.",2,"Ha ha, để ta thử lại vậy./BaiBaoXiang_Give_UI","Thật ngại quá, ta sẽ quay lại sau./no");
				return
				end
		end
		
		--删材料
		for i=1, nItemCount do
			local nIdx = GetGiveItemUnit(i)
			if (RemoveItemByIndex(nIdx) ~= 1) then
				WriteLog(format("[GuoQing2007_BaiBaoXiang]Date:%s\t Account:%s\t Name:%s\t DelItemFail:%s",GetLocalDate("%Y-%m-%d %H:%M:%S"),GetAccount(),GetName(),GetItemName(GetGiveItemUnit(i)) ));
				return
			end
		end
		
		 --给物品
		Msg2Player("Bạn đã nhận được <color=yellow>Bách bảo rương<color>.");
		Say("Thần bí thương nhân: Xin chúc mừng, đại hiệp đã nhận được Bách bảo rương.",1,"Đồng ý!/no");
		OpenStoreBox(2);
		WriteLog(format("[GuoQing2007_BaiBaoXiang]\t Date:%s\t Account:%s\t Name:%s\t Effect:Get BaiBaoXiang",GetLocalDate("%y-%m-%d %H:%M:%S"),GetAccount(),GetName()));

end

function pack(...)
	return arg
end