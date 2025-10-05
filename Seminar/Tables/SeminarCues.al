table 50121 "Seminar Cue"
{
    Caption = 'Seminar Cue';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }

        field(2; "Open Registrations"; Integer)
        {
            Caption = 'Planned Registrations';
            FieldClass = FlowField;
            CalcFormula = count("Seminar Registration Header" where(Status = const(Planning)));
        }

        field(3; "Released Registrations"; Integer)
        {
            Caption = 'Registered Registrations';
            FieldClass = FlowField;
            CalcFormula = count("Seminar Registration Header" where(Status = const(Registered)));
        }

        field(4; "Posted Registrations Today"; Integer)
        {
            Caption = 'Closed Registrations';
            FieldClass = FlowField;
            CalcFormula = count("Seminar Registration Header" where(Status = const(Closed)));
        }

        field(5; "Active Seminars"; Integer)
        {
            Caption = 'Active Seminars';
            FieldClass = FlowField;
            CalcFormula = count(Seminar where(Blocked = const(false)));
        }

        field(6; "Seminars This Month"; Integer)
        {
            Caption = 'Seminars This Month';
            FieldClass = FlowField;
            CalcFormula = count("Seminar Registration Header" where("Starting Date" = field("Date Filter")));
        }

        field(7; "Available Capacity"; Integer)
        {
            Caption = 'Available Capacity';
            FieldClass = FlowField;
            CalcFormula = sum("Seminar Registration Header"."Maximum participants");
        }

        field(10; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
    }

    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }
}