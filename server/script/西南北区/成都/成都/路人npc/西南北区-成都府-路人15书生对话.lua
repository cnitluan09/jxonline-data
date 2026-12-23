--西南北区 成都府 路人15书生对话
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main(sel)
if allbrother_0801_CheckIsDialog(186) == 1 then
		allbrother_0801_FindNpcTaskDialog(186)
		return 0;
	end
i = random(0,1)

if (i == 0) then
Talk(2, "", "Ngươi không biết hả? Đây chính là Vọng Giang lầu để kỷ niệm một đời tài nữ Huyết Đào mà xây nên, truyền thuyết kể rằng đã cô từng lấy nước giếng ở đây, tự tay đề thơ, đã lưu lại những câu thơ buồn làm động lòng người.", "Huyết Đào lúc sống rất yêu thích trúc, nên quanh đây mọi người trông rất nhiều trúc, phượng vĩ thâm thâm, long ngâm tế tế, tứ quý thương thúy,t ình hứng vô cùng, thường dương kỳ gián, khiến nhiều người truyền tụng.")
return
end;

if (i == 1) then
Say("Lên Vọng Giang Lầu mà nhìn ra xa, dung thành tú mạo, cẩm giang xuân sắc, thu vào tầm mắt, khiến cho lòng người thoả thích.",0)
end;

end;
