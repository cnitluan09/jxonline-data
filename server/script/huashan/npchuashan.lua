IncludeLib("SETTING")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\global\\fuyuan.lua")
Include("\\script\\global\\repute_head.lua")
Include("\\script\\misc\\league_cityinfo.lua")
Include("\\script\\global\\skills_table.lua")
Include("\\script\\global\\map_helper.lua")
Include("\\script\\task\\newtask\\education\\knowmagic.lua")

function main() 
	-- dofile("script/huashan/npchuashan.lua");
	dialog_main()	
end


function dialog_main()
	local player_Faction = GetFaction()
	if (GetLastFactionNumber() == 5) then		-- 本门
		Talk(1,"","Từ lâu nghe tiếng các cô nương Thúy Yên đẹp như tiên nữ, vị cô nương này cho ăn mày ta ít tiền uống rượu được chăng?")
		return
	elseif (GetLastFactionNumber() == 4) then				
		Talk(1,"","Xinh đẹp như hoa tươi mà hằng ngày cứ đối diện với Thanh Đăng Cổ Phật!  Ta không thích các ngươi ở điểm này! ")
		return
	elseif (GetLastFactionNumber() == 2) then
		Talk(1,"","Hai phái chúng ta liên minh lại, không cần phải phân tranh nữa! Chẳng phải là hỷ sự ư?")
		return
	elseif (GetLastFactionNumber() == 3) then
		Talk(1,"","Ta ghét nhất là cái bọn len lén hạ độc hại người!  ấy!  Không phải ta nói ngươi! ")
		return
	elseif (GetLastFactionNumber() == 1) then
		Talk(1,"","Dương Hồ của Thiên Vương bang các ngươi còn kém xa bản môn của ta, Thiên Vương quả nhiên chẳng ra gì hết! ")
		return
	elseif (GetLastFactionNumber() == 0) then
		Talk(1,"","Hòa thượng đầu trọc sao lại đến nơi thâm sơn cùng cốc thế này?! ")
		return
	elseif (GetLastFactionNumber() == 8) then
		Talk(1,"","Quý môn lấy hiệp nghĩa làm trọng, nhưng không biết Đơn Tư Nam có biết hổ thẹn hay không mà cứ muốn so tài với võ công của chúng ta")
		return
	elseif (GetLastFactionNumber() == 9) then
		Talk(1,"","Côn Lôn phái phát triển thần tốc! Tại hạ rất ngưỡng mộ! ")
		return
	elseif (GetLastFactionNumber() == 7) then
		Talk(1,"","Ai làm hoàng đế thì cũng mặc!  Nhưng các ngươi tàn sát sinh linh thì bổn cô nương không bỏ qua! ")
		return
	elseif (GetLastFactionNumber() == 6) then
		Talk(2,"","Đại hiệp!  Đừng qua đây! ","á! Bọ chét!!! ")
		return
	elseif (GetLastFactionNumber() == 10) then 
		Say("Có lời gì muốn nói với bang chủ không? Hay muốn ta đưa về Hoa Sơn?",4,"Xin đưa tại hạ về Hoa Sơn!/return_yes","Tìm hiểu khu vực luyện công/map_help","Tìm hiểu võ nghệ bổn môn/skill_help","Xin chuyển dùm lời hỏi thăm sư phụ/no")
		return
	end


	if GetSex() == 1 then
		Talk(2,"","Bổn bang đã có danh xưng Thiên hạ đệ nhất bang, danh chấn giang hồ.Nhân tài ngọa Hổ tàng Long, thời nào cũng có", "Hoa Sơn phái toàn là nam không tiếp nhận đệ tử nữ")
	return end

	if GetCamp() == 0 then
		Say("Nếu muốn gia nhập bổn phái phải thay đổi tâm tính, chuyển tâm tu hành, tương lai có rất nhiều cơ hội chờ đón ngươi!", 3, "Gia nhập Hoa Sơn/go", "Tìm hiểu tinh hoa võ nghệ các môn phái/Uworld1000_knowmagic")
	end
end

function go()
	if GetLevel()<10 then
		Talk(2,"","Bổn bang đã có danh xưng Thiên hạ đệ nhất bang, danh chấn giang hồ.Nhân tài ngọa Hổ tàng Long, thời nào cũng có", "Trước tiên ngươi hãy luyện tập lại căn bản, đạt đến <color=Red>cấp 10<color> rồi hãy tìm ta!")
	return end
	SetFaction("huashan");
	SetCamp(3);
	SetCurCamp(3);
	SetRank(89);
	SetSeries(2);
	AddMagic(1347)
	AddMagic(1372)
	AddMagic(1349)
	AddMagic(1374)
	AddMagic(1350)
	AddMagic(1375)
	AddMagic(1351)
	AddMagic(1376)
	AddMagic(1354)
	AddMagic(1378)
	AddMagic(1355)
	AddMagic(1379)
	AddMagic(1358)
	AddMagic(1360)
	AddMagic(1380)
	AddMagic(1364,20)
	AddMagic(1382,20)
	--AddMagic(1363,20)
	AddMagic(1365,20)
	AddMagic(1370,20)
	AddMagic(1369,20)
	AddMagic(1384,20)
	--AddMagic(1368,20)
	SetLastFactionNumber(10);
	Msg2Player("Hoan nghênh bạn gia nhập Hoa Sơn phái!")
	Msg2Faction("cuiyan",GetName().." từ hôm nay gia nhập Hoa Sơn phái. Xin bái kiến các vị sư tỷ. Mong các vị quan tâm chỉ giáo!",GetName())
end

function return_yes()
	NewWorld(987, 1328, 3136)
end;

function no()
end;