table 50108 Station
{
    Caption = 'Station';
    DataClassification = CustomerContent;
    LookupPageId = Station;
    DrillDownPageId = Station;

    fields
    {
        field(1; "Name"; Code[20])
        {
            Caption = 'Name';
        }
        field(2; "Description"; Text[100])
        {
            Caption = 'Description';
        }

    }

    keys
    {
        key(PK; Name)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDowm; Name, Description)
        {

        }
    }
}