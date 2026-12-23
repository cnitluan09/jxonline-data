--包袱内的信件（新任务系统龙五的包袱）正派
--by xiaoyang(2004\12\25)

Include("\\script\\task\\newtask\\newtask_head.lua")

function main(sel)
local curCamp = nt_getCamp()
	Uworld1001 = nt_getTask(1001)  --正派
	Uworld1002 = nt_getTask(1002)
	Uworld1003 = nt_getTask(1003)
	Uworld183 = nt_getTask(183)
	Uworld186 = nt_getTask(186)
	Uworld189 = nt_getTask(189)
	local name = GetName()
	if ( Uworld183 == 20 )  then
		Describe("<link=image:\\spr\\item\\questkey\\taskobj075.spr>Thơ Long Ngũ<link><enter>Long Ngũ: "..name..", hiện có một tổ chức tên là Tầm Long hội thực lực to lớn đang tụ họp trong các thành thị. Ngươi hãy tìm cách gia nhập tổ chức này, rất tốt cho tương lai của ngươi! Hãy đi Đại Lý tìm Mạc Sầu, cô ta sẽ giao cụ thể cho ngươi. Nhưng không được nhắc tới ta! Nguyên nhân sau này ngươi sẽ biết! Long Ngũ.",1,"Nhận hàm thư /no")
		nt_setTask(183,30)
		if ( Uworld1001 < 10 ) then
	  		nt_setTask(1001,10) --正派任务开始
	  	end
	end
	return 0
end
	
