tableextension 50407 "GenJournalLine Ext" extends "Gen. Journal Line"
{
    fields
    {
        field(50010; "WHT Vendor"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = Vendor;

            trigger OnValidate()
            begin
                if VendRec.Get("WHT Vendor") then begin
                    "WHT Vendor Name" := VendRec.Name;
                    "Vendor TIN" := VendRec."VAT Registration No.";
                end else begin
                    "WHT Vendor Name" := '';
                    "Vendor TIN" := '';
                end;
            end;
        }
        field(50011; "WHT Vendor Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50012; Recipient; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50013; "Vendor TIN"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
    }

    var
        VendRec: Record Vendor;
}
