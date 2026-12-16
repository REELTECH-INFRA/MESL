page 50028 "Payroll Role Center"
{
    PageType = RoleCenter;
    ApplicationArea = All;

    layout
    {
        area(rolecenter)
        {
            group(Control2)
            {
                ShowCaption = false;
            }
            systempart(Control18; Links)
            {
                Visible = true;
            }
            systempart(Control17; Notes)
            {
                Visible = true;
            }
            systempart(Control16; Outlook)
            {
            }
        }
    }

    actions
    {
        area(embedding)
        {
        }
        area(sections)
        {
            group("Payroll Setup")
            {
                action("Transaction Code")
                {
                    RunObject = Page "prList TransCode";
                }
                action("Employee Posting Group")
                {
                    RunObject = Page "prEmployee Posting Group";
                }
                action("PAYE Setup")
                {
                    RunObject = Page "prP.A.Y.E Setup";
                }
                action("Payroll Periods")
                {
                    RunObject = Page "prPayroll Periods";
                }
                action("Membership Groups")
                {
                    RunObject = Page "prMembership Groups";
                }
            }
            group(Planning)
            {
                action("Salary Grade List")
                {
                    RunObject = Page "Salary Grades List";
                }
                action("Employee list")
                {
                    RunObject = Page "Employee List (ALL)";
                }
                action("Inatcive Employees")
                {
                    Caption = 'Inatcive Employees';
                    RunObject = Page "Employee List Inactive";
                }
            }
            group("Payroll Processing")
            {
                action("Salary List")
                {
                    RunObject = Page "Salary List";
                }
            }
            group("Report")
            {
                Caption = 'Report';
                action("Pension Schedule")
                {
                    Caption = 'Pension Schedule';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Pension Schedule M";
                }
                action("Net Pay Report")
                {
                    Caption = 'Net Pay';
                    Image = "Report";
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = "Report";
                    RunObject = Report "Net Pay M";
                }
                action("Annual GPay with PAYE")
                {
                    Caption = 'Annual GPay with PAYE';
                    Image = "Report";
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = "Report";
                    RunObject = Report "Annual Gpay and PAYE M";
                }
            }
        }
    }
}

