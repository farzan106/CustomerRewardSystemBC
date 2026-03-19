report 50101 "Customer Reward Report"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultRenderingLayout = LayoutName;

    dataset
    {
        dataitem(Customer; Customer)
        {
            column(CustomerNo; "No.") { }
            column(CustomerName; Name) { }
            column(City; City) { }
            column(RewardPoints; RewardPoints) { }
            column(RewardLevel; "Reward Level") { }

            trigger OnPreDataItem()
            begin
                if RewardLevelFilter <> '' then
                    Customer.SetRange("Reward Level", '%1', RewardLevelFilter);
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
                    field(RewardLevelFilter; RewardLevelFilter)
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
            Type = RDLC;
            LayoutFile = 'CustomerRewardReport.rdl';
        }
    }

    var
        RewardLevelFilter: Code[20];
}