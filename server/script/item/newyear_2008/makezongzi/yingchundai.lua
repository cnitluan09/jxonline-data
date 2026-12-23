tbclass_newyear2008_yingchundai = {}
tbclassname = tbclass_newyear2008_yingchundai
tbclassname.TITLE = "Mở túi mừng xuân."
tbclassname.tbdate = {}
tbclassname.tbdate.nstart = 1802020000
tbclassname.tbdate.nend 	= 1803102400
tbclassname.mareial =
{
	ntotalprob = 100,
	tbitem = {
			{G=6,D=1,P=1653,szname="Lá bánh",prob=25},
			{G=6,D=1,P=1654,szname="Gạo nếp",prob=25},
			{G=6,D=1,P=1655,szname="Đậu xanh",prob=25},
			{G=6,D=1,P=1656,szname="Dây Cói ",prob=25},
--			{G=6,D=1,P=1657,szname="Phúc"	 ,prob=1.00	},
--			{G=6,D=1,P=1658,szname="Lộc"	 ,prob=1.00	},
--			{G=6,D=1,P=1659,szname="Thọ"	 ,prob=1.00	},
		},
}
function main(sel)
	if tbclassname:checkdate() == 0 then
		Say("Túi mừng xuân đã hết hạn, không thể mở.",0)
		return 0
	end
	if CalcFreeItemCellCount() < 1 then
		Say("Không đủ chỗ trống, hãy sắp xếp lại hành trang.",0)
		return 1
	end
	tbclassname:getitem()
end

function tbclassname:getitem()
	local tbclass = self.mareial
	local p = random(1,(tbclass.ntotalprob*100))
	local nsum = 0
	for ni,nitem in tbclass.tbitem do
				nsum = nsum + (nitem.prob*tbclass.ntotalprob)
				if nsum >= p then
					AddItem(nitem.G,nitem.D,nitem.P,1,0,0)
					local szstr = format("Chúc mừng bạn nhận được 1 <color=yellow>%s<color>",nitem.szname)
					Msg2Player(szstr)
					self:sdl_writelog(self.TITLE,szstr)
					return
				end
	end
end
function tbclassname:checkdate()
	local ndate = tonumber(GetLocalDate("%y%m%d%H%M"))
	if ndate >= self.tbdate.nstart and ndate <= self.tbdate.nend then
		return 1
	end
	return 0
end
function tbclassname:sdl_writelog(sztitle,szevent)	--记录,sztitle=事件名,szevent=事件内容
	WriteLog(format("[%s]\t Date:%s\t Account:%s\t Name:%s\t %s",sztitle,GetLocalDate("%y-%m-%d %H:%M:%S"),GetAccount(),GetName(),szevent));
end