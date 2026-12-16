pageextension 50522 "Whse. Rl Ctr" extends "Whse. Basic Role Center"
{
    actions
    {
    addafter("Customer &Labels")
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
