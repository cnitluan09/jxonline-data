-- 凯旋鼓声 头文件
Include("\\script\\event\\jiefang_jieri\\201004\\triumph_drum\\head.lua")
Include("\\script\\task\\system\\task_string.lua");

-- Npc对话
function tbTriumphDrum:NpcTalk()
	
	if tbTriumphDrum:CheckCondition_BuyDrum() ~= 1 then
		CreateTaskSay({"Các hạ không có quyền hạn để mua trống khải hoàn!",  "Được rồi./Cancel",});
		return
	end
	
	if GetCash() < self.nLimit_Money then
		CreateTaskSay({"Mua Trống Khải Hoàn cần 304 vạn lượng",  "Được rồi./Cancel",});
		return		
	end
	
	if Pay(self.nLimit_Money) ~= 1 then
		Msg2Player("Trừ ngân lượng thất bại")
		return
	end
		
	local tbAwardItem = 
	{
		szName="Trống Khải Hoàn", 
		tbProp={6,1, 2309, 1,0,0},
		nCount = 1,
		nExpiredTime=60,
	};
	tbAwardTemplet:GiveAwardByList(tbAwardItem, "Mua Trống Khải Hoàn");
end
