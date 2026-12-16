pageextension 50505 "FixedAssetList Ext" extends "Fixed Asset List"
{
    
    layout
    {
        addlast(Control1)
        {
            field("No. 2"; Rec."No. 2")
            {
                Editable = false;
                ApplicationArea = All;
            }
            field("Straight Line %"; Rec."Straight Line %")
            {
                ApplicationArea = All;
            }
            field("Acquisition Date"; Rec."Acquisition Date")
            {
                ApplicationArea = All;
            }
            field("Acquisition Cost"; Rec."Acquisition Cost")
            {
                ApplicationArea = All;
            }
            field("Accum Depreciation"; Rec."Accum Depreciation")
            {
                ApplicationArea = All;
            }
            field("Depreciation Ending Date"; Rec."Depreciation Ending Date")
            {
                Visible = false;
                ApplicationArea = All;
            }
            field("Book Value"; Rec."Book Value")
            {
                ApplicationArea = All;
            }
            field("No. of Depreciation Months"; Rec."No. of Depreciation Months")
            {
                Visible = false;
                ApplicationArea = All;
            }
            field("No. of Depreciation Years"; Rec."No. of Depreciation Years")
            {
                Visible = false;
                ApplicationArea = All;
            }
        }
    }
}
