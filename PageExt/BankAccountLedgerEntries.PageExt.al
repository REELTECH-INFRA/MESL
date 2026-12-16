pageextension 50501 "BankAccountLedgerEntries Ext" extends "Bank Account Ledger Entries"
{
    layout
    {
        addlast(Control1)
        {
            field("Journal Batch Name"; Rec."Journal Batch Name")
            {
                ApplicationArea = All;
            }
        }
    }
}
