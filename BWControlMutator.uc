
//==============================================================
// BWControlMutator
//
// Initializes Ballistic Weapons control support on clients.
//==============================================================

class BWControlMutator extends Mutator;

var bool bSpawnedIA;

simulated event Tick(float DT)
{
    local PlayerController PC;
    local int i;

    Super.Tick(DT);

    if (Level.NetMode == NM_DedicatedServer || bSpawnedIA)
        return;

    PC = Level.GetLocalPlayerController();

    if (PC == None || PC.Player == None)
        return;

    if (PC.Player.InteractionMaster == None)
        return;

    // Prevent duplicate interactions.
    for (i = 0; i < PC.Player.LocalInteractions.Length; i++)
    {
        if (BWControlInteraction(
            PC.Player.LocalInteractions[i]) != None)
        {
            bSpawnedIA = true;
            return;
        }
    }

    // Register the local interaction.
    if (PC.Player.InteractionMaster.AddInteraction(
        "BWControlSupportV1.BWControlInteraction",
        PC.Player) != None)
    {
        bSpawnedIA = true;

        Log("Client interaction initialized.",
            'BWControlSupport');
    }
}

defaultproperties
{
    bNetTemporary=True
    bAlwaysRelevant=True
    RemoteRole=ROLE_SimulatedProxy

    GroupName="BWControlSupport"
    FriendlyName="Ballistic Weapons Control Support"
    Description="Automatically registers Ballistic Weapons controls."
}
