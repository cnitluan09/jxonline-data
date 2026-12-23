Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\awardtype\\simple.lua")
ReputeType = SimpleType:new("nRepute")
ReputeType.pFun = AddRepute
ReputeType.szMsgFormat = "Điểm Danh Vọng tăng cao %d"
ReputeType:Reg()