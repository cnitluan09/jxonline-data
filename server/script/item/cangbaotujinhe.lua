-----------------------------------------------------
--文件名		Êº	cangbaotujinhe.lua
--创建者		Êº	子非魚
--创建时间		Êº	2008-01-17
--功能描述		Êº	右键点击使用后可获得12片藏宝图碎片
--物品编号		Êº	6,1,1651,1,0,0
------------------------------------------------------

function main()
	
	if (CalcFreeItemCellCount() < 12)  then		--背包空间判断，必须预留12格
		Say("Xin hãy sắp xếp lại hành trang trước đã!");
		return 1;
	end;
	
	for i = 490, 501 do							--藏宝图碎片 编号
		AddEventItem(i);
	end;
	
	Msg2Player("Nhận được 12 mảnh tàng bảo đồ.");
	
	WriteLog(format("%s\t%s\tName:%s\tAccount:%s\t",
				"Hộp gấm",
				GetLocalDate("%Y-%m-%d %X"),
				GetName(),
				GetAccount(),
				"Nhận được 12 mảnh tàng bảo đồ."));
end;