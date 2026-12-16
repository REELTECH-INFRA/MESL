table 50105 "Posted Power Gen. Header"
{
    Caption = 'Posted Power Generation Header';
    DataClassification = CustomerContent;
    LookupPageId = "Posted Power Gen. List";
    DrillDownPageId = "Posted Power Gen. List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "Generation Date"; Date)
        {
            Caption = 'Generation Date';
        }
        field(3; Station; Text[50])
        {
            Caption = 'Station';
        }
        field(5; "Total Generated MWh"; Decimal)
        {
            Caption = 'Total Generated MWh';
            FieldClass = FlowField;
            CalcFormula = sum("Posted Power Gen. Line"."Generated MWh" where("Document No." = field("No.")));
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
        field(7; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(8; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(9; "Created At"; DateTime)
        {
            Caption = 'Created At';
        }
        field(20; "Pre-Assigned No."; Code[20])
        {
            Caption = 'Pre-Assigned No.';
        }
        field(21; "Posted By"; Code[50])
        {
            Caption = 'Posted By';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(22; "Posted At"; DateTime)
        {
            Caption = 'Posted At';
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
        key(DateStation; "Generation Date", Station)
        {
        }
    }
}
