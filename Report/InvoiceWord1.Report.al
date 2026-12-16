report 60001 "Invoice-Word1"
{
    RDLCLayout = './Report/InvoiceWord1.rdlc';
    WordLayout = './Report/InvoiceWord1.docx';
    DefaultLayout = Word;

    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {
            column(SelltoCustomerNo_SalesHeader; "Sales Header"."Sell-to Customer No.")
            {
            }
            column(No_SalesHeader; "Sales Header"."No.")
            {
            }
            column(BilltoCustomerNo_SalesHeader; "Sales Header"."Bill-to Customer No.")
            {
            }
            column(BilltoName_SalesHeader; "Sales Header"."Bill-to Name")
            {
            }
            column(BilltoAddress_SalesHeader; "Sales Header"."Bill-to Address")
            {
            }
            column(BilltoCity_SalesHeader; "Sales Header"."Bill-to City")
            {
            }
            column(BilltoContact_SalesHeader; "Sales Header"."Bill-to Contact")
            {
            }
            column(ShipmentDate_SalesHeader; FORMAT("Sales Header"."Shipment Date"))
            {
            }
            column(OrderDate_SalesHeader; "Sales Header"."Order Date")
            {
            }
            column(DueDate_SalesHeader; FORMAT("Sales Header"."Due Date"))
            {
            }
            column(DeclaredCapacityMW_SalesHeader; "Sales Header"."Declared Capacity (MW)")
            {
            }
            column(DeclaredCapacityMWh_SalesHeader; "Sales Header"."Declared Capacity (MWh)")
            {
            }
            column(EnergyGenerationMWh_SalesHeader; "Sales Header"."Energy Generation (MWh)")
            {
            }
            column(EnergyImportMWh_SalesHeader; "Sales Header"."Energy Import (MWh)")
            {
            }
            column(TransmissionLossFactor_SalesHeader; "Sales Header"."Transmission Loss Factor")
            {
            }
            column(EnergyConsumptionKWh_SalesHeader; "Sales Header"."Energy Consumption (KWh)")
            {
            }
            column(EnergyConsumptionMWh_SalesHeader; "Sales Header"."Energy Consumption (MWh)")
            {
            }
            column(ContractedCapacityMW_SalesHeader; "Sales Header"."Contracted Capacity (MW)")
            {
            }
            column(ContractedCapacityMWh_SalesHeader; "Sales Header"."Contracted Capacity (MWh)")
            {
            }
            column(UnutilisedEnergyMWh_SalesHeader; "Sales Header"."Unutilised Energy (MWh)")
            {
            }
            column(Amount_SalesHeader; "Sales Header".Amount)
            {
            }
            column(VATRegistrationNo_SalesHeader; "Sales Header"."VAT Registration No.")
            {
            }
            column(SelltoPhoneNo_SalesHeader; "Sales Header"."Sell-to Phone No.")
            {
            }
            column(SelltoEMail_SalesHeader; "Sales Header"."Sell-to E-Mail")
            {
            }
            dataitem("Sales Line"; "Sales Line")
            {
                DataItemLink = "Document Type"=FIELD("Document Type"),
                               "Document No."=FIELD("No.");
                column(Description_SalesLine;"Sales Line".Description)
                {
                }
                column(UOM;"Sales Line"."Unit of Measure")
                {
                }
                column(Quantity_SalesLine;"Sales Line".Quantity)
                {
                }
                column(Amount_SalesLine;"Sales Line".Amount)
                {
                }
                column(TotalAmt;TotalAmt)
                {
                }
                column(AmiNWords;AmountInwords)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    "Sales Line".CALCSUMS("Sales Line".Amount);
                    TotalAmt := "Sales Line".Amount;
                    AmountTowords.ToWords(TotalAmt,'Naira','Kobo',0,'');
                end;
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        TotalAmt: Decimal;
        AmountTowords: Codeunit Library;
        AmountInwords: Text;
}

