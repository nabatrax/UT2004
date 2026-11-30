
//==============================================================
// BWControlBinder
//
// Extends the native UT2004 controls menu to register
// Ballistic Weapons controls without requiring Ballistic.int.
//==============================================================

class BWControlBinder extends ControlBinder;

protected function LoadCustomBindings()
{
    local int i;
    local array<string> RegisteredClasses;
    local class<GUIUserKeyBinding> BindingClass;

    // Load standard custom bindings from .int files.
    Super.LoadCustomBindings();

    // Retrieve already registered key-binding classes.
    PlayerOwner().GetAllInt(
        "XInterface.GUIUserKeyBinding",
        RegisteredClasses
    );

    // Prevent duplicate Ballistic Weapons controls.
    for (i = 0; i < RegisteredClasses.Length; i++)
    {
        if (RegisteredClasses[i] ~=
            "BallisticV25.BallisticKeyBinding")
        {
            return;
        }
    }

    // Load the original Ballistic Weapons binding class.
    BindingClass = class<GUIUserKeyBinding>(
        DynamicLoadObject(
            "BallisticV25.BallisticKeyBinding",
            class'Class'
        )
    );

    // Register the Ballistic Weapons control definitions.
    if (BindingClass != None)
    {
        AddCustomBindings(BindingClass.default.KeyData);

        Log("Ballistic Weapons controls registered.",
            'BWControlSupport');
    }
    else
    {
        Log("Unable to load BallisticKeyBinding.",
            'BWControlSupport');
    }
}
