Include("\\script\\task\\task_addplayerexp.lua");
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\awardtype\\simple.lua")
ExpType = SimpleType:new("nExp")
ExpType.pFun = AddOwnExp
--Fix lỗi hiển thị sai nếu số quá lớn - Modified By DinhHQ - 20110926
ExpType.szMsgFormat = "Đạt được kinh nghiệm không thể cộng dồn %s"
ExpType:Reg()

Exp_tlType = SimpleType:new("nExp_tl")
Exp_tlType.pFun = tl_addPlayerExp
--Fix lỗi hiển thị sai nếu số quá lớn - Modified By DinhHQ - 20110926
Exp_tlType.szMsgFormat = "Nhận được điểm kinh nghiệm cộng dồn %s."
Exp_tlType:Reg()