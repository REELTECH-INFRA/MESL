pageextension 50507 "GeneralJournal Ext" extends "General Journal"
{
    layout
    {
        addlast(Control1)
        {
            field(Recipient; Rec.Recipient)
            {
                ApplicationArea = All;
            }
            field("WHT Vendor"; Rec."WHT Vendor")
            {
                ApplicationArea = All;
            }
            field("WHT Vendor Name"; Rec."WHT Vendor Name")
            {
                ApplicationArea = All;
            }
            field("Vendor TIN"; Rec."Vendor TIN")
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
