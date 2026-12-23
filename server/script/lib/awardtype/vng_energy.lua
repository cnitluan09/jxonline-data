Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\awardtype\\simple.lua")
VngEnergyType = SimpleType:new("nVngEnergy")
VngEnergyType.pFun = AddEnergy
VngEnergyType.szMsgFormat = "Nhận được %d điểm tinh lực"
VngEnergyType:Reg()