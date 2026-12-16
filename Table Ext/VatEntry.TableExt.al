tableextension 50426 "VatEntry Ext" extends "VAT Entry"
{


    keys
    {
        key(Cust0; "Posting Date", Type, Closed, "VAT Bus. Posting Group", "VAT Prod. Posting Group", Reversed) { }
        key(Cust1; Type, Closed, "VAT Bus. Posting Group", "VAT Prod. Posting Group", "Posting Date") { }
        key(Cust2; Type, Closed, "VAT Bus. Posting Group", "VAT Prod. Posting Group", "Tax Jurisdiction Code", "Use Tax", "Posting Date") { }
    }
}
