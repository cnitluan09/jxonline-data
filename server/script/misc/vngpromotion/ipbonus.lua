Include("\\script\\lib\\basic.lua")

IP_EXTPOINT = 4 								-- Ext used for IP Bonus
IP_BIT = 1 											-- Bit check
IP_Name = "Nhân đôi kinh nghiệm"		-- Event Name
IP_SWITCH = 0 									-- Open or close event


function IpBonus()
do return end
	local nPromotionSay =
	{		
		"Tại hạ muốn biết mình đủ điều kiện nhận thưởng không?/getInfo",
	}	
	
	local nDay = tonumber(date("%w"))
	
	if nDay == 6 or nDay == 0 then
		tinsert(nPromotionSay,"Nhận phần thưởng/getBonus")
	end	
	
	tinsert(nPromotionSay,"Tại hạ chỉ ghé qua thôi!/OnCancel")
	
	Say("Nhà điều hành sẽ gửi tặng nhiều phần quà cho những người chơi ở những phòng máy hoặc cá nhân có nhiều đóng góp. Nội dung của hoạt động trong giai đoạn này là <color=red>"..IP_Name.."<color>.",getn(nPromotionSay),nPromotionSay)
end;

function IsIPBonus()
	return IP_SWITCH
end

function CheckIPBonus()
	local nExtValue = GetExtPoint(IP_EXTPOINT)	
	if (GetBit(nExtValue,IP_BIT) == 1) then
		return 1
	else
		return 0
	end
end

function getBonus()
	if  (IsIPBonus() == 1) then		
		if (CheckIPBonus() == 1) then			
			AddIPAward();
		else
			Say("Thật tiếc, IP của ngươi không thuộc trong danh sách nhận thưởng. Hãy quay lại sau nhé!",1,"Thật ngại quá!/OnCancel")
			return
		end;	
	end;
end;

function getInfo()
	if (CheckIPBonus() == 1) then
		Say("Cung hỷ! IP của ngươi đang có trong danh sách nhận thưởng. Hãy cố gắng hơn!",1,"Xin đa tạ/OnCancel")
		return
	else
		Say("Thật tiếc, IP của ngươi không thuộc trong danh sách nhận thưởng. Hãy quay lại sau nhé!",1,"Thật ngại quá!/OnCancel")
		return
	end;
end;

function AddIPAward()
	if GetSkillState(451) > 0 then
		Say("Chẳng phải ngươi đã nhận thưởng rồi sao?" ,1,"Thật ngại quá!/OnCancel")
		return
	end	
	
	Say("Tặng ngươi 1 món quà nhỏ thay cho lời tri ân! Món quà lần này là <color=red>"..IP_Name.."<color>.",1,"Xin đa tạ/OnCancel")
	AddSkillState(451, 20, 1, 18*60*60*24);
	Msg2Player("Chúc mừng bạn nhận được phần thưởng "..IP_Name);	
	WriteLog(format("[IPBonus]\t%s\t%s\t%s\t%s",GetLocalDate("%y-%m-%d %H:%M:%S"),GetAccount(),GetName(),IP_Name))
end;

function OnCancel()
end;
