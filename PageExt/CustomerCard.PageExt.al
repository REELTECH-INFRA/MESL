pageextension 50503 "CustomerCard Ext" extends "Customer Card"
{
    layout
    {
        addlast(Invoicing)
        {
            field("Royalty %"; Rec."Royalty %")
            {
                ApplicationArea = All;
            }
            field("Royalty Payable Account"; Rec."Royalty Payable Account")
            {
                ApplicationArea = All;
            }
            field("Royalty COGS Account"; Rec."Royalty COGS Account")
            {
                ApplicationArea = All;
            }
        }
    }
}
