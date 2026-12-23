Include("\\script\\task\\system\\task_string.lua")




YDBZ_item_suipian_ID = {6,1,1606}		--碎片ID
YDBZ_tbgolditem = {
	[1]={--名称，需要碎片，物品ID（g,d,p）
			"Bộ trang bị Toại Nhân [Kim]",	
			{"Toại Nhân Xích Huyết Nguyên Vũ Giáp",50,6,1,1536,"{{Sinh lực lớn nhất}}180-240<enter>{{Giảm bớt thời gian động tác sát thương}}45-55<enter>{{Giảm thời gian choáng}}30-50<enter>{{Trị phòng hỏa lớn nhất}}25-30<enter>{{Phần trăm sát thương vật lý hệ ngoại công}}30-50"},
			{"Toại Nhân Bách Luyện Khôi",45,6,1,1537,"<enter>{{Sinh lực lớn nhất}}180-240<enter>{{Hỏa phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian đóng băng}}30-50<enter>{{Phần trăm sát thương vật lý hệ ngoại công}}30-50"},
			{"Toại Nhân Trục Thiên Ngoa",38,6,1,1539,"{{Sinh lực lớn nhất}}180-240<enter>{{Tăng tốc độ di chuyển}}40-50<enter>{{Nội lực lớn nhất}}180-240<enter>{{Phổ phòng lớn nhất}}25-30<enter>{{Tăng lôi sát hệ nội công}}80-120"},	
			{"Toái Nhân Kim Lũ Nhuyễn Vi Hộ Uyển",38,6,1,1540,"{{Sinh lực lớn nhất}}180-240<enter>{{Băng phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian choáng}}30-50<enter>{{Tăng hỏa sát hệ nội công}}80-120"},	
	},
	[2]={
			"Bộ trang bị Phục Hy [Mộc]",	
			{"Phục Hi Hoan ảnh Kịch",38,6,1,1549,"{{Sinh lực lớn nhất}}180-240<enter>{{Tăng tốc độ di chuyển}}40-50<enter>{{Nội lực lớn nhất}}180-240<enter>{{Băng phòng lớn nhất}}25-30<enter>{{Phần trăm sát thương vật lý hệ ngoại công}}30-50"},	
			{"Phục Hi Vô Lượng Tịch Tà Thủ",38,6,1,1550,"{{Sinh lực lớn nhất}}180-240<enter>{{Băng phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian choáng}}30-50<enter>{{Tăng sát thương chí mạng}}3-5"},	
			{"Phục Hi Toái Tâm",30,6,1,1551,"{{Sinh lực lớn nhất}}180-240<enter>{{Độc phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian trúng độc}}30-50<enter>{{Tăng độc sát hệ nội công}}50-60"},	
	},
	[3]={
			"Bộ trang bị Nữ Oa [Thủy]",	
			{"Nữ Oa Hồng Nhan Phát Đái",38,6,1,1557,"{{Sinh lực lớn nhất}}180-240<enter>{{Phổ phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian choáng}}30-50<enter>{{Phần trăm sát thương vật lý hệ ngoại công}}30-50"},	
			{"Nữ Oa Lục Nghệ Nghê Thường Thúc Đái",38,6,1,1558,"{{Sinh lực lớn nhất}}180-240<enter>{{Lôi phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian trúng độc}}30-50<enter>{{Sát thương chuyển thành nội công}}6-10"},	
			{"Nữ Oa Hàn Tương",50,6,1,1561,"{{Sinh lực lớn nhất}}180-240<enter>{{Băng phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian trúng độc}}30-50<enter>{{Tăng băng sát hệ nội công}}200-300"},	
	},
	[4]={
			"Bộ trang bị Chúc Dung [Hỏa]",
			{"Chúc Dung Liệt Diệm Nộ Phong Trang",45,6,1,1566,"{{Sinh lực lớn nhất}}180-240<enter>{{Giảm thời gian động tác bị thương}}45-55<enter>{{Giảm thời gian trúng độc}}30-50<enter>{{Phổ phòng lớn nhất}}25-30<enter>{{Sát thương chuyển thành nội công}}6-10"},	
			{"Chúc Dung Kinh Chích Bất Diệt Trảo",38,6,1,1570,"{{Sinh lực lớn nhất}}180-240<enter>{{Phổ phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian đóng băng}}30-50<enter>{{Tăng băng sát hệ nội công}}80-120"},	
			{"Chúc Dung Phá Nhật",38,6,1,1571,"{{Sinh lực lớn nhất}}180-240<enter>{{Hỏa phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian đóng băng}}30-50<enter>{{Tăng hỏa sát hệ nội công}}200-300"},	
	},
	[5]={
			"Bộ trang bị Thần Nông [Thổ]",	
			{"Thần Nông Tiêu Dương Địa Hoàng Y",50,6,1,1576,"{{Sinh lực lớn nhất}}180-240<enter>{{Giảm thời gian động tác bị thương}}45-55<enter>{{Giảm thời gian choáng}}30-50<enter>{{Phổ phòng lớn nhất}}25-30<enter>{{Phần trăm sát thương vật lý hệ ngoại công}}30-50"},	
			{"Thần Nông Nộ Lôi Đầu Hoàn",38,6,1,1577,"{{Sinh lực lớn nhất}}180-240<enter>{{Lôi phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian đóng băng}}30-50<enter>{{Sát thương chuyển thành nội công}}6-10"},	
			{"Thần Nông Ngự Phong Lữ",40,6,1,1579,"{{Sinh lực lớn nhất}}180-240<enter>{{Tăng tốc độ di chuyển}}40-50<enter>{{Nội lực lớn nhất}}180-240<enter>{{Băng phòng lớn nhất}}25-30<enter>{{Tăng hỏa sát hệ nội công}}80-120"},	
			{"Thần Nông Trảm Nhạc",30,6,1,1581,"{{Sinh lực lớn nhất}}180-240<enter>{{Độc phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian choáng}}30-50<enter>{{Tăng lôi sát hệ nội công}}200-300"},	
	},
}
function YDBZ_golditem()
	local nlen = getn(YDBZ_tbgolditem)
	local tbfun =  {}
	tbfun[1] = "<dec><npc>Xin mời chọn đồ phổ hoàng kim viêm đế!!"
	tbfun[2] = "Ta chỉ ghé ngang thôi./NoChoice"
	for i = nlen,1,-1 do 
		tinsert(tbfun,2,YDBZ_tbgolditem[i][1] .. format("/#YDBZ_golditem_chose(%s)",i) )
	end
	CreateTaskSay(tbfun)
