Include("\\script\\global\\systemconfig.lua") -- 系统配置
IncludeForRegionVer("\\script\\global\\", "extpointfunc_proc.lua")

function OnExtPointChange(nExtPointIndex, nChangeValue)
	return OnExtPointChange_Proc(nExtPointIndex, nChangeValue);
end
