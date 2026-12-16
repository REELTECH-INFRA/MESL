page 50038 "Payroll Posting Group Line"
{
    PageType = ListPart;
    SourceTable = "Payroll Posting Group Line";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Pay Element"; Rec."Pay Element")
                {
                }
                field("Debit Account Type"; Rec."Debit Account Type")
                {
                }
                field("Debit Account No."; Rec."Debit Account No.")
                {
                }
                field("Credit Account Type"; Rec."Credit Account Type")
                {
                }
                field("Credit Account No."; Rec."Credit Account No.")
                {
                }
            }
        }
    }

    actions
    {
    }
}

