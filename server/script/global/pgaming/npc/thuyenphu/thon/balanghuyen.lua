Include("\\script\\global\\pgaming\\configserver\\configall.lua")

function main(sel)
	Say("Cả đời ta đều sống với sông nước! Động Đình hồ không chỗ nào ta không biết! Khách quan muốn đi đâu?", 2,"Đi Thiên Vương đảo /yes", "Không ngồi/no")
end;

---------------------------------------------------------------
function dendiadiemcauca()
local nRanDom = random(1,2)
if nRanDom == 1 then
NewWorld(1009, 1241, 3081)
SetFightState(0)
else
NewWorld(1009, 1566, 2511)
SetFightState(0)
end
end
---------------------------------------------------------------
function yes()
	if (GetLevel() >= 5) then						
		if (GetFaction() == "tianwang") then				
			Say("Huynh đệ của Thiên Vương bang thì đi thuyền miễn phí!", 1, "Xin đa tạ /ok1")
		else	
			Say("Nơi đó hiểm nguy lắm! Nếu khách quan muốn đi xin cho thêm ít tiền!", 1, "Được. /ok2")
		end
	else		
		Talk(1,"","Xin lỗi! Ngươi chưa đến cấp 5, không đủ sức ngồi thuyền đâu!")
	end
end;

function no()
end;

function ok1()
NewWorld(59, 1425, 3472)
SetFightState(0)					
end;

function ok2()
if (GetCash() >= 100) then							
	Pay(100)
	NewWorld(59, 1425, 3472)
	SetFightState(0)							
else
	Say("Đưa ngươi đi công không vậy gia đình ta chết đói à?", 0)		
end
end;
