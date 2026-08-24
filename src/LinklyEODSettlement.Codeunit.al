codeunit 60000 "Linkly EOD Settlement"
{
    InherentEntitlements = X;
    InherentPermissions = X;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"LSC POS Transaction Events", 'OnBeforeTDCommandPressed', '', false, false)]
    local procedure OnBeforeTDCommandPressed(
        var POSTransaction: Record "LSC POS Transaction";
        EndOfDay: Boolean;
        var IsHandled: Boolean)
    begin
        if not EndOfDay then
            exit;
        Message('Testy, Successfuly hooked into the TD process');
    end;

}