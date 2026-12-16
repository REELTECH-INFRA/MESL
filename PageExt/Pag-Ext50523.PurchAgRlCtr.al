pageextension 50523 "Purch. Ag. Rl. Ctr" extends "Purchasing Agent Role Center"
{
    actions
    {
        addafter("Inventory - &Vendor Purchases")
        {
            action("Inventory Inflow")
            {
                ApplicationArea = All;
                Caption = 'Inventory Inflow';
                RunObject = report "Inventory Inflow";
            }

            action("Inventory Outflow")
            {
                ApplicationArea = All;
                Caption = 'Inventory Outflow';
                RunObject = report "Inventory Outflow";
            }
        }
    }
}
