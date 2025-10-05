report 50101 "Create Seminar Invoices"
{
    ApplicationArea = All;
    Caption = 'Create Seminar Invoices';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;

    dataset
    {
        dataitem(SeminarLedgerEntry; "Seminar Ledger Entry")
        {
            DataItemTableView = sorting("Entry No.");
            RequestFilterFields = "Bill-to Customer No.", "Seminar No.";

            trigger OnPreDataItem();
            begin
                if PostingDateReq = 0D then
                    Error(PleaseEnterPostingDateErr);
                if DocDateReq = 0D then
                    Error(PleaseEnterDocumentDateErr);

                Window.Open(
                    CreatingSeminarInvoiceDlg +
                    CustomerNoDlg +
                    RegistrationNoDlg);

                SalesHeader.SetHideValidationDialog(true);
            end;

            trigger OnAfterGetRecord();
            begin
                IF "Bill-to Customer No." = '' THEN exit;
                if SeminarLedgerEntry."Bill-to Customer No." <> Customer."No." then
                    Customer.Get(SeminarLedgerEntry."Bill-to Customer No.");

                if SeminarLedgerEntry."Document No." <> CurrentDocumentNo then begin
                    PostedSemRegHeader.Get(SeminarLedgerEntry."Document No.");
                    CurrentInstructorNo := PostedSemRegHeader."Instructor Resource No.";
                end;

                if Customer.Blocked in [Customer.Blocked::All, Customer.Blocked::Invoice] then
                    NoOfSalesInvoiceErrors := NoOfSalesInvoiceErrors + 1
                else begin
                    if SeminarLedgerEntry."Bill-to Customer No." <> SalesHeader."Sell-to Customer No." then begin
                        Window.Update(1, SeminarLedgerEntry."Bill-to Customer No.");
                        if SalesHeader."No." <> '' then
                            FinalizeSalesInvoiceHeader();
                        InsertSalesInvoiceHeader();
                    end;
                    Window.Update(2, SeminarLedgerEntry."Seminar Registration No.");

                    SetFieldsOnSalesLine(SeminarLedgerEntry);
                    SalesLine.Insert();
                    NextLineNo := NextLineNo + 10000;
                end;
            end;

            trigger OnPostDataItem();
            begin
                Window.Close();
                if SalesHeader."No." = '' then
                    Message(NothingToInvoiceMsg)
                else begin
                    FinalizeSalesInvoiceHeader();
                    if NoOfSalesInvoiceErrors = 0 then
                        Message(NumberInvoicesCreatedMsg, NoOfSalesInvoices)
                    else
                        Message(NotAllInvoicePosted, NoOfSalesInvoiceErrors)
                end;
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(PostingDateReq; PostingDateReq)
                    {
                        Caption = 'Posting Date';
                        Tooltip = 'Specifies the date that the program will use as the posting date when you post if you place a checkmark in one or both of the following boxes.';
                    }
                    field(DocDateReq; DocDateReq)
                    {
                        Caption = 'Document Date';
                        Tooltip = 'Specifies the date that the program will use as the document date when you post if you place a checkmark in one or both of the following boxes.';
                    }
                    field(CalcInvoiceDiscount; CalcInvoiceDiscount)
                    {
                        Caption = 'Calc. Inv. Discount';
                        Tooltip = 'Specifies if you want the invoice discount amount to be automatically calculated on the orders before posting.';
                    }
                    field(PostInvoices; PostInvoices)
                    {
                        Caption = 'Post Invoices';
                        Tooltip = 'Specifies whether the invoices will be posted automatically. If you place a check in the box, it will apply to all the invoices created.';
                    }
                }
            }
        }

        trigger OnOpenPage();
        var
            SalesSetup: Record "Sales & Receivables Setup";
        begin
            if PostingDateReq = 0D then
                PostingDateReq := WorkDate();
            if DocDateReq = 0D then
                DocDateReq := WorkDate();
            SalesSetup.Get();
            CalcInvoiceDiscount := SalesSetup."Calc. Inv. Discount";
        end;
    }

    var
        Customer: Record Customer;
        PostedSemRegHeader: Record "Posted Seminar Reg. Header";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Window: Dialog;
        CurrentDocumentNo: Code[20];
        CurrentInstructorNo: Code[20];
        PostingDateReq: Date;
        DocDateReq: Date;
        CalcInvoiceDiscount: Boolean;
        PostInvoices: Boolean;
        NextLineNo: Integer;
        NoOfSalesInvoiceErrors: Integer;
        NoOfSalesInvoices: Integer;
        PleaseEnterPostingDateErr: Label 'Please enter the posting date.';
        PleaseEnterDocumentDateErr: Label 'Please enter the document date.';
        CreatingSeminarInvoiceDlg: Label 'Creating Seminar Invoices...\\';
        CustomerNoDlg: Label 'Customer No.      #1##########\';
        RegistrationNoDlg: Label 'Registration No.   #2##########\';
        NumberInvoicesCreatedMsg: Label 'The number of invoice(s) created is %1.';
        NotAllInvoicePosted: Label 'Not all the invoices were posted. A total of %1 invoices were not posted.';
        NothingToInvoiceMsg: Label 'There is nothing to invoice.';

    local procedure FinalizeSalesInvoiceHeader();
    var
        SalesCalcDiscount: Codeunit "Sales-Calc. Discount";
        SalesPost: Codeunit "Sales-Post";
    begin
        if CalcInvoiceDiscount then
            SalesCalcDiscount.Run(SalesLine);
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        NoOfSalesInvoices := NoOfSalesInvoices + 1;
        if PostInvoices then
            if not SalesPost.Run(SalesHeader) then
                NoOfSalesInvoiceErrors := NoOfSalesInvoiceErrors + 1;
    end;

    local procedure InsertSalesInvoiceHeader();
    begin
        SalesHeader.Init();
        SalesHeader."Document Type" := SalesHeader."Document Type"::Invoice;
        SalesHeader."No." := '';
        SalesHeader.Insert(true);
        SalesHeader.Validate("Sell-to Customer No.", SeminarLedgerEntry."Bill-to Customer No.");
        if SalesHeader."Bill-to Customer No." <> SalesHeader."Sell-to Customer No." then
            SalesHeader.Validate("Bill-to Customer No.", SeminarLedgerEntry."Bill-to Customer No.");
        SalesHeader.Validate("Posting Date", PostingDateReq);
        SalesHeader.Validate("Document Date", DocDateReq);
        SalesHeader.Validate("Currency Code", '');
        SalesHeader.Modify();
        NextLineNo := 10000;
    end;

    local procedure SetFieldsOnSalesLine(SeminarLedgerEntry: Record "Seminar Ledger Entry");
    var
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        Seminar: Record "Seminar";
    begin
        SalesLine."Document Type" := SalesHeader."Document Type";
        SalesLine."Document No." := SalesHeader."No.";
        SalesLine."Line No." := NextLineNo;

        SetNoOnSalesLine(SeminarLedgerEntry);
        Seminar.Get(SeminarLedgerEntry."Seminar No.");
        SalesLine.Validate("VAT Prod. Posting Group", Seminar."VAT Prod. Posting Group ");
        if SeminarLedgerEntry.Description <> '' then
            SalesLine.Description := SeminarLedgerEntry.Description
        else
            SalesLine.Description := Seminar.Name;

        SalesLine.Validate(Quantity, SeminarLedgerEntry."No. of Participants");
        SalesLine.Validate("Unit Price", SeminarLedgerEntry."Unit Price");
        if SalesHeader."Currency Code" <> '' then begin
            SalesHeader.TestField("Currency Factor");
            SalesLine."Unit Price" :=
                Round(
                    CurrencyExchangeRate.ExchangeAmtLCYToFCY(
                    WorkDate(), SalesHeader."Currency Code",
                    SalesLine."Unit Price", SalesHeader."Currency Factor"));
        end;
    end;

    local procedure SetNoOnSalesLine(SeminarLedgerEntry: Record "Seminar Ledger Entry");
    begin
        case SeminarLedgerEntry.Type of
            SeminarLedgerEntry.Type::Resource:
                begin
                    SalesLine.Type := SalesLine.Type::Resource;
                    case SeminarLedgerEntry."Charge Type" of
                        SeminarLedgerEntry."Charge Type"::Room:
                            SalesLine.Validate("No.", SeminarLedgerEntry."Room Resource No.");
                        SeminarLedgerEntry."Charge Type"::Instructor,
                        SeminarLedgerEntry."Charge Type"::Participant:
                            SalesLine.Validate("No.", CurrentInstructorNo);
                    end;
                end;
        end;
    end;

    /* dataset
     {
         dataitem(SeminarLedgerEntry; "Seminar Ledger Entry")
         {
             DataItemTableView = sorting("Entry No.");
             RequestFilterFields = "Bill-to Customer No.", "Seminar No.", "Posting Date";
             trigger OnPreDataItem()
             begin
                 if PostingDateReq = 0D then
                     Error(Text000);  // 'Please enter the posting date.'

                 if DocDateReq = 0D then
                     Error(Text001);  // 'Please enter the document date.'

                 Window.Open(Text002 + Text003 + Text004);
                 SalesHeader.SetHideValidationDialog(true);
             end;

             trigger OnAfterGetRecord()
             begin
                 IF "Bill-to Customer No." = '' THEN exit;
                 IF "Bill-to Customer No." <> Customer."No." THEN
                     Customer.GET("Bill-to Customer No.");

                 IF Customer.Blocked IN [Customer.Blocked::All, Customer.Blocked::Invoice] THEN BEGIN
                     NoOfSalesInvErrors += 1;
                 END
                 ELSE BEGIN
                     IF (SalesHeader."No." = '') OR (SeminarLedgerEntry."Bill-to Customer No." <> SalesHeader."Bill-to Customer No.") THEN BEGIN
                         Window.UPDATE(1, "Bill-to Customer No.");
                         IF SalesHeader."No." <> '' THEN
                             FinalizeSalesInvHeader();
                         InsertSalesInvHeader();
                     END;

                     Window.UPDATE(2, "Seminar Registration No.");

                     SalesLine.Init();
                     SalesLine."Document Type" := SalesHeader."Document Type";
                     SalesLine."Document No." := SalesHeader."No.";
                     SalesLine."Line No." := NextLineNo;
                     SalesLine.Type := SalesLine.Type::Resource;

                     case SeminarLedgerEntry."Charge Type" of
                         "Charge Type"::Room:
                             SalesLine.Validate("No.", SeminarLedgerEntry."Room Resource No.");
                         "Charge Type"::Instructor:
                             SalesLine.Validate("No.", SeminarLedgerEntry."Instructor Resource No.");
                         "Charge Type"::Participant:
                             begin
                                 SalesLine.Type := SalesLine.Type::" ";
                                 SalesLine.Validate("No.", SeminarLedgerEntry."Participant Contact No."); // Fixed
                             end;
                     end;

                     Seminar.GET("Seminar No.");
                     IF SeminarLedgerEntry.Description <> '' THEN
                         SalesLine.Description := SeminarLedgerEntry.Description
                     ELSE
                         SalesLine.Description := Seminar.Name;

                     SalesLine."Unit Price" := "Unit Price";

                     IF SalesHeader."Currency Code" <> '' THEN BEGIN
                         SalesHeader.TESTFIELD("Currency Factor");
                         SalesLine."Unit Price" := ROUND(
                             CurrencyExchRate.ExchangeAmtLCYToFCY(WorkDate, SalesHeader."Currency Code",
                                 SalesLine."Unit Price", SalesHeader."Currency Factor"));
                     END;

                     SalesLine.VALIDATE(Quantity);
                     SalesLine.INSERT;
                     NextLineNo += 10000;
                 END;
             end;

             trigger OnPostDataItem()
             begin
                 // i. Close the dialog window
                 Window.CLOSE;

                 IF SalesHeader."No." = '' THEN BEGIN
                     MESSAGE(Text007); // 'There is nothing to invoice.'
                 END
                 ELSE BEGIN
                     FinalizeSalesInvHeader();

                     IF NoOfSalesInvErrors > 0 THEN
                         MESSAGE(Text006, NoOfSalesInvErrors)
                     ELSE
                         MESSAGE(Text005, NoOfSalesInv);
                 END;
             end;
         }

     }
     requestpage
     {
         SaveValues = true;  // b. Save values after page is closed

         layout
         {
             area(Content)
             {
                 group(Options)
                 {
                     Caption = 'Options';
                     field(PostingDateReq; PostingDateReq)
                     {
                         Caption = 'Posting Date';
                         ApplicationArea = All;
                     }
                     field(DocDateReq; DocDateReq)
                     {
                         Caption = 'Document Date';
                         ApplicationArea = All;
                     }
                     field(CalcInvoiceDiscount; CalcInvoiceDiscount)
                     {
                         Caption = 'Calc. Invoice Discount';
                         ApplicationArea = All;
                     }
                     field(PostInvoices; PostInvoices)
                     {
                         Caption = 'Post Invoices';
                         ApplicationArea = All;
                     }
                 }
             }
         }

         actions
         {
             area(Processing)
             {
             }
         }

         trigger OnOpenPage()  // c. Set default values when page opens
         begin
             IF PostingDateReq = 0D THEN
                 PostingDateReq := WorkDate();

             IF DocDateReq = 0D THEN
                 DocDateReq := WorkDate();

             SalesSetup.GET;
             CalcInvoiceDiscount := SalesSetup."Calc. Inv. Discount";
         end;
     }
     var
         // Record Variables
         SalesHeader: Record "Sales Header";
         SalesLine: Record "Sales Line";
         SalesSetup: Record "Sales & Receivables Setup";
         GLSetup: Record "General Ledger Setup";
         Customer: Record Customer;
         CurrencyExchRate: Record "Currency Exchange Rate";
         Seminar: Record Seminar;
         PostedSemRegHeader: Record "Posted Seminar Reg. Header";

         // Codeunit Variables
         SalesCalcDiscount: Codeunit "Sales-Calc. Discount";
         SalesPost: Codeunit "Sales-Post";

         // Dialog Variable
         Window: Dialog;

         // Date Variables
         PostingDateReq: Date;
         DocDateReq: Date;

         // Boolean Variables
         CalcInvoiceDiscount: Boolean;
         PostInvoices: Boolean;

         // Integer Variables
         NextLineNo: Integer;
         NoOfSalesInvErrors: Integer;
         NoOfSalesInv: Integer;
         // Text Constants
         Text000: Label 'Please enter the posting date.';
         Text001: Label 'Please enter the document date.';
         Text002: Label 'Creating Seminar Invoices...\\';
         Text003: Label 'Customer No. #1##########\';
         Text004: Label 'Registration No. #2##########\';
         Text005: Label 'The number of invoice(s) created is %1.';
         Text006: Label 'Not all the invoices are posted. A total of %1 invoices are not posted.';
         Text007: Label 'There is nothing to invoice.';

     local procedure FinalizeSalesInvHeader()
     begin
         // a. If CalcInvoiceDisc is TRUE, run Sales-Calc. Discount codeunit
         if CalcInvoiceDiscount then begin
             SalesCalcDiscount.Run(SalesLine);
             NoOfSalesInv += NoOfSalesInv; // Just increment counter

             // Or if you truly need to refetch:
             SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
             NoOfSalesInv += NoOfSalesInv;
         end;

         // b. Perform a commit
         Commit();

         // c. Clear variables and increment counter
         Clear(SalesCalcDiscount);
         Clear(SalesPost);
         NoOfSalesInv += 1;

         // d. If PostInvoice is TRUE, clear SalesPost and run Sales-Post codeunit
         if PostInvoices then begin
             Clear(SalesPost);

             // e. If Sales-Post returns FALSE, increment error counter
             if not SalesPost.Run(SalesHeader) then
                 NoOfSalesInvErrors += 1;
         end;
     end;

     local procedure InsertSalesInvHeader()
     begin
         // a. Initialize new Sales Header record with Document Type Invoice and blank No.
         SalesHeader.Init();
         SalesHeader."Document Type" := SalesHeader."Document Type"::Invoice;
         SalesHeader."No." := '';
         SalesHeader.Insert(true);

         // b. Validate Sell-To Customer No. equals Bill-to Customer No. of ledger entry
         SalesHeader.Validate("Sell-to Customer No.", SeminarLedgerEntry."Bill-to Customer No.");

         // c. If Bill-to Customer No. differs from Sell-To Customer No., validate Bill-to Customer No.
         if SalesHeader."Bill-to Customer No." <> SalesHeader."Sell-to Customer No." then
             SalesHeader.Validate("Bill-to Customer No.", SeminarLedgerEntry."Bill-to Customer No.");

         // d. Validate Posting Date equals PostingDateReq
         SalesHeader.Validate("Posting Date", PostingDateReq);

         // e. Validate Document Date equals DocDateReq
         SalesHeader.Validate("Document Date", DocDateReq);

         // f. Validate Currency Code is blank
         SalesHeader.Validate("Currency Code", '');

         // g. Modify and commit the record
         SalesHeader.Modify();
         Commit();

         // h. Set NextLineNo variable to 10000
         NextLineNo := 10000;
     end;
 */
}
