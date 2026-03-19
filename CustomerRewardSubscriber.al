codeunit 50120 "Customer Rewards Subscriber"
{
    [EventSubscriber(
        ObjectType::Table,
        Database::Customer,
        'OnAfterValidateEvent',
        'RewardPoints',
        true,
        true)]
    local procedure OnRewardPointsValidated(
        var Rec: Record Customer;
        var xRec: Record Customer;
        CurrFieldNo: Integer)
    var
        CustomerRewardsMgtExt: Codeunit "Customer Rewards Ext. Mgt";
    begin
        // Ensure value actually changed
        if Rec.RewardPoints <> xRec.RewardPoints then begin

            // Calculate new reward level
            Rec."Reward Level" :=
                CustomerRewardsMgtExt.GetRewardLevel(Rec.RewardPoints);

            // Save it to database
            Rec.Modify();
        end;
    end;
}