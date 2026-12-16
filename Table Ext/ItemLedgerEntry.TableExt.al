tableextension 50410 "ItemLedgerEntry Ext" extends "Item Ledger Entry"
{
    fields
    {
        field(50025; "SRA No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50026; "SRIN No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50027; "Work Order No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
    }


    keys
    {
        key(Cust0; "Entry Type", Nonstock, "Item No.", "Posting Date") { }
        key(Cust1; "Item No.", "Entry Type", "Variant Code", "Drop Shipment", "Global Dimension 1 Code", "Global Dimension 2 Code", "Location Code", "Posting Date") { }
        key(Cust2; "Item No.", "Location Code", Open, "Variant Code", "Unit of Measure Code", "Lot No.", "Serial No.") { }
        key(Cust3; "Item No.", Open, "Variant Code", "Location Code", "Item Tracking", "Lot No.", "Serial No.") { }
        key(Cust4; "Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date", "Expiration Date", "Lot No.", "Serial No.") { }
        key(Cust5; "Item No.", Open, "Variant Code", Positive, "Lot No.", "Serial No.") { }
        key(Cust6; "Serial No.") { }
        key(Cust7; "Source Type", "Source No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Item No.", "Variant Code", "Posting Date") { }
    }
}
