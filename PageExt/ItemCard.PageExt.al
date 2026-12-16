pageextension 50509 "ItemCard Ext" extends "Item Card"
{
    layout
    {

        modify("No. 2")
        {
            Caption = 'Tag No.';
            Visible = true;
        }

        addlast(Item)
        {
            field("Description 3"; Rec."Description 3")
            {
                ApplicationArea = All;
            }
            field("Item Class"; Rec."Item Class")
            {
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
            field(Currency; Rec.Currency)
            {
                ApplicationArea = All;
            }
            field(Notes; Rec.Notes)
            {
                Caption = 'Remark';
                ApplicationArea = All;
            }
            field("Movement Status"; Rec."Movement Status")
            {
                ApplicationArea = All;
            }
        }
    }
}
