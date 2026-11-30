//==============================================================
// BWControlInteraction
//
// Temporarily substitutes the native controls menu during
// a Ballistic Weapons multiplayer session.
//==============================================================

class BWControlInteraction extends Interaction;

var string OriginalControlBindMenu;
var bool bMenuReplaced;

// Called when the interaction initializes.
event Initialized()
{
    OriginalControlBindMenu =
        class'UT2K4Tab_IForceSettings'.default.ControlBindMenu;

    class'UT2K4Tab_IForceSettings'.default.ControlBindMenu =
        "BWControlSupportV1.BWControlBinder";

    bMenuReplaced = true;

    Log("Original menu: "$OriginalControlBindMenu,
        'BWControlSupport');

    Log("Custom controls menu activated.",
        'BWControlSupport');
}

// Restore the original controls menu.
function RestoreControlMenu()
{
    if (!bMenuReplaced)
        return;

    if (class'UT2K4Tab_IForceSettings'.default.ControlBindMenu
        == "BWControlSupportV1.BWControlBinder")
    {
        class'UT2K4Tab_IForceSettings'.default.ControlBindMenu =
            OriginalControlBindMenu;
    }

    bMenuReplaced = false;

    Log("Original controls menu restored.",
        'BWControlSupport');
}

// Clean up when leaving or changing levels.
event NotifyLevelChange()
{
    RestoreControlMenu();

    Master.RemoveInteraction(self);
}

defaultproperties
{
    bActive=True
}