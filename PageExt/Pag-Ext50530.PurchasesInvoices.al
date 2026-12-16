pageextension 50530 "Purchases Invoices" extends "Purchase Invoice"
{
    layout
    {

        addafter("Posting Description")
        {
            field("Shortcut Dimension 1 Codes"; Rec."Shortcut Dimension 1 Code")
            {
                ApplicationArea = All;


            }


            field("Shortcut Dimension 2 Codes"; Rec."Shortcut Dimension 2 Code")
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
