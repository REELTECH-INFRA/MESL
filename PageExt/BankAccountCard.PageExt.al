pageextension 50500 "BankAccountCard Ext" extends "Bank Account Card"
{
    layout
    {
        addlast(General)
        {
            field("No.2"; Rec."No.2")
            {
                ApplicationArea = All;
            }
        }
    }
}
