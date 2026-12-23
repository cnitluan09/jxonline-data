Include("\\script\\event\\teacher_day_200711\\head.lua");
Include("\\script\\lib\\compose.lua");
function composeCard_TeacherDay200711 ()
	--{Material, Award, Result_su, Result_er, Result_fa}
	--Material = {nAmount, tbProp, [strName]}
	--Award = {type, detail, amount}
	if ( GetLevel() < 50 ) then
		Say("Xin lỗi!  Phải <color=yellow>trên cấp 50<color> mới có thể hợp thành Sách gia truyền!",0)
		return 0;
	end
	local tbMaterial = 
	{
		{1, {6,1,1599,nil,nil,nil}, "Tôn"},
		{1, {6,1,1600,nil,nil,nil}, "“Sư”"},
		{1, {6,1,1601,nil,nil,nil}, "Trọng"},
		{1, {6,1,1602,nil,nil,nil}, "Đạo"},
		{15, {6,0,20,nil,nil,nil}, "Mai Khôi Hoa Vũ "},
	}
	local tbAward = {1,{6,1,1603,1,0,0},1}
	local tb_compose ={tbMaterial, tbAward, "Ghép chữ thành công","Nguyên liệu không đúng","Ghép chữ thất bại"}
	material_compose(tb_compose, "Hoạt động ghép chữ")
end