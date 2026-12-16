page 50017 "prPayroll Type"
{
    PageType = List;
    SourceTable = "prPayroll Type";

    layout
    {
        area(content)
        {
            repeater(Control1102756000)
            {
                ShowCaption = false;
                field("Payroll Code"; Rec."Payroll Code")
                {
                    ApplicationArea = All;
                }
                field("Payroll Name"; Rec."Payroll Name")
                {
                    ApplicationArea = All;
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                }
                field("Period Length"; Rec."Period Length")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }
}

