pageextension 50515 "PostedPurchaseInvoices Ext" extends "Posted Purchase Invoices"
{
    layout
    {
        addlast(Control1)
        {
            field("SRA No"; Rec."SRA No")
            {
                ApplicationArea = All;
            }
        }
    }
}
