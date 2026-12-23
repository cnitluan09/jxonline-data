Include("\\script\\lib\\basic.lua");

TSK_VALENTINE_ROSE_DATE = 1596
TSK_VALENTINE_ROSE_ADDEXP = 1597


PRM_ROSETREE_PLAYID = 1
PRM_ROSETREE_EVENT = 2	--byte: eventid=1; state=2; phase=3; task = 4;
PRM_ROSETREE_TIME = 3		
PRM_ROSETREE_POINT = 4;	--phase <= 3 then time; byte:pure=1;norm=2;bud =3;

TB_ROSETREE_TASK = {2,3,4}
TB_ROSETREE_NPCID = {1252, 1253, 1254, 1255};
TB_ROSETREE_ROSEPROP = {
	{6,1,1362,1,0,0},
	{6,1,1363,1,0,0},
	{6,1,1364,1,0,0},
}
TB_ROSETREE_TASKTIME = {20, 20, 15, 10};

DEC_ROSETREE_SZSEX = {[0]="Đại hiệp",[1]="Nữ hiệp"}
DEC_ROSETREE_STASK = {"Tưới nước","Bón phân","Cắt cỏ dại","Diệt côn trùng"};
DEC_ROSETREE_EVENT = {
"Cây hoa hồng: Tôi khát nước quá, vị <color=yellow>nữ hiệp<color> này, sau <color=yellow>20 giây<color> hãy tưới nước cho tôi. Nhất định phải đúng giờ, như vậy tôi mới có thể trổ những bông hoa xinh đẹp.",
"Cây hoa hồng: Khi tôi đang lớn, cần rất nhiều dinh dưỡng, vị <color=yellow>đại hiệp<color> này, sau <color=yellow>20 giây<color> hãy bón phân cho tôi. Nếu không tôi không thể lớn.",
"Cây hoa hồng: Xung quanh tôi có nhiều cỏ dại quá, <color=yellow>15 giây<color> sau hãy cắt bỏ giúp tôi. Chỉ có sự giúp sức của đôi bạn, tôi mới có thể trưởng thành.",
"Cây hoa hồng: Ôi, dường như có những con sâu bò lên người tôi, <color=yellow>10 giây<color> sau xin hãy giúp tôi tiêu diệt chúng.",
"Cây hoa hồng: Cám ơn đôi bạn đã chăm nom tôi. Hiện tại tôi đã trổ ra những hoa hồng rất đẹp, có %s xin đôi bạn hãy mau chóng hái lấy.",
};

DEC_ROSETREE_OTHER = {
"Cây hoa hồng: Mùa xuân đến rồi! Hãy cùng tôi vui xuân.",
"Cây hoa hồng: Gió xuân ấm áp, cho dù con đường phía trước có đi đến tận cùng hay không thì tôi vẫn thích bạn, cho đến khi tôi không còn trên cõi đời này nữa...",
"Cây hoa hồng: Tôi đã dùng lòng yêu thương để trổ ra những bông hoa tươi đẹp...",
"Cây hoa hồng: Tình yêu như nước cuốn đi, tháng ngày như giấc mộng vàng trôi qua. Tôi đứng đây dưới tia nắng ấm áp, tay đặt lên ngực, lòng nghĩ đến những hoa hồng trong tim. Xin chúc đôi bạn một Lễ Tình Nhân vui vẻ hạnh phúc!",
};

TB_XINNIANLIHUA_AREA = {174,121,153,101,99,100,20,53,1,11,37,78,80,162,176,2,21,167,193}

function checkValentine2007Date(nlimitdate)
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	if (nDate <= nlimitdate) then
		return 1;
	end;
	return 0;
end;

function checkValentine2007Limit()
	if (GetLevel() >= 80 and GetExtPoint(0) > 0) then
		return 1;
	else
		return 0;
	end;
end;