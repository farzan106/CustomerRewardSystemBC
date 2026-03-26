codeunit 50140 "Customer Rewards WebService"
{
    procedure GetCustomerRewardInfo(CustomerNo: Code[20]): Text
    var
        Customer: Record Customer;
        RewardsMgt: Codeunit "Customer Rewards Ext. Mgt";
        Result: Text;
    begin
        if not Customer.Get(CustomerNo) then
            exit('Customer not found');

        Result :=
            'Name: ' + Customer.Name + ', ' +
            'Points: ' + Format(Customer.RewardPoints) + ', ' +
            'Level: ' + RewardsMgt.GetRewardLevel(Customer.RewardPoints);

        exit(Result);
    end;
}