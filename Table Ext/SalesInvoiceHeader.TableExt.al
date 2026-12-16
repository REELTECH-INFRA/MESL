tableextension 50420 "SalesInvoiceHeader Ext" extends "Sales Invoice Header"
{
    fields
    {
        // field(169; "Last Email Notif Cleared"; Boolean)
        // {
        //     CalcFormula = Lookup("O365 Document Sent History".NotificationCleared WHERE("Document Type" = CONST(Invoice),
        //                                                                                  "Document No." = FIELD("No."),
        //                                                                                  Posted = CONST(true),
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
}
