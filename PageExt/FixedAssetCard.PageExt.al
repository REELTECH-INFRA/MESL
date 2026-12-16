pageextension 50504 "FixedAssetCard Ext" extends "Fixed Asset Card"
{
    layout
    {
        addlast(General)
        {
            field("No. 2"; Rec."No. 2")
            {
                Editable = false;
                ApplicationArea = All;
            }
        }
    }
}
