-------------------------------------------------------------------------
-- FileName		:	enemy_turegirl.lua
-- Author		:	xiaoyang
-- CreateTime	:	2005-04-20 10:16:14
-- Desc			:   ầĐ±Ư¿õạỉ¿ăàÄ±ằÂ°ẫÙÅđẵÅ±ắ
-------------------------------------------------------------------------
Include("\\script\\task\\newtask\\newtask_head.lua") --调用 nt_getTask 同步变量到客户端的赖
Include("\\script\\task\\tollgate\\messenger\\lib_messenger.lua") --调用组队判断
Include("\\script\\task\\tollgate\\killbosshead.lua") --调用定义头像的头文件
Include("\\script\\event\\birthday_jieri\\200905\\class.lua");

function main()
	if ( GetSex() == 0 ) then 
                 Describe(DescLink_BeiKunShaoNv..": Anh hùng rốt cục xuất hiện, ta bị người bảo vệ bắt cóc, xin cứu ta !",2,"Dĩ nhiên có thể, đi theo ta !/offcouseido","Ta còn có những chuyện khác phải làm !/no") 
        else 
                 Describe(DescLink_BeiKunShaoNv..": Anh hùng rốt cục xuất hiện, ta bị người bảo vệ bắt cóc, xin cứu ta !",2,"Dĩ nhiên có thể, đi theo ta !/offcouseido","Ta còn có những chuyện khác phải làm !/no") 
        end
end

function offcouseido()
	local Uworld1214 = nt_getTask(1214)
	local Npcindex = GetLastDiagNpc()
	nt_setTask(1214,Uworld1214+1)   --设置被救少女数量
	Msg2Player("Ngươi đã cứu ra bị người bảo vệ bắt cóc đích thiếu nữ, nếu như an toàn hộ tống nàng rời đi quan tạp, ngươi đem đạt được tương ứng phần thưởng.")
	SetTask2Team(tbBirthday0905.tbTask.tsk_msg_curtsk,tbBirthday0905.tbTask.tsk_msg_needcount, 6);
	tongaward_message(30);	--by 小山（帮会周目标贡献度，每个少女3000点）
	DelNpc(Npcindex)
end

function no()
end
