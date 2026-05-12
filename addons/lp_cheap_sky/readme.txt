This is a very simple replacement for the built-in skybox system, meant
to improve performance on very low end devices.
It can also be used for other opaque background elements that need to
render last to avoid overdraw.

The built-in sky materials do render after the opaques. However, on very low
end devices they perform worse than a spatial material due to the
calculation of the UV coordinates (SKY_COORDS) in the sky shaders.

With this replacement system, the skybox is a mesh which already contains
the UV coordinates we need. The downside is that the mesh and its skybox
textures will need to be created by the user. An example Blender file is
included to show how to bake the textures for different types of meshes.

How to use
- Drop a prefab in the scene.

To create a new prefab from scracth:
- Create a mesh with radius = 1m and a texture and import them
- Create / modify shader to push vertices to the end of the depth range
(see example shaders and shader include file for this)
- Create a MeshInstance3D with the custom mesh, set the GeometryInstance
material override to a material using the custom texture, add the
spatial_background.gd script.
