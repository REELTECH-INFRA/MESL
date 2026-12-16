page 50000 "Update Employee Pay Element"
{
    Caption = 'Update Transaction Element';
    CardPageID = "Update Emp Pay Element Card";
    Editable = false;
    PageType = List;
    SourceTable = "Prsalary Transactions Update";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Transaction Code"; Rec."Transaction Code")
                {
                }
                field("Transaction Name"; Rec."Transaction Name")
                {
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field(Updated; Rec.Updated)
                {
                }
                field("Updated By"; Rec."Updated By")
                {
                }
            }
        }
    }

    actions
    {
    }
}

