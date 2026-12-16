table 50100 "Power Generation Setup"
{
    Caption = 'Power Generation Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(10; "Generation Nos."; Code[20])
        {
            Caption = 'Generation Nos.';
            TableRelation = "No. Series";
        }
        field(11; "Posted Generation Nos."; Code[20])
        {
            Caption = 'Posted Generation Nos.';
            TableRelation = "No. Series";
        }
        field(20; "Turbine Dimension Code"; Code[20])
        {
            Caption = 'Turbine Dimension Code';
            TableRelation = Dimension;
        }
    }

    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }

    procedure GetSetup()
    begin
        if not Get() then begin
            Init();
            Insert();
        end;
    end;
}
