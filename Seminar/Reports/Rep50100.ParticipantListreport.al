report 50100 "Seminar Participants"
{
    ApplicationArea = All;
    Caption = 'Seminar Participants';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './Reports/Seminar Participants.rdlc';
    dataset
    {
        dataitem(SeminarRegistrationHeader; "Seminar Registration Header")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.", "Seminar No.";
            PrintOnlyIfDetail = false;
            column(No; "No.")
            {
                IncludeCaption = true;
            }
            column(SeminarNo; "Seminar No.")
            {
                IncludeCaption = true;
            }
            column(SeminarName; "Seminar Name")
            {
                IncludeCaption = true;
            }
            column(StartingDate; "Starting Date")
            {
                IncludeCaption = true;
            }
            column(Duration; "Duration")
            {
                IncludeCaption = true;
            }
            column(InstructorName; "Instructor Name")
            {
                IncludeCaption = true;
            }
            column(SeminarRoomName; "Seminar Room Name")
            {
                IncludeCaption = true;
            }
            dataitem(SeminarRegistrationLine; "Seminar Registration Line")
            {
                DataItemTableView = sorting("Document No.", "Line No.");
                DataItemLinkReference = SeminarRegistrationHeader;
                DataItemLink = "Document No." = field("No.");
                PrintOnlyIfDetail = false;
                column(Bill_to_Customer_No_; "Bill-to Customer No.")
                {
                    IncludeCaption = true;
                }
                column(Participant_Contact_No_; "Participant Contact No.")
                {
                    IncludeCaption = true;
                }
                column(Participant_Name; "Participant Name")
                {
                    IncludeCaption = true;
                }
            }
            dataitem(Integer; Integer)
            {
                DataItemTableView = where(Number = const(1));
                column(CompanyInformation_Name; CompanyInfo.Name)
                {
                    IncludeCaption = true;
                }
                column(Logo; CompanyInfo.Picture)
                {
                    //IncludeCaption = true;
                }
                trigger OnPreDataItem()
                begin
                    CompanyInfo.Get();
                    CompanyInfo.CalcFields(Picture);
                end;

                trigger OnPostDataItem();
                begin
                    if not CurrReport.Preview() then
                        Codeunit.Run(Codeunit::"Seminar Printed Codeunit", SeminarRegistrationHeader);
                end;
            }
            trigger OnAfterGetRecord()
            begin
                CalcFields("Instructor Name");
            end;

        }
    }
    var
        CompanyInfo: Record "Company Information";
}


