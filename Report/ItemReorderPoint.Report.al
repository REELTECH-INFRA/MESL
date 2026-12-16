report 50037 "Item Reorder Point"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Report/ItemReorderPoint.rdlc';

    dataset
    {
        dataitem(Item; Item)
        {
            DataItemTableView = SORTING ("No.") WHERE ("Reorder Point" = FILTER (<> 0), Blocked = CONST (false));
            RequestFilterFields = "No.", "Date Filter", "Item Category Code";
            column(No_Item; Item."No.")
            {
            }
            column(No2_Item; Item."No. 2")
            {
            }
            column(Description_Item; Item.Description)
            {
            }
            column(ItemCategoryCode_Item; Item."Item Category Code")
            {
            }
            column(ShelfNo_Item; Item."Shelf No.")
            {
            }
            column(NetChange_Item; Item."Net Change")
            {
            }
            column(BaseUnitofMeasure_Item; Item."Base Unit of Measure")
            {
            }
            column(ReorderPoint_Item; Item."Reorder Point")
            {
            }
            column(ReorderPoint; ReorderPoint)
            {
            }
            column(Picture; CompanyInfo.Picture)
            {
            }
            column(Filters; Item.GetFilters)
            {
            }
            column(OutRunPer; "Outrun%")
            {
            }

            trigger OnAfterGetRecord()
            begin
                if CompanyInfo.Get then
                    CompanyInfo.CalcFields(Picture);

                ReorderPoint := Item."Reorder Point" - Item."Net Change";
                if Item."Reorder Point" < Item."Net Change" then
                    CurrReport.Skip;

                if ((Item."Reorder Point" <> 0) and (Item."Net Change" <> 0)) then
                    "Outrun%" := Item."Reorder Point" / Item."Net Change" * 100;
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
        ReorderPoint: Decimal;
        CompanyInfo: Record "Company Information";
        "Outrun%": Decimal;
}

