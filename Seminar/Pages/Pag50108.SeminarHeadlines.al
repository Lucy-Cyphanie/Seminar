page 50108 "Seminar Headlines"
{
    ApplicationArea = All;
    Caption = 'Seminar Headlines';
    PageType = HeadlinePart;
    RefreshOnActivate = true;

    layout
    {
        area(Content)
        {
            field(Headline1; Welcome1)
            {
                ApplicationArea = All;
            }

            field(Headline2; Welcome2)
            {
                ApplicationArea = All;
            }
            field(Headline3; Welcome3)
            {
                ApplicationArea = all;
            }
        }
    }


    var

        Welcome1: Label 'Manage and Track All Your Seminars in One Place!';
        Welcome2: Label 'Browse upcoming seminars and register early.';
        Welcome3: Label 'Make the most of every session you attend.';
}

