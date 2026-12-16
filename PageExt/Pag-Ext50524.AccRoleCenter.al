pageextension 50524 "Acc. Role Center" extends "Accounting Manager Role Center"
{
    actions
    {
        addafter("&Closing Trial Balance")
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
