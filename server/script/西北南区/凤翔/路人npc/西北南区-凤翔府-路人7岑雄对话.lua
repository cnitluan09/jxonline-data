--西北南区 凤翔府 路人7岑雄对话

Include("\\script\\task\\newtask\\branch\\zhengpai\\branch_zhengpaitasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")

function main(sel)
	Uworld1050 = nt_getTask(1050)
	if ( Uworld1050 ~= 0 ) then
		branch_cenxiong()
	else
		Say("Chúng ta sinh ở Phượng Tường, lớn lên cũng ở Phượng Tường, không biết đến thế giới bên ngoài ra sao, có dịp sẽ đi ra ngoài thử xem!",0)
	end
end;