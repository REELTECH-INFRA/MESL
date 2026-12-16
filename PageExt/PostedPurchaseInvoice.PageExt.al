pageextension 50514 "PostedPurchaseInvoice Ext" extends "Posted Purchase Invoice"
{
    layout
    {
        addlast(General)
        {
            field("SRA No"; Rec."SRA No")
            {
                Editable = false;
                ApplicationArea = All;
            }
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
}
