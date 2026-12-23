Include("\\script\\lib\\string.lua")

function GetDesc(nItem)
	local _, _, _, _, series = GetItemProp(nItem)
	return "<color=blue>Phối hợp Huyền Tinh Khoáng Thạch có thể kích hoạt"..toSeries(series).."<color=blue> <color=dblue> thuộc tính ẩn<color> 2 trên trang bị màu xanh"
end

function main(nItem)
	return 1
end
