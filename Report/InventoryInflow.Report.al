report 50035 "Inventory Inflow"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Report/InventoryInflow.rdlc';

    dataset
    {
        dataitem("Item Ledger Entry"; "Item Ledger Entry")
        {
            DataItemTableView = WHERE ("Entry Type" = CONST (Purchase));
            RequestFilterFields = "Posting Date", "Global Dimension 1 Code";
            column(GlobalDimension1Code_ItemLedgerEntry; "Item Ledger Entry"."Global Dimension 1 Code")
            {
            }
            column(CostAmountActual_ItemLedgerEntry; "Item Ledger Entry"."Cost Amount (Actual)")
            {
            }
            column(DocumentNo_ItemLedgerEntry; "Item Ledger Entry"."Document No.")
            {
            }
            column(Description_ItemLedgerEntry; "Item Ledger Entry".Description)
            {
            }
            column(LocationCode_ItemLedgerEntry; "Item Ledger Entry"."Location Code")
            {
            }
            column(Quantity_ItemLedgerEntry; "Item Ledger Entry".Quantity)
            {
            }
            column(ItemNo_ItemLedgerEntry; "Item Ledger Entry"."Item No.")
            {
            }
            column(PostingDate_ItemLedgerEntry; Format("Item Ledger Entry"."Posting Date"))
            {
            }
            column(QBCode; QBCode)
            {
            }
            column(SharePointID; SharePointID)
            {
            }
            column(ReferenceID; ReferenceID)
            {
            }
            column(UnitofMeasureCode_ItemLedgerEntry; "Item Ledger Entry"."Unit of Measure Code")
            {
            }
            column(UnitCost; UnitCost)
            {
            }
            column(StockBalance; StockBalance)
            {
            }
            column(PageNo; CurrReport.PageNo)
            {
            }
            column(DateTime; CurrentDateTime)
            {
            }
            column(Picture; CompanyInfo.Picture)
            {
            }
            column(Filters; "Item Ledger Entry".GetFilters)
            {
            }
            column(SN; SN)
            {
            }
            column(Description; Description)
            {
            }

            trigger OnAfterGetRecord()
            begin
                if ItemRec.Get("Item Ledger Entry"."Item No.") then begin
                    QBCode := ItemRec."No. 2";
                    SharePointID := "Item Ledger Entry"."External Document No.";
                    ReferenceID := "Item Ledger Entry"."SRA No";
                    Description := ItemRec.Description;
                end else begin
                    QBCode := '';
                    ReferenceID := '';
                    Description := '';
                end;

                CompanyInfo.Get;
                CompanyInfo.CalcFields(Picture);

                SN := SN + 1;

                ValuEntry.SetRange("Item Ledger Entry No.", "Entry No.");
                if ValuEntry.Find('-') then begin
                    ValuEntry.CalcSums("Cost per Unit");
                    UnitCost := ValuEntry."Cost per Unit";
                end;
            end;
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
        ItemRec: Record Item;
        QBCode: Code[100];
        SharePointID: Code[50];
        ReferenceID: Code[50];
        UnitCost: Decimal;
        StockBalance: Decimal;
        CompanyInfo: Record "Company Information";
        SN: Integer;
        ValuEntry: Record "Value Entry";
        SRANo: Code[50];
        Description: Text[150];
}

