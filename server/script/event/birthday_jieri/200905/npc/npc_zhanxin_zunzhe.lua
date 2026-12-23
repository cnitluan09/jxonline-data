-- ====================== 文件信息 ======================

-- 剑侠情缘网络版越南收费版 - 战心尊者对话NPC
-- 文件名　：npc_zhanxin_zunzhe.lua
-- 创建者　：子非魚
-- 创建时间：2009-06-01 14:27:01

-- ======================================================

Include("\\script\\event\\birthday_jieri\\200905\\class.lua");
Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\tagnewplayer\\fucmain.lua");
Include("\\script\\tagnewplayer\\head.lua");
Include("\\script\\tagnewplayer\\dispose_item.lua");
Include("\\script\\thuhoiitem\\huyenvien\\funcmain_huyenvien.lua")
 -- Đền bù PQCH -Created By - AnhHH - 20110919
-- [stripped post-SHXT] Include("\\script\\vng_event\\den_bu_pqch\\den_bu_pqch.lua")
--Đền bù event trồng cây tháng 6 2011 - Modified by DinhHQ - 20110713
-- [stripped post-SHXT] Include("\\script\\vng_event\\den_bu_event_thang6\\main.lua")
-- [stripped post-SHXT] Include("\\script\\vng_event\\traogiai\\NPAH\\vng_ToolAward.lua")
--Phong vân lệnh bài - Modified by DinhHQ - 20110913
Include("\\script\\activitysys\\config\\1005\\activeingame.lua")
--Đền bù trống khải hoàn
-- [stripped post-SHXT] Include("\\script\\vng_event\\denbutrongkhaihoan\\main.lua")
-- [stripped post-SHXT] Include("\\script\\vng_event\\201203_huyenvulenh\\main.lua")
-- Vong Hao Quang Thien Ha De Nhat Bang - 201204190000 -> 202004212400
-- [stripped post-SHXT] Include("\\script\\vng_event\\2012_vlnb\\main.lua")

function main() 
	local nCurDate = tonumber(GetLocalDate("%Y%m%d"))          
	local nMonth =tonumber(GetLocalDate("%d"))
	local IsDailyTSK = GetTask(Task_Daily_Quest)
	if (IsDailyTSK ~= nCurDate) then
		SetTask(Task_Daily_Quest, nCurDate)
		SetTask(Task_IsQuest, 0)
		SetTask(Task_IsFinishQuest, 0)
		SetTask(Task_lag_TskID, 0)
	end                                                                                     
	local tbOpt = {};                                                                                              
	local szTitle = format("- Chào mừng bạn đến với <color=yellow>Võ Lâm Truyền Kỳ<color>");   
	tinsert(tbOpt, 1, szTitle)  
	tbVngToolAward:AddDialog(tbOpt, "Chiến Tâm Tôn Giả") 
	
	tbVnHuyenVu:AddDialog(tbOpt)
	--Phong vân lệnh bài - Modified by DinhHQ - 20110913
	tbPVLBActive:AddDialog(tbOpt)
	--Đền bù trống khải hoàn
	tbVngDenBuTKH:AddDialog(tbOpt)
	-- Vong Hao Quang Thien Ha De Nhat Bang - 201204190000 -> 202004212400
	tbVngVLNB2012:AddDialog(tbOpt)
	if (nMonth == 1) then
		tinsert(tbOpt,  "Ta muốn hủy vật phẩm/DisposeItem")  
--	                tbOpt =                                                                                                        
--	                {                                                                                        
----	                	 "Ta muốn tham gia/NWP_main",             
--	                	 "Ta muốn hủy vật phẩm/DisposeItem",
----	                	  "Ta trả lại trang bị Huyền Viên/ThuHoiHuyenVien_main",                        
--	                     	 "Kết thúc/OnCancel",                                                                                   
--	                }                
--                else
--	                tbOpt =                                                                                                        
--	                {                                                                                        
----	                	 "Ta muốn tham gia/NWP_main",    
----	                	 "Ta trả lại trang bị Huyền Viên/ThuHoiHuyenVien_main",                                            
--	                     	 "Kết thúc/OnCancel",                                                                                   
--	                }                        
	end                                                                                              
        -- Đền bù PQCH -Created By - AnhHH - 20110919
	--  if (DenBuPQCH2011:IsActive() == 1 and DenBuPQCH2011:CheckAccount() == 1) then
			tinsert(tbOpt, "Nhận phần thưởng Phú Quý Cẩm Hạp/#DenBuPQCH2011:GetAward()")
	--  end
        
--        if tbVngEventThang6Reward:isActive() == 1 then
--        	tinsert(tbOpt, "Nhận phần thưởng đền bù event trồng cây/#tbVngEventThang6Reward:main()")
--        end       
	tinsert(tbOpt,  "Kết thúc/OnCancel")
	CreateTaskSay(tbOpt);                                                                                                  
                                                                                                                               
        --if (tbBirthday0905:IsActDate() ~= 1) then                                                                            
                --Talk(1, "", "Hoạt động đã kết thúc.");                                                                       
                --return^                                                                                                       
        --end                                                                                                                  
                                                                                                                              
        --CreateTaskSay({"<dec><npc>".."Đây là loại tiềm năng trời ban nhưng rất ít người biết bộc phát loại tiềm lực này. Ta bi
                                        --"Ta muốn nhận Nhân giả vô địch quyết/tbBirthday0905_renzhewudi",                     
                                        --"Tự ta có thể khơi dậy sức mạnh tiềm tàng của bản thân./OnCancel"});                 
end    

function OnCancel()
end


function tbBirthday0905_renzhewudi()
	do return end
	if (GetLevel() <= 79 and tbBirthday0905:IsActDate() == 1) then
		AddSkillState(512,20,1,60*60*18)--40跑速
		AddSkillState(527,5,1,60*60*18)--500Ѫ
		AddSkillState(313,5,1,60*60*18)--20全抗
		AddSkillState(314,12,1,60*60*18)--7回复血，5回复内
		AddSkillState(546,1,1,60*60*18)--御赐光环
		CreateTaskSay({"<dec><npc>".."Ta đã khơi dậy một chút sức mạnh tiềm tàng trong bản thân ngươi rồi, giờ ngươi có thể đi hành hiệp. Khi nào cần ta giúp đỡ thì cứ đến gặp ta?", "Đa tạ /OnCancel"})
		Msg2Player("Nhận được trạng thái Nhân giả vô địch quyết");
	else
		CreateTaskSay({"<dec><npc>".."Tự ngươi đã trở nên mạnh mẽ rồi còn cần ta giúp sao?", "Thật ngại quá! Tại hạ đến nhầm chỗ rồi./OnCancel"});
	end
end
