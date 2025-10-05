page 50110 "Seminar Manager Role Center"
{
    Caption = 'Seminar Manager';
    PageType = RoleCenter;
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(RoleCenter)
        {
            group(Control1900724808)
            {
                ShowCaption = false;

                part(SeminarHeadlines; "Seminar Headlines")
                {
                    ApplicationArea = All;
                    Caption = 'Seminar Headlines';
                }
            }
            group(Control1907692008)
            {
                ShowCaption = false;

                part(PowerBIEmbeddedReportPart; "Power BI Embedded Report Part")
                {
                    ApplicationArea = All;
                    Caption = 'Seminar Analytics';

                }
            }
            group(Control1900724708)
            {
                ShowCaption = false;

                part(SeminarActivities; "Seminar Activities")
                {
                    ApplicationArea = All;
                    Caption = 'Activities';
                }
            }
            group(Control1)
            {
                ShowCaption = false;

                part(MySeminars; MySeminars)
                {
                    ApplicationArea = All;
                    Caption = 'My Seminars';
                }
            }

            /* group(Control1901851508)
             {
                 ShowCaption = false;

                 part(SeminarCues; "Seminar Cues")
                 {
                     ApplicationArea = All;
                     Caption = 'Seminar Management';
                 }
             }*/
        }
    }

    actions
    {
        area(Sections)
        {
            group(Seminars)
            {
                Caption = 'Seminars';
                Image = ResourcePlanning;
                ToolTip = 'Manage seminars and their settings.';

                action(SeminarList)
                {
                    ApplicationArea = All;
                    Caption = 'Seminar List';
                    Image = Resource;
                    RunObject = Page "Seminar List Page";
                    ToolTip = 'View and manage all seminars.';
                }

                action(SeminarCard)
                {
                    ApplicationArea = All;
                    Caption = 'New Seminar';
                    Image = NewResource;
                    RunObject = Page "Seminar card page";
                    RunPageMode = Create;
                    ToolTip = 'Create a new seminar.';
                }

                action(SeminarSetup)
                {
                    ApplicationArea = All;
                    Caption = 'Seminar Setup';
                    Image = Setup;
                    RunObject = Page "Seminar Setup page";
                    ToolTip = 'Configure seminar management settings.';
                }
            }

            group(Registration)
            {
                Caption = 'Registration';
                Image = RegisteredDocs;
                ToolTip = 'Manage seminar registrations.';

                action(SeminarRegistrations)
                {
                    ApplicationArea = All;
                    Caption = 'Seminar Registrations';
                    Image = Document;
                    RunObject = Page "Seminar Registration List";
                    ToolTip = 'View and manage seminar registrations.';
                }

                action(NewRegistration)
                {
                    ApplicationArea = All;
                    Caption = 'New Registration';
                    Image = NewDocument;
                    RunObject = Page "Seminar Registration page";
                    RunPageMode = Create;
                    ToolTip = 'Create a new seminar registration.';
                }

                action(PostedRegistrations)
                {
                    ApplicationArea = All;
                    Caption = 'Posted Registrations';
                    RunObject = Page "Posted Seminar Reg. List";
                    ToolTip = 'View posted seminar registrations.';
                }
            }
            group(Participants)
            {
                Caption = 'Participants';
                action(Participant)
                {
                    Caption = 'Participant List';
                    RunObject = page "Participant List";
                }
            }

            group(Resources)
            {
                Caption = 'Resources';
                //Image = Resource;
                ToolTip = 'Manage seminar resources.';

                action(Instructors)
                {
                    ApplicationArea = All;
                    Caption = 'Instructors';
                    Image = ContactPerson;
                    RunObject = Page "Resource List";
                    RunPageView = where(Type = const(Person));
                    ToolTip = 'View and manage seminar instructors.';
                }

                action(Rooms)
                {
                    ApplicationArea = All;
                    Caption = 'Seminar Rooms';
                    Image = MachineCenter;
                    RunObject = Page "Resource List";
                    RunPageView = where(Type = const(Machine));
                    ToolTip = 'View and manage seminar rooms.';
                }

                action(SeminarCharges)
                {
                    ApplicationArea = All;
                    Caption = 'Seminar Charges';
                    Image = Cost;
                    RunObject = Page "Seminar Charges";
                    ToolTip = 'View and manage seminar charges.';
                }
            }

            group(Reports)
            {
                Caption = 'Reports';
                // Image = Report;
                ToolTip = 'View reports and analysis.';

                action(SeminarParticipants)
                {
                    ApplicationArea = All;
                    Caption = 'Seminar Participants';
                    Image = Report;
                    RunObject = Report "Seminar Participants";
                    ToolTip = 'Print seminar participant reports.';
                }
                action(Invoices)
                {
                    ApplicationArea = all;
                    Caption = 'Create Invoices';
                    Image = Report;
                    RunObject = Report "Create Seminar Invoices";
                }

                action(SeminarStatistics)
                {
                    ApplicationArea = All;
                    Caption = 'Seminar Statistics';
                    Image = Statistics;
                    RunObject = page Statistics;
                    ToolTip = 'View seminar statistics and analysis.';
                }

                /* action(RegistrationConfirmation)
                 {
                     ApplicationArea = All;
                     Caption = 'Registration Confirmation';
                     Image = PrintReport;
                     RunObject = Report "Seminar Registration";
                     ToolTip = 'Print registration confirmations.';
                 }*/
            }
        }

        area(Embedding)
        {
            action(Seminars_Embedding)
            {
                ApplicationArea = All;
                Caption = 'Seminars';
                Image = Resource;
                RunObject = Page "Seminar List Page";
                ToolTip = 'Manage seminars.';
            }

            action(Registrations_Embedding)
            {
                ApplicationArea = All;
                Caption = 'Registrations';
                Image = Document;
                RunObject = Page "Seminar Registration List";
                ToolTip = 'Manage seminar registrations.';
            }

            action(Setup_Embedding)
            {
                ApplicationArea = All;
                Caption = 'Setup';
                Image = Setup;
                RunObject = Page "Seminar Setup page";
                ToolTip = 'Configure seminar settings.';
            }
        }

        area(Processing)
        {
            action(NewSeminar)
            {
                ApplicationArea = All;
                Caption = 'New Seminar';
                Image = NewResource;
                RunObject = Page "Seminar card page";
                RunPageMode = Create;
                ToolTip = 'Create a new seminar.';
            }

            action(NewRegistration_Processing)
            {
                ApplicationArea = All;
                Caption = 'New Registration';
                Image = NewDocument;
                RunObject = Page "Seminar Registration page";
                RunPageMode = Create;
                ToolTip = 'Create a new seminar registration.';
            }
        }

        area(Creation)
        {
            action(SeminarRegistration_Creation)
            {
                ApplicationArea = All;
                Caption = 'Seminar Registration';
                Image = NewTimesheet;
                RunObject = Page "Seminar Registration page";
                RunPageMode = Create;
                ToolTip = 'Create a new seminar registration.';
            }
        }

        area(Reporting)
        {
            action(SeminarParticipants_Reporting)
            {
                ApplicationArea = All;
                Caption = 'Seminar Participants';
                Image = Report;
                RunObject = Report "Seminar Participants";
                ToolTip = 'Print seminar participant reports.';
            }
        }
    }

}
profile "Seminar Manager"
{
    Caption = 'Seminar Manager';
    RoleCenter = "Seminar Manager Role Center";
    ProfileDescription = 'Seminar management role center for managing seminars and registrations';

}