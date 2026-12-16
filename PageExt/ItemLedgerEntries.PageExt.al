pageextension 50511 "ItemLedgerEntries Ext" extends "Item Ledger Entries"
{
    layout
    {
        addlast(Control1)
        {
            field("SRA No"; Rec."SRA No")
            {
                ApplicationArea = All;
            }
            field("SRIN No"; Rec."SRIN No")
            {
                ApplicationArea = All;
            }
            field("Work Order No."; Rec."Work Order No.")
            {
                ApplicationArea = All;
            }
        }
    }
}
