tableextension 50406 "GLEntry Ext" extends "G/L Entry"
{
    fields
    {
        field(50010; "WHT Vendor"; Code[10])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = Vendor;
        }
        field(50011; "WHT Vendor Name"; Text[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50012; Recipient; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50013; "Customer Name"; Text[100])
        {
            CalcFormula = Lookup(Customer.Name WHERE("No." = FIELD("Source No.")));
            FieldClass = FlowField;
        }
        field(50014; "Vendor Name"; Text[100])
        {
            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Source No.")));
            FieldClass = FlowField;
        }
        field(50015; "Vendor TIN"; Code[30])
        {
            Editable = false;
        }
    }

    


    keys
    {
        key(Cust0; "G/L Account No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Posting Date") { }
    }
}
