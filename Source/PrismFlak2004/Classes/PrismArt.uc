class PrismArt extends Object abstract;
#exec TEXTURE IMPORT NAME=AmmoIcon FILE=Textures\AmmoIcon.tga GROUP=Art LODSET=0 MIPS=OFF UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP
#exec TEXTURE IMPORT NAME=Vent FILE=Textures\Vent.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=Box FILE=Textures\Box.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=Burst FILE=Textures\Burst.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=Gem FILE=Textures\Gem.tga ALPHA=1 GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=GunIcon FILE=Textures\GunIcon.tga GROUP=Art LODSET=0 MIPS=OFF UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP
#exec TEXTURE IMPORT NAME=Halo FILE=Textures\Halo.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=Plate FILE=Textures\Plate.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=Ray FILE=Textures\Ray.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=World FILE=Textures\World.tga GROUP=Art LODSET=3
#exec MESH IMPORT MESH=Quartz ANIVFILE=Models\Gem_a.3d DATAFILE=Models\Gem_d.3d LODSTYLE=2
#exec MESH ORIGIN MESH=Quartz X=0 Y=0 Z=0
#exec MESH SEQUENCE MESH=Quartz SEQ=All STARTFRAME=0 NUMFRAMES=1
#exec MESHMAP SCALE MESHMAP=Quartz X=0.1 Y=0.1 Z=0.2
#exec MESHMAP SETTEXTURE MESHMAP=Quartz NUM=0 TEXTURE=Gem

#exec MESH IMPORT MESH=QuartzCluster ANIVFILE=Models\Cluster_a.3d DATAFILE=Models\Cluster_d.3d LODSTYLE=2
#exec MESH ORIGIN MESH=QuartzCluster X=0 Y=0 Z=0
#exec MESH SEQUENCE MESH=QuartzCluster SEQ=All STARTFRAME=0 NUMFRAMES=1
#exec MESHMAP SCALE MESHMAP=QuartzCluster X=0.1 Y=0.1 Z=0.2
#exec MESHMAP SETTEXTURE MESHMAP=QuartzCluster NUM=0 TEXTURE=Gem

var FinalBlend Flash, Glass;
defaultproperties
{
    Begin Object Class=FinalBlend Name=RoseFlash
        Material=Texture'PrismFlak2004.Art.Burst'
        FrameBufferBlending=FB_Brighten
        ZWrite=False
        TwoSided=True
    End Object
    Flash=RoseFlash
    Begin Object Class=FinalBlend Name=QuartzGlass
        Material=Texture'PrismFlak2004.Art.Gem'
        FrameBufferBlending=FB_AlphaBlend
        ZWrite=True
        TwoSided=True
    End Object
    Glass=QuartzGlass
}



