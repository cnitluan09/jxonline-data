if(not MEM_HEAD) then
	Include ("\\script\\lib\\mem.lua")
end

if(not KBONUS_HEAD) then
	Include ("\\script\\class\\kbonus.lua")
end

Include ("\\script\\shitu\\shitu_head.lua")

LilianMasterExpBonus = inherit(KBonus,{
	[CONST_LLITEM_JOINPARTY] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={10000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"°íẩởềằáửÃÅÅẫ",
	[CONST_LLITEM_SKILL10UP5] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={10000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"±ắÃÅ10ẳảẻọạƯèỏẫýàẵ5ẳảềễẫẽ",
	[CONST_LLITEM_ZHENGPAI20] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={20000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"Íờ³ẫếýÅẫ20ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_ZHONGLI20] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={20000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"Íờ³ẫệéÁÂ20ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_XIEPAI20] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={20000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"Íờ³ẫé°Åẫ20ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_SKILL10UP15] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={20000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"±ắÃÅ10ẳảẻọạƯèỏẫýàẵ15ẳảềễẫẽ",
	[CONST_LLITEM_GETSKILL30] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={30000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"ẽ°àÃ±ắÃÅ30ẳảẻọạƯ",
	[CONST_LLITEM_YESOUTASK] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={50000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"Áơéứ³ẫạƯÍờ³ẫ10´ẻềễẫẽề°ÛÅẩẻẻủ",
	[CONST_LLITEM_ZHENGPAI30] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={30000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"Íờ³ẫếýÅẫ30ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_ZHONGLI30] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={30000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"Íờ³ẫệéÁÂ30ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_XIEPAI30] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={30000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"Íờ³ẫé°Åẫ30ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_GETSKILL40] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={50000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"ẽ°àÃ±ắÃÅ40ẳảẻọạƯ",
	[CONST_LLITEM_ZHENGPAI40] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={50000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"Íờ³ẫếýÅẫ40ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_ZHONGLI40] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={50000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"Íờ³ẫệéÁÂ40ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_XIEPAI40] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={50000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"Íờ³ẫé°Åẫ40ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_GETSKILL50] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={80000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"ẽ°àÃ±ắÃÅ50ẳảẻọạƯ",
	[CONST_LLITEM_ZHENGPAI50] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={80000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"Íờ³ẫếýÅẫ50ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_ZHONGLI50] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={80000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"Íờ³ẫệéÁÂ50ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_XIEPAI50] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={80000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"Íờ³ẫé°Åẫ50ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_GETSKILL60] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={120000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"ẽ°àÃ±ắÃÅ60ẳảẻọạƯ",
	[CONST_LLITEM_ZHENGPAI60] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={120000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"Íờ³ẫếýÅẫ60ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_ZHONGLI60] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={120000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"Íờ³ẫệéÁÂ60ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_XIEPAI60] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={120000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"Íờ³ẫé°Åẫ60ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_SONGJIN] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={150000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"ằủàÃ1000ãệềễẫẽậẻẵðằýãệ",
	[CONST_LLITEM_SHENGWANG] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={150000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"ằủàÃ200àóềễẫẽàÄẫựÍỷ",
	[CONST_LLITEM_SHANHESHEJI] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={150000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"ằủàÃ500áửềễẫẽàÄẫẵºểẫỗðÂÍẳ²éặơ",
	[CONST_LLITEM_JOINTONG] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={100000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"ẳểẩởàẵềằáử°ùÅẫ",
	[CONST_LLITEM_SKILL60UP3] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={150000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"60ẳảẻọạƯ3ẳảềễẫẽ"
	[CONST_LLITEM_LEVEL65] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={150000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"àẩẳảèỏẫýệÁ65ẳảềễẫẽ",
	[CONST_LLITEM_LEVEL70] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={100000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"àẩẳảèỏẫýệÁ70ẳảềễẫẽ",
	[CONST_LLITEM_LEVEL75] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={100000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"àẩẳảèỏẫýệÁ75ẳảềễẫẽ",
	[CONST_LLITEM_LEVEL76] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={100000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"àẩẳảèỏẫýệÁ76ẳảềễẫẽ",
	[CONST_LLITEM_LEVEL77] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={100000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"àẩẳảèỏẫýệÁ77ẳảềễẫẽ",
	[CONST_LLITEM_LEVEL78] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={100000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"àẩẳảèỏẫýệÁ78ẳảềễẫẽ",
	[CONST_LLITEM_LEVEL79] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={100000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"àẩẳảèỏẫýệÁ79ẳảềễẫẽ",
	[CONST_LLITEM_LEVEL80] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.EXP,[CONST_ITEM_PARAMS]={100000},[CONST_ITEM_NAME]="kinh nghiệm <name> điểm"},--"àẩẳảèỏẫýệÁ80ẳảềễẫẽ",
})

LilianMasterItemBonus = inherit(KBonus,{
	[CONST_LLITEM_JOINPARTY] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,2},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 2"},--"°íẩởềằáửÃÅÅẫ",
	[CONST_LLITEM_SKILL10UP5] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,2},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 2"},--"±ắÃÅ10ẳảẻọạƯèỏẫýàẵ5ẳảềễẫẽ",
	[CONST_LLITEM_ZHENGPAI20] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,2},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 2"},--"Íờ³ẫếýÅẫ20ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_ZHONGLI20] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,2},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 2"},--"Íờ³ẫệéÁÂ20ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_XIEPAI20] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,2},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 2"},--"Íờ³ẫé°Åẫ20ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_SKILL10UP15] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,2},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 2"},--"±ắÃÅ10ẳảẻọạƯèỏẫýàẵ15ẳảềễẫẽ",
	[CONST_LLITEM_GETSKILL30] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,3},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 3"},--"ẽ°àÃ±ắÃÅ30ẳảẻọạƯ",
	[CONST_LLITEM_YESOUTASK] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,3},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 3"},--"Áơéứ³ẫạƯÍờ³ẫ10´ẻềễẫẽề°ÛÅẩẻẻủ",
	[CONST_LLITEM_ZHENGPAI30] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,3},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 3"},--"Íờ³ẫếýÅẫ30ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_ZHONGLI30] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,3},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 3"},--"Íờ³ẫệéÁÂ30ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_XIEPAI30] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,3},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 3"},--"Íờ³ẫé°Åẫ30ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_GETSKILL40] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,3},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 3"},--"ẽ°àÃ±ắÃÅ40ẳảẻọạƯ",
	[CONST_LLITEM_ZHENGPAI40] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,3},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 3"},--"Íờ³ẫếýÅẫ40ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_ZHONGLI40] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,3},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 3"},--"Íờ³ẫệéÁÂ40ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_XIEPAI40] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,3},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 3"},--"Íờ³ẫé°Åẫ40ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_GETSKILL50] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,3},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 3"},--"ẽ°àÃ±ắÃÅ50ẳảẻọạƯ",
	[CONST_LLITEM_ZHENGPAI50] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,3},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 3"},--"Íờ³ẫếýÅẫ50ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_ZHONGLI50] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,3},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 3"},--"Íờ³ẫệéÁÂ50ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_XIEPAI50] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,3},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 3"},--"Íờ³ẫé°Åẫ50ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_GETSKILL60] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,4},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 4"},--"ẽ°àÃ±ắÃÅ60ẳảẻọạƯ",
	[CONST_LLITEM_ZHENGPAI60] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,4},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 4"},--"Íờ³ẫếýÅẫ60ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_ZHONGLI60] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,4},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 4"},--"Íờ³ẫệéÁÂ60ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_XIEPAI60] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,4},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 4"},--"Íờ³ẫé°Åẫ60ẳảệữẽòẩẻẻủ",
	[CONST_LLITEM_SONGJIN] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,4},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 4"},--"ằủàÃ1000ãệềễẫẽậẻẵðằýãệ",
	[CONST_LLITEM_SHENGWANG] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,4},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 4"},--"ằủàÃ200àóềễẫẽàÄẫựÍỷ",
	[CONST_LLITEM_SHANHESHEJI] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,4},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 4"},--"ằủàÃ500áửềễẫẽàÄẫẵºểẫỗðÂÍẳ²éặơ",
	[CONST_LLITEM_JOINTONG] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,5},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 5"},--"ẳểẩởàẵềằáử°ùÅẫ",
	[CONST_LLITEM_SKILL60UP3] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,4},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 4"},--"60ẳảẻọạƯ3ẳảềễẫẽ"
	[CONST_LLITEM_LEVEL65] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,5},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 5"},--"àẩẳảèỏẫýệÁ65ẳảềễẫẽ",
	[CONST_LLITEM_LEVEL70] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,5},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 5"},--"àẩẳảèỏẫýệÁ70ẳảềễẫẽ",
	[CONST_LLITEM_LEVEL75] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,5},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 5"},--"àẩẳảèỏẫýệÁ75ẳảềễẫẽ",
	[CONST_LLITEM_LEVEL76] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,5},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 5"},--"àẩẳảèỏẫýệÁ76ẳảềễẫẽ",
	[CONST_LLITEM_LEVEL77] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,5},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 5"},--"àẩẳảèỏẫýệÁ77ẳảềễẫẽ",
	[CONST_LLITEM_LEVEL78] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,5},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 5"},--"àẩẳảèỏẫýệÁ78ẳảềễẫẽ",
	[CONST_LLITEM_LEVEL79] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,5},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 5"},--"àẩẳảèỏẫýệÁ79ẳảềễẫẽ",
	[CONST_LLITEM_LEVEL80] = {[CONST_ITEM_PROBAB]=0,[CONST_ITEM_TYPE]=KBonus.ITEM,[CONST_ITEM_PARAMS]={6,1,147,6},[CONST_ITEM_NAME]="1 Huyền Tinh Khoáng Thạch cấp 6"},--"àẩẳảèỏẫýệÁ80ẳảềễẫẽ",
})

function PayMasterBonus(appIdx, masterIdx,bonusIdx)
	LilianMasterExpBonus:payBonus(masterIdx,bonusIdx)
	
	-- 越南版修改去掉物品奖励 by Peres 2006/04/25
	-- LilianMasterItemBonus:payBonus(masterIdx,bonusIdx)
	
	-- 黄金徒弟的师父，再获得额外的奖励(20%)
	if (callPlayerFunction(appIdx, GetTask, TKID_GOLD_APPRENTICE) > 0) then
		callPlayerFunction(masterIdx, Msg2Player, "Bạn đã sử dụng Hoàng Kim Sư đồ thiếp, nhận được 20% phần thưởng kinh nghiệm")
		LilianMasterExpBonus:payBonusEx(masterIdx,bonusIdx, 0.2)
	end	
end
