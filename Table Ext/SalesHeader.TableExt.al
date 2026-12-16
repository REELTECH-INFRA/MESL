tableextension 50419 "SalesHeader Ext" extends "Sales Header"
{



    fields
    {

        // modify("Shortcut Dimension 1 Code")
        // {
        //     trigger onbeforeValidate()
        //     begin
        //         if (companyName = 'Mainstream Foundation') then begin

        //             if "Shortcut Dimension 1 Code" = '' then
        //                 error('Shortcut Dimension 1 Code must not be blank');
        //         end;

        //     end;

        // }
        // modify("Shortcut Dimension 2 Code")
        // {
        //     trigger onbeforeValidate()
        //     begin
        //         if (companyName = 'Mainstream Foundation') then begin

        //             if "Shortcut Dimension 2 Code" = '' then
        //                 error('Shortcut Dimension 2 Code must not be blank');
        //         end;

        //     end;

        // }
        // field(169; "Last Email Notif Cleared"; Boolean)
        // {
        //     CalcFormula = Lookup("O365 Document Sent History".NotificationCleared WHERE("Document Type" = FIELD("Document Type"),
        //                                                                                  "Document No." = FIELD("No."),
        //                                                                                  Posted = CONST(false),
        //                                                                                  "Created Date-Time" = FIELD("Last Email Sent Time")));
        //     Caption = 'Last Email Notif Cleared';
        //     FieldClass = FlowField;
        // }
        field(50001; "Declared Capacity (MW)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Declared Capacity (MWh)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Energy Generation (MWh)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "Energy Import (MWh)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "Transmission Loss Factor"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "Energy Consumption (KWh)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "Energy Consumption (MWh)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50008; "Contracted Capacity (MW)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50009; "Contracted Capacity (MWh)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50010; "Unutilised Energy (MWh)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }


    }


    keys
    {
        key(Cust0; "Document Type", "Combine Shipments", "Bill-to Customer No.", "Currency Code", "EU 3-Party Trade", "Dimension Set ID") { }
    }
}
