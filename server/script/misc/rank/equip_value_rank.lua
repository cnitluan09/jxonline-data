function SendRankData(handle)
	-- local nResultHandle = OB_Create()
	-- OB_PushInt(nResultHandle, 10268) 
	-- OB_PushInt(nResultHandle, 0)
	-- OB_PushString(nResultHandle, "Điểm binh giáp hiện tại")
	-- OB_PushInt(nResultHandle, GetAllEquipValue())
	-- SendScriptData(2, nResultHandle)
	-- OB_Release(nResultHandle)
	local hang = GetTask(3001)
	local nResultHandle = OB_Create() 
	OB_PushInt(nResultHandle, 10268) 
	OB_PushInt(nResultHandle, 0) 
	OB_PushString(nResultHandle,"Hạng :") --lay ten nhan vat
	OB_PushInt(nResultHandle, hang)    -- chuyen hang vao
	SendScriptData(2, nResultHandle) 
	OB_Release(nResultHandle) 
end
