Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\GM_Tool\\dispose_item.lua");
Include("\\script\\GM_Tool\\exp_recall.lua");
function main()
	local tbOpp = {}
	local str = "<#> Mùa đông lạnh giá, Ta một mình thật cô đơn !";
	tinsert(tbOpp,"Ta đang cần 1 con số may mắn, đại hiệp có thể cho ta không?/DisposeItem_main");
	tinsert(tbOpp, "<#>Thoát/OnCancel")
	if ( getn( tbOpp ) == 0 ) then
		Say(str, 0);
		return
	end;
	Say( str, getn( tbOpp ), tbOpp )
end

function OnCancel()
end