end

function YDBZ_golditem_chose(nchose)
	local nlen = getn(YDBZ_tbgolditem[nchose])
	local tbfun =  {}
	tbfun[1] = format("<dec><npc>Xin các hạ hãy chọn đồ phổ của <color=yellow>%s<color>.",YDBZ_tbgolditem[nchose][1])
	tbfun[2] = "Ta chỉ ghé ngang thôi./NoChoice"
	for i = nlen-1,1,-1 do 
		tinsert(tbfun,2,YDBZ_tbgolditem[nchose][i+1][1] .. format("/#YDBZ_golditem_get(%s,%s)",nchose,i+1) )
	end
	CreateTaskSay(tbfun)	
end

function YDBZ_golditem_get(nchose,ni)
	local nlen = getn(YDBZ_tbgolditem[nchose])
	local tbfun =  {}
	tbfun[1] = format("<dec><npc>Các hạ muốn <color=yellow>đồ phổ %s<color> của <color=yellow>%s<color> cần phải có <color=yellow>%s<color> viêm đế đồ đằng mới có thể đổi được. Các hạ muốn đổi không?<enter>Sau khi ghép đồ phổ xong thì thuộc tính trang bị như bên dưới: <enter>%s",YDBZ_tbgolditem[nchose][1],YDBZ_tbgolditem[nchose][ni][1],YDBZ_tbgolditem[nchose][ni][2],YDBZ_tbgolditem[nchose][ni][6])
	tbfun[2] = format("Đúng, ta cần đổi/#YDBZ_golditem_getyes(%s,%s)",nchose,ni)
	tbfun[3] = "Ta chỉ ghé ngang thôi./NoChoice"
	CreateTaskSay(tbfun)		
end

function YDBZ_golditem_getyes(nchose,ni)
	local nitemc = YDBZ_tbgolditem[nchose][ni][2]
	local g = YDBZ_item_suipian_ID[1]
	local d = YDBZ_item_suipian_ID[2]
	local p = YDBZ_item_suipian_ID[3]
	local ncount = CalcEquiproomItemCount(g,d,p,-1)
	if ncount < nitemc then
		Say("Các hạ không đủ viêm đế đồ đằng để đổi đồ phổ hoàng kim viêm đế này.",0)
		return
	end
	ConsumeEquiproomItem(nitemc, g, d, p, -1)
	local ng = YDBZ_tbgolditem[nchose][ni][3]
	local nd = YDBZ_tbgolditem[nchose][ni][4]
	local np = YDBZ_tbgolditem[nchose][ni][5]
	AddItem(ng,nd,np,1,0,0)
	Msg2Player(format("Các hạ thu được 1 hoàng kim đồ phổ - <color=yellow>%s<color>",YDBZ_tbgolditem[nchose][ni][1]))
	YDBZ_sdl_writeLog("Đổi hoàng kim đồ phổ",format("Dùng %s viêm đế đồ đăng đổi thành công %s",nitemc,YDBZ_tbgolditem[nchose][ni][1]))
end

function YDBZ_sdl_writeLog(sztitle,szevent)	--记录,sztitle=事件名,szevent=事件内容
	WriteLog(format("[%s]\t Date:%s\t Account:%s\t Name:%s\t %s",sztitle,GetLocalDate("%y-%m-%d %H:%M:%S"),GetAccount(),GetName(),szevent));
end