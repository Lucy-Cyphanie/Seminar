codeunit 50105 "Default Dimensions events"
{
    [EventSubscriber(ObjectType::Table, Database::"Default Dimension", 'OnAfterUpdateGlobalDimCode', '', false, false)]
    procedure OnAfterUpdateGlobalDimCode(GlobalDimCodeNo: Integer; TableID: Integer; AccNo: Code[20]; NewDimValue: Code[20])
    var
        DefaultDim: Record "Default Dimension";
    begin
        case TableID of
            Database::Seminar:
                DefaultDim.UpdateSeminarGlobalDimCode(GlobalDimCodeNo, AccNo, NewDimValue);
        end;
    end;
}
