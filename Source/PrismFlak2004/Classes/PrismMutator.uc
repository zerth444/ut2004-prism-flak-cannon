class PrismMutator extends Mutator;

function PreBeginPlay()
{
    Super.PreBeginPlay();
    if (Level.NetMode != NM_Standalone)
        AddToPackageMap();
}

function string GetInventoryClassOverride(string InventoryClassName)
{
    InventoryClassName = Super.GetInventoryClassOverride(InventoryClassName);
    if (InventoryClassName ~= "XWeapons.FlakCannon")
        return "PrismFlak2004.PrismCannon";
    if (InventoryClassName ~= "XWeapons.FlakAmmo")
        return "PrismFlak2004.PrismAmmo";
    return InventoryClassName;
}

function class<Weapon> GetDefaultWeapon()
{
    local class<Weapon> Result;

    Result = Super.GetDefaultWeapon();
    if (Result == class'FlakCannon')
        return class'PrismCannon';
    return Result;
}

function bool CheckReplacement(Actor Other, out byte bSuperRelevant)
{
    local xWeaponBase WeaponBase;
    local WeaponLocker Locker;
    local int Index;

    WeaponBase = xWeaponBase(Other);
    if (WeaponBase != None && WeaponBase.WeaponType == class'FlakCannon')
        WeaponBase.WeaponType = class'PrismCannon';

    Locker = WeaponLocker(Other);
    if (Locker != None)
        for (Index = 0; Index < Locker.Weapons.Length; Index++)
            if (Locker.Weapons[Index].WeaponClass == class'FlakCannon')
                Locker.Weapons[Index].WeaponClass = class'PrismCannon';

    if (Other.Class == class'FlakCannonPickup')
        return !ReplaceWith(Other, "PrismFlak2004.PrismPickup");
    if (Other.Class == class'FlakAmmoPickup' && ReplaceAmmo(FlakAmmoPickup(Other)))
        return false;
    return Super.CheckReplacement(Other, bSuperRelevant);
}

function bool ReplaceAmmo(FlakAmmoPickup Original)
{
    local PrismAmmoPickup Replacement;

    Replacement = Spawn(class'PrismAmmoPickup', Original.Owner, Original.Tag,
        Original.Location, Original.Rotation);
    if (Replacement == None)
        return false;
    Replacement.AmmoAmount = Original.AmmoAmount;
    Replacement.RespawnTime = Original.RespawnTime;
    Replacement.Event = Original.Event;
    if (Original.MyMarker != None)
    {
        Replacement.MyMarker = Original.MyMarker;
        Replacement.MyMarker.MarkedItem = Replacement;
        Original.MyMarker = None;
    }
    return true;
}

defaultproperties
{
    FriendlyName="Prism Flak Cannon"
    Description="Fire bouncing quartz shards or plant a crystal and shoot it to scatter shards."
    GroupName="PrismCannon"
}



