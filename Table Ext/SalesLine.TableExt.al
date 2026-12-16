tableextension 50422 "SalesLine Ext" extends "Sales Line"
{
    fields
    {
        field(50001; "Royalty %"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50002; "Royalty Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50003; "Post Royalty"; Boolean)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if "Post Royalty" then begin

                    SalesRcvSetup.Get();
                    if SalesRcvSetup."Post Royalty" then begin
                        if CustRec.Get("Sell-to Customer No.") then begin
                            if CustRec."Royalty %" <> 0 then
                                "Royalty %" := CustRec."Royalty %"
                            else
                                "Royalty %" := SalesRcvSetup."Royalty %";
                            "Royalty Amount" := "Line Amount" * ("Royalty %" / 100);
                            "Royalty Payable Account" := CustRec."Royalty Payable Account";
                            "Royalty COGS Account" := CustRec."Royalty COGS Account";
                        end;

                    end;
                end else begin
                    "Royalty %" := 0;
                    "Royalty Amount" := 0;
                    "Royalty Payable Account" := '';
                    "Royalty COGS Account" := '';
                end;
            end;
        }
        field(50004; "Royalty Payable Account"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account";
        }
        field(50005; "Royalty COGS Account"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account";
        }
    }


    keys
    {
        key(Cust0; "Document No.", "Line No.", "Document Type") { }
        key(Cust1; "Document Type", "Bill-to Customer No.", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", "Currency Code", "Document No.") { }
        key(Cust2; "Document Type", "Document No.", "Qty. Shipped Not Invoiced") { }
        key(Cust3; "Document Type", "Document No.", Type, "No.") { }
        key(Cust4; "Document Type", Type, "No.", "Variant Code", "Drop Shipment", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", "Location Code", "Shipment Date") { }
    }

    var
        SalesRcvSetup: Record "Sales & Receivables Setup";
        CustRec: Record Customer;
}
