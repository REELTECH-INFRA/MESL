table 50101 "Generation Unit"
{
    Caption = 'Generation Unit';
    DataClassification = CustomerContent;
    LookupPageId = "Generation Units";
    DrillDownPageId = "Generation Units";

    fields
    {
        field(1; "Turbine Code"; Code[20])
        {
            Caption = 'Turbine Code';
            NotBlank = true;

            // trigger OnValidate()
            // begin
            //     CheckTurbineDimensionValue();
            // end;

            trigger OnValidate()
            var
                Dimension: Record "Dimension Value";
            begin
                CheckTurbineDimensionValue();
                Dimension.Reset();
                Dimension.setRange("Dimension Code", 'TURBINE');
                Dimension.setRange(Code, Rec."Turbine Code");
                if dimension.findfirst() then begin
                    Rec.description := dimension.Name;
                end;


            end;

            trigger OnLookup()
            var
                DimensionValue: Record "Dimension Value";
            begin
                PGSetup.Get();
                PGSetup.TestField("Turbine Dimension Code");
                DimensionValue.SetRange("Dimension Code", PGSetup."Turbine Dimension Code");
                if Page.RunModal(Page::"Dimension Value List", DimensionValue) = Action::LookupOK then
                    Validate("Turbine Code", DimensionValue.Code);
            end;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(3; Station; Text[50])
        {
            Caption = 'Station';
            TableRelation = Station.Name;
        }
        field(4; "In Service"; Boolean)
        {
            Caption = 'In Service';
            InitValue = true;
        }
        field(10; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(11; "Generated MWh"; Decimal)
        {
            Caption = 'Generated MWh';
            FieldClass = FlowField;
            CalcFormula = sum("Generation Ledger Entry"."Generated MWh" where("Turbine Code" = field("Turbine Code"),
                                                                              "Posting Date" = field("Date Filter")));
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Turbine Code")
        {
            Clustered = true;
        }
        key(StationKey; Station, "Turbine Code")
        {
        }
    }

    trigger OnDelete()
    var
        GenerationLedgerEntry: Record "Generation Ledger Entry";
        GenerationUnitCapacity: Record "Generation Unit Capacity";
    begin
        GenerationLedgerEntry.SetRange("Turbine Code", "Turbine Code");
        if not GenerationLedgerEntry.IsEmpty() then
            Error(HasEntriesErr, "Turbine Code");

        GenerationUnitCapacity.SetRange("Turbine Code", "Turbine Code");
        GenerationUnitCapacity.DeleteAll();
    end;

    var
        PGSetup: Record "Power Generation Setup";
        HasEntriesErr: Label 'You cannot delete turbine %1 because it has generation ledger entries. Clear In Service instead.', Comment = '%1 = Turbine Code';

    procedure CheckTurbineDimensionValue()
    var
        DimensionValue: Record "Dimension Value";
    begin
        if "Turbine Code" = '' then
            exit;
        PGSetup.Get();
        PGSetup.TestField("Turbine Dimension Code");
        DimensionValue.Get(PGSetup."Turbine Dimension Code", "Turbine Code");
        DimensionValue.TestField(Blocked, false);
    end;

    procedure GetHourlyCapacity(AtDate: Date): Decimal
    var
        GenerationUnitCapacity: Record "Generation Unit Capacity";
    begin
        exit(GenerationUnitCapacity.GetHourlyCapacity("Turbine Code", AtDate));
    end;
}
