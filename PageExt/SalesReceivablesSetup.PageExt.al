pageextension 50520 "SalesReceivablesSetup Ext" extends "Sales & Receivables Setup"
{
    layout
    {
        addlast(General)
        {
            field("Post Loyalty"; Rec."Post Royalty")
            {
                ApplicationArea = All;
            }
            field("Loyalty %"; Rec."Royalty %")
            {
                ApplicationArea = All;
            }
            field("Loyalty Payable Account"; Rec."Royalty Payable Account")
            {
                ApplicationArea = All;
            }
            field("Loyalty COGS Account"; Rec."Royalty COGS Account")
            {
                ApplicationArea = All;
            }
        }
    }
}
