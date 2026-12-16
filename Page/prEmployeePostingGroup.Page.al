page 50012 "prEmployee Posting Group"
{
    PageType = List;
    SourceTable = "prEmployee Posting Group";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Control1102756000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Salary Account"; Rec."Salary Account")
                {
                }
                field("Income Tax Account"; Rec."Income Tax Account")
                {
                }
                field("SSF Employer Account"; Rec."SSF Employer Account")
                {
                }
                field("SSF Employee Account"; Rec."SSF Employee Account")
                {
                }
                field("Net Salary Payable"; Rec."Net Salary Payable")
                {
                }
                field("Operating Overtime"; Rec."Operating Overtime")
                {
                }
                field("Employee Provident Fund Acc."; Rec."Employee Provident Fund Acc.")
                {
                }
                field("Pension Employer Acc"; Rec."Pension Employer Acc")
                {
                }
                field("Pension Employee Acc"; Rec."Pension Employee Acc")
                {
                }
                field("Payroll Code"; Rec."Payroll Code")
                {
                }
                field("NHIF Employee Account"; Rec."NHIF Employee Account")
                {
                }
                field("Suspense Account"; Rec."Suspense Account")
                {
                }
            }
        }
    }

    actions
    {
    }
}

