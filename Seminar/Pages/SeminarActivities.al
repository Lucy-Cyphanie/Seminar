page 50118 "Seminar Activities"
{
    Caption = 'Activities';
    PageType = CardPart;
    RefreshOnActivate = true;
    ShowFilter = false;
    SourceTable = "Seminar Cue";

    layout
    {
        area(Content)
        {
            cuegroup(SeminarRegistrations)
            {
                Caption = 'Seminar Registrations';

                field("Open Registrations"; Rec."Open Registrations")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Seminar Registration List";
                    ToolTip = 'Shows the number of open seminar registrations.';
                }

                field("Released Registrations"; Rec."Released Registrations")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Seminar Registration List";
                    ToolTip = 'Shows the number of released registrations.';
                }

                field("Posted Registrations Today"; Rec."Posted Registrations Today")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Posted Seminar Reg. List";
                    ToolTip = 'Shows registrations posted today.';
                    Caption = 'Closed Registrations';
                }
            }

            cuegroup(Seminars)
            {
                Caption = 'Seminars';

                field("Active Seminars"; Rec."Active Seminars")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Seminar List Page";
                    ToolTip = 'Shows the number of active seminars.';
                }

                field("Seminars This Month"; Rec."Seminars This Month")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Seminar List Page";
                    ToolTip = 'Shows seminars scheduled for this month.';
                }

                field("Available Capacity"; Rec."Available Capacity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Shows available seminar capacity.';
                }
            }

        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}