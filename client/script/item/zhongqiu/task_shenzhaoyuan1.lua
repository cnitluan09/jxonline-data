-------------------------------------------------------------------------
-- FileName		:	task_shenzhaoyuan1.lua
-- Author		:	xiaoyang
-- CreateTime	:	2005-08-31 18:02:14
-- Desc			:	沈昭远的手稿一乱起西方
-------------------------------------------------------------------------

DescLink_ShenZhaoYuan ="<#><link=image:\\spr\\item\\questkey\\taskobj075.spr>Bí quyết làm bánh của Thẩm Thiệu Viễn<link>"

function main()
	Describe(DescLink_ShenZhaoYuan.."<#>: Tháng 5 năm Thiệu Hưng thứ 30, Tống Kim tạm nghị hòa, 2 bên đều lui binh để nghỉ ngơi. Dân chúng năm ấy được mùa, gia đình đoàn tụ. thôn thôn trấn trấn đều làm lễ tạ ơn trời đất. Tục thi làm bánh cũng từ đó mà có.<enter>"
	.."Ngươi có nghe nói vê Thiết Mộc Chân chưa? Đó là 1 đại anh hùng của Mông Cổ, đã từng thống lĩnh binh Mông Cổ làm chấn động châu Âu và thông tính gần hết Trung Nguyên <enter>"
	.."Trung Nguuyên là một vùng đất màu mỡ vì vậy luôn phải đối đầu với bao cuộc xâm lược.<enter>"
	.."  Thẩm Thiệu Viễn",1,"Kết thúc đối thoại/no")
	return 1
end

function no()
end