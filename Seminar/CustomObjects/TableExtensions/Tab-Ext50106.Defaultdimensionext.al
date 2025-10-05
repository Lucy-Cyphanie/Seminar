tableextension 50106 "Default dimension ext" extends "Default Dimension"
{
    procedure UpdateSeminarGlobalDimCode(GlobalDimCodeNo: Integer; SeminarNo: Code[20]; NewDimValue: Code[20])
    var
        Seminar: Record Seminar;
    begin
        //CSD1.00> 
        IF Seminar.GET(SeminarNo) THEN BEGIN
            CASE GlobalDimCodeNo OF
                1:
                    Seminar."Global Dimension 1 Code" := NewDimValue;
                2:
                    Seminar."Global Dimension 2 Code" := NewDimValue;
            END;
            Seminar.Modify(true);
        END;
        //CSD1.00<
    end;

}
