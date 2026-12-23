Include("\\script\\dailogsys\\dailogsay.lua")

function main()
	local nMode = GetTripMode()
	if nMode ~= 2 then
		NewWorld(20,3546,6226)
		return
	end
	local szTitle = "<npc>".."Ngươi muốn trở về không?"
	local tbOpt = 
	{
		{"Muốn", TripS_Return, {}},
		{"Hủy bỏ "}
	}
	CreateNewSayEx(szTitle, tbOpt)
end