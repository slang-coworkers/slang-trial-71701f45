// Regression test for missing `threadGroupSize` in the reflection JSON of
// mesh and amplification entry points. These stages declare a `numthreads`
// attribute just like compute, and hosts (e.g. Metal 4 mesh pipelines) need
// the size from reflection, so it must be reported for them too.

//TEST:REFLECTION:-target spirv -no-codegen

struct Vertex
{
    float4 position : SV_Position;
};

[shader("mesh")]
[numthreads(32, 2, 1)]
[outputtopology("triangle")]
void meshMain(out vertices Vertex verts[3], out indices uint3 tris[1])
{
    SetMeshOutputCounts(3, 1);
}

[shader("amplification")]
[numthreads(4, 1, 2)]
void amplificationMain()
{
    uint payload = 0;
    DispatchMesh(1, 1, 1, payload);
}
