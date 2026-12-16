pageextension 50517 "PurchaseOrder Ext" extends "Purchase Order"
{
    layout
    {
        addlast(General)
        {
            field("SRA No"; Rec."SRA No")
            {
                ApplicationArea = All;
            }
            field("Batch Post"; Rec."Batch Post")
            {
                ApplicationArea = All;
            }
        }
        modify("Posting Description")
        {
            ApplicationArea = Suite;
            Visible = true;
        }
    }
}
