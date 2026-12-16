report 60002 "Posted Invoice(True-up)1"
{
    RDLCLayout = './Report/PostedInvoiceTrueup1.rdlc';
    WordLayout = './Report/PostedInvoiceTrueup1.docx';
    DefaultLayout = Word;

    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            column(DeclaredCapacityMW_SalesInvoiceHeader; "Sales Invoice Header"."Declared Capacity (MW)")
            {
            }
            column(DeclaredCapacityMWh_SalesInvoiceHeader; "Sales Invoice Header"."Declared Capacity (MWh)")
            {
            }
            column(EnergyGenerationMWh_SalesInvoiceHeader; "Sales Invoice Header"."Energy Generation (MWh)")
            {
            }
            column(EnergyImportMWh_SalesInvoiceHeader; "Sales Invoice Header"."Energy Import (MWh)")
            {
            }
            column(TransmissionLossFactor_SalesInvoiceHeader; "Sales Invoice Header"."Transmission Loss Factor")
            {
            }
            column(EnergyConsumptionKWh_SalesInvoiceHeader; "Sales Invoice Header"."Energy Consumption (KWh)")
            {
            }
            column(EnergyConsumptionMWh_SalesInvoiceHeader; "Sales Invoice Header"."Energy Consumption (MWh)")
            {
            }
            column(ContractedCapacityMW_SalesInvoiceHeader; "Sales Invoice Header"."Contracted Capacity (MW)")
            {
            }
            column(ContractedCapacityMWh_SalesInvoiceHeader; "Sales Invoice Header"."Contracted Capacity (MWh)")
            {
            }
            column(UnutilisedEnergyMWh_SalesInvoiceHeader; "Sales Invoice Header"."Unutilised Energy (MWh)")
            {
            }
            column(No_SalesInvoiceHeader; "Sales Invoice Header"."No.")
            {
            }
            column(BilltoCustomerNo_SalesInvoiceHeader; "Sales Invoice Header"."Bill-to Customer No.")
            {
            }
            column(BilltoName_SalesInvoiceHeader; "Sales Invoice Header"."Bill-to Name")
            {
            }
            column(BilltoName2_SalesInvoiceHeader; "Sales Invoice Header"."Bill-to Name 2")
            {
            }
            column(BilltoAddress_SalesInvoiceHeader; "Sales Invoice Header"."Bill-to Address")
            {
            }
            column(BilltoAddress2_SalesInvoiceHeader; "Sales Invoice Header"."Bill-to Address 2")
            {
            }
            column(BilltoCity_SalesInvoiceHeader; "Sales Invoice Header"."Bill-to City")
            {
            }
            column(BilltoContact_SalesInvoiceHeader; "Sales Invoice Header"."Bill-to Contact")
            {
            }
            dataitem("Sales Invoice Line"; "Sales Invoice Line")
            {
                column(Amount_SalesInvoiceLine; "Sales Invoice Line".Amount)
                {
                }
                column(Quantity_SalesInvoiceLine; "Sales Invoice Line".Quantity)
                {
                }
                column(UnitofMeasure_SalesInvoiceLine; "Sales Invoice Line"."Unit of Measure")
                {
                }
                column(Description_SalesInvoiceLine; "Sales Invoice Line".Description)
                {
                }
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
        LibraryRSA1: Codeunit "prPayrollProcessing1";
}

