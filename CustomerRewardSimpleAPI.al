query 50100 "Customer Reward Simple Query"
{
    QueryType = Normal;

    elements
    {
        dataitem(Customer; Customer)
        {
            column(CustomerNo; "No.") { }
            column(Name; Name) { }
            column(RewardPoints; RewardPoints) { }
            column(RewardLevel; "Reward Level") { }
        }
    }
}