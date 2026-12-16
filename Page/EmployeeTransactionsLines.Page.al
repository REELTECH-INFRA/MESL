page 50002 "Employee Transactions Lines"
{
    Caption = 'Update Employee Transactions';
    PageType = ListPart;
    SourceTable = "Update Emp Transaction Lines";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No."; Rec."Employee No.")
                {
                }
                field(Name; Rec.Name)
                {
                }
                field("Job Description"; Rec."Job Description")
                {
                }
            }
        }
    }

    actions
    {
    }
}

