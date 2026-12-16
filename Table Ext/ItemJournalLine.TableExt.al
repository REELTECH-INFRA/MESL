tableextension 50409 "ItemJournalLine Ext" extends "Item Journal Line"
{
    fields
    {
        field(50003; "Quantity In Location"; Decimal)
        {
            CalcFormula = Sum ("Item Ledger Entry"."Remaining Quantity" WHERE ("Item No." = FIELD ("Item No."),
                                                                              "Location Code" = FIELD ("Location Code")));
            FieldClass = FlowField;
        }
        field(50025; "SRA No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50026; "SRIN No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50027; "Work Order No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
    }
}
