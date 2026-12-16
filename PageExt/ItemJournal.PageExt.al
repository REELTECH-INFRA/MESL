pageextension 50510 "ItemJournal Ext" extends "Item Journal"
{
    layout
    {
        addlast(Control1)
        {
            field("Quantity In Location"; Rec."Quantity In Location")
            {
                Style = AttentionAccent;
                StyleExpr = TRUE;
                ApplicationArea = All;
            }
            field("Work Order No."; Rec."Work Order No.")
            {
                ApplicationArea = All;
            }
        }
    }
}
