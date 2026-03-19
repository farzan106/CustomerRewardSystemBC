report 50100 "Customer Balance Report"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultRenderingLayout = LayoutName;

    dataset
    {
        dataitem(Customer; Customer)
        {
            column(Name; Name) { }
            column(City; City) { }
            column(Balance; Balance) { }

            trigger OnPreDataItem()
            begin
                TotalBalance := 0;
            end;

            trigger OnAfterGetRecord()
            begin
                TotalBalance += Balance;
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Filter)
                {
                    field(CityFilter; Customer.City)
                    {
                        ApplicationArea = All;
                    }
                }
            }
        }
    }

    rendering
    {
        layout(LayoutName)
        {
            Type = Excel;
            LayoutFile = 'mySpreadsheet.xlsx';
        }
    }

    var
        TotalBalance: Decimal;
}