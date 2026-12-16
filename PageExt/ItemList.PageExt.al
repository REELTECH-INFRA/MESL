pageextension 50512 "ItemList Ext" extends "Item List"
{
    layout
    {
        modify("No. 2")
        {
            Caption = 'Tag No.';
            Visible = true;
        }

        addlast(Control1)
        {
            field("Movement Status"; Rec."Movement Status")
            {
                Caption = 'Installed Quantity';
                ApplicationArea = All;
            }
            field("Consumption Rate"; Rec."Consumption Rate")
            {
                ApplicationArea = All;
            }
            field("OEM Country"; Rec."OEM Country")
            {
                ApplicationArea = All;
            }
            field(Project; Rec.Project)
            {
                ApplicationArea = All;
            }
            field("Description 3"; Rec."Description 3")
            {
                Caption = '<Description 3>';
                ApplicationArea = All;
            }
            field("Preferred Vendor"; Rec."Preferred Vendor")
            {
                ApplicationArea = All;
            }
            field("E-Mail"; Rec."E-Mail")
            {
                ApplicationArea = All;
            }
            field("Business Address"; Rec."Business Address")
            {
                ApplicationArea = All;
            }
            field(Notes; Rec.Notes)
            {
                Caption = 'Remark';
                ApplicationArea = All;
            }
        }
        addafter("Unit Price")
        {
            field("Inventory Posting Groups"; Rec."Inventory Posting Group")
            {
                ApplicationArea = All;
            }
        }
        addafter("No. 2")
        {
            field("Item Category Codes"; Rec."Item Category Code")
            {
                ApplicationArea = All;
            }
        }
    }


}