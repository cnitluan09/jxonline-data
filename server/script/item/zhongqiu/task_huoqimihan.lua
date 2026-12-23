-------------------------------------------------------------------------
-- FileName		:	task_huoqimihan.lua
-- Author		:	zifeiyu
-- CreateTime	:	2005-09-10 
-- Desc			:	<#>火漆密函
-------------------------------------------------------------------------
DescLink_huoqimihan ="<#><link=image:\\spr\\item\\questkey\\taskobj075.spr>Hỏa Tất Mật Hàm<link>"
function main()
	Describe(DescLink_huoqimihan.."<#> <enter>Cứ đến mùa trung thu là Độc Cô minh chủ tập họp các cao thủ về Minh Nguyệt trấn, vừa thông báo tin tức võ lâm, vừa tổ chức hội thi làm bánh."
	.."<enter>  Độc dược của Đường Môn vô sắc vô vị, trúng phải chết ngay lậo tức. Ngươi phải hết sức cẩn thận không được để lộ thân phận của mình. Nếu bị chúng phát giác, hãy uống ngay viên độc dược này, sẽ lâm vào tình trạng chết tạm thời. Tức khắc sẽ có người đến cứu ngươi", 1, "Kết thúc đối thoại/no")
	return 1
end

function no()
end