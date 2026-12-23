
Include("\\script\\event\\pingzi\\200805\\compose.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\event\\pingzi\\200805\\head.lua")
Include("\\script\\event\\pingzi\\200805\\recipe.lua")


function pingzi0805:main()
	self:ResetTask()
	
	if not self:IsActTime() then
		return 
	end
	
	
	if GetLevel() < 50 then
		return Say(format("Đẳng cấp không đủ %s, không thể tham gia hoạt động.",50), 0)
	end
	
	local tbSay = 
	{
		"<dec><npc>Đại hiệp muốn đổi phần thưởng nào?<enter>Phần thưởng 1: 'Phong' x 1 + 'Hỏa' x 1 + 'Liên' x 1 + 'Thành' x 1 + 3 vạn lượng<enter>Phần thưởng 2: 'Mừng' x 3 + 'VLTK' x 3 + '3' x 3 + 'Tuổi' x 3 + 10 vạn lượng<enter>Phần thưởng 3: 'Mừng' x 3 +'VLTK' x 3 + '3' x 3 + 'Tuổi' x 3 + Đại hỷ lễ bao x 1",
		format("Nhận phần thưởng 1/#%s:draw(1)", self.szClassName),
		format("Nhận phần thưởng 2/#%s:draw(2)", self.szClassName),
		format("Nhận phần thưởng 3/#%s:draw(3)", self.szClassName),
		"Ta sẽ ghé lại sau/OnCancel"
	}
	CreateTaskSay(tbSay)
end


function pingzi0805:draw(nRecipeId)
	self:ResetTask()
	if GetLevel() < 50 then
		return Say(format("Đẳng cấp không đủ %s, không thể tham gia hoạt động.",50), 0)
	end
	local nCount = GetTask(self.TSK_Recipe1Count)
	if nRecipeId == 1 and nCount >= self.nMaxRecipe1Count then
		return Say(format("Phần thưởng này chỉ có thể đổi <color=yellow>%d<color> lần.", nCount),0)
	end
	local tbRecipe = self.tbRecipe[nRecipeId]
	if nRecipeId == 1 then
		pingzi0805_ComposeClass:Compose("Nguyên liệu mang theo không đủ.", tbRecipe.tbItemList, tbRecipe.nMoney, tbAwardTemplet.GiveAwardByList, tbAwardTemplet, tbRecipe.tbAwardItem, self.szClassName, 1, SetTask, self.TSK_Recipe1Count, nCount + 1)
	else
		pingzi0805_ComposeClass:Compose("Nguyên liệu mang theo không đủ.", tbRecipe.tbItemList, tbRecipe.nMoney, tbAwardTemplet.GiveAwardByList, tbAwardTemplet, tbRecipe.tbAwardItem, self.szClassName)
	end
end

function pingzi0805:Detailed(nStep)
	local tbSay = nil
	if nStep == 1 then
		tbSay = 
		{
			"<dec><npc><enter>Phần thưởng 1: 'Phong' x 1 + 'Hỏa' x 1 + 'Liên' x 1 + 'Thành' x 1 + 3 vạn lượng = 2 triệu điểm kinh nghiệm.<enter>Phần thưởng 2: 'Mừng' x 3 + 'VLTK' x 3 + '3' x 3 + 'Tuổi' x 3 + 10 vạn lượng = Bánh kem như ý và Phần thưởng ngẫu nhiên.<enter>Phần thưởng 3: 'Mừng' x 3 + 'VLTK' x 3 + '3' x 3 + 'Tuổi' x 3 +  Đại hỷ lễ bao x 1 = Bánh kem như ý và phần thưởng ngẫu nhiên hoặc Bánh kem cát tường.",
			format("Nhận lãnh phần thưởng/#%s:main()", self.szClassName),
			"Ta sẽ ghé lại sau/OnCancel"
		}
	else
		tbSay = 
		{
			"<dec><npc>Vạn Niên Gia: Trong thời gian hoạt động, đại hiệp có cơ hội nhặt được các Lễ bao khi đánh quái, bên trong có chứa nguyên liệu mà ta cần.<enter>Thời gian hoạt động: từ 11-06-2008 đến 24:00 13-07-2008",
			format("Phần thưởng gồm những gì?/#%s:Detailed(1)", self.szClassName),
			"Ta sẽ ghé lại sau/OnCancel"
		}	
	end
	
	CreateTaskSay(tbSay)
end