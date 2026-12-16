tableextension 50427 "ValueEntry Ext" extends "Value Entry"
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
        key(Cust0; "Item Ledger Entry No.", "Valuation Date") { }
        key(Cust1; "Item No.", "Posting Date", "Item Ledger Entry Type", "Entry Type", "Variance Type", "Item Charge No.", "Location Code", "Variant Code") { }
        key(Cust2; "Source Type", "Source No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Item No.", "Posting Date", "Entry Type", Adjustment) { }
    }
}
