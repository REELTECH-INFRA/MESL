pageextension 50513 "PaymentJournal Ext" extends "Payment Journal"
{
    layout
    {
        addafter("Document Type")
        {
            field(Recipient; Rec.Recipient)
            {
                ApplicationArea = All;
            }
        }
        addlast(Control1)
        {
            field("WHT Vendor"; Rec."WHT Vendor")
            {
                ApplicationArea = All;
            }
            field("WHT Vendor Name"; Rec."WHT Vendor Name")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        modify(post)
        {
            trigger OnBeforeAction()
            begin
                if CompanyName = 'Mainstream Foundation' then begin
                    Rec.Testfield(Rec."Shortcut Dimension 1 Code");
                    Rec.Testfield(Rec."Shortcut Dimension 2 Code");
                end;

            end;
        }
    }
}
