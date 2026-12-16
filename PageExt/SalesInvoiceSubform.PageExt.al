pageextension 50519 "SalesInvoiceSubform Ext" extends "Sales Invoice Subform"
{
    layout
    {
        addlast(Control1)
        {
            field("Post Royalty"; Rec."Post Royalty")
            {
                ApplicationArea = All;
            }
            field("Royalty %"; Rec."Royalty %")
            {
                ApplicationArea = All;
            }
            field("Royalty Amount"; Rec."Royalty Amount")
            {
                ApplicationArea = All;
            }
            field("Royalty Payable Account"; Rec."Royalty Payable Account")
            {
                Editable = false;
                ApplicationArea = All;
            }
            field("Royalty COGS Account"; Rec."Royalty COGS Account")
            {
                Editable = false;
                ApplicationArea = All;
            }
        }
    }
}
