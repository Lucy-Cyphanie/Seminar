codeunit 50104 "Seminar DimensionManagement"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::DimensionManagement, 'OnAfterSetupObjectNoList', '', false, false)]
    local procedure OnAfterSetupObjectNoList(var TempAllObjWithCaption: Record AllObjWithCaption temporary)
    var
        dimMgt: Codeunit DimensionManagement;
    begin
        dimMgt.InsertObject(TempAllObjWithCaption, Database::Seminar);
    end;
}
