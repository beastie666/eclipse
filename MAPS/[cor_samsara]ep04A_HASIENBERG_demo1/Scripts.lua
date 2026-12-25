-- _ALERT("有效")
-- 
function LuaNugget_AlliedSupportAircraftBEAM_FDJ(data)
    --exMessageAppendToMessageArea("执行")
    local targetId = data.TargetId
    if targetId ~= nil then
    --exMessageAppendToMessageArea("targetId:"..targetId)
    end
    local target = GetObjectById(targetId)
    local ammoCount = ObjectGetWeaponSetUpdateWeaponCurrentAmmoCount(target, 4, 3, 1)
    if ammoCount ~= nil then
    --exMessageAppendToMessageArea("ammoCount:"..ammoCount)
    else
    --exMessageAppendToMessageArea("nil") 
    end
    if ammoCount == nil then
        ammoCount = 0
    end
    ObjectLoadAttributeModifier(target, "AttributeMod_Submarine_Float5s", 30)
    ObjectSetWeaponSetUpdateWeaponCurrentAmmoCount(target, 4, 3, 1, ammoCount+30)
end