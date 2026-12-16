tableextension 50408 "Item Ext" extends "Item"
{
    fields
    {
        field(50001; "Item Class"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Good,Bad,Obsolete;
        }
        field(50002; "Movement Status"; Code[50])
        {
            Caption = 'Installed Quantity';
            DataClassification = ToBeClassified;
        }
        field(50003; "Consumption Rate"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "OEM Country"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50005; Project; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "Description 3"; Text[250])
        {
            Caption = 'Description 3';
        }
        field(50007; "Preferred Vendor"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50008; "E-Mail"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50009; "Business Address"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50010; Currency; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50011; Notes; Text[100])
        {
            DataClassification = ToBeClassified;
        }
    }


    keys
    {
        key(Cust0; "Service Item Group") { }
    }
}
