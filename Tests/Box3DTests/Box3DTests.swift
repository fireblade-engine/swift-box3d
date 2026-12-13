import Box3D
import Testing

@Suite("Box3D Dependency Integration Tests")
struct Box3DTests {
    @Test("World Creation, Body Creation, Simulation Step, and Teardown")
    func testWorldCreationAndSimulation() throws {
        var worldDef = b3DefaultWorldDef()
        worldDef.gravity = b3Vec3(x: 0.0, y: -9.81, z: 0.0)

        let worldId = b3CreateWorld(&worldDef)
        #expect(b3World_IsValid(worldId))

        defer {
            b3DestroyWorld(worldId)
        }

        var groundBodyDef = b3DefaultBodyDef()
        groundBodyDef.position = b3Vec3(x: 0.0, y: -10.0, z: 0.0)
        let groundId = b3CreateBody(worldId, &groundBodyDef)
        #expect(b3Body_IsValid(groundId))

        var groundBox = b3MakeBoxHull(50.0, 10.0, 50.0)
        var groundShapeDef = b3DefaultShapeDef()
        let groundShapeId = b3CreateHullShape(groundId, &groundShapeDef, &groundBox.base)
        #expect(b3Shape_IsValid(groundShapeId))

        var bodyDef = b3DefaultBodyDef()
        bodyDef.type = b3_dynamicBody
        bodyDef.position = b3Vec3(x: 0.0, y: 10.0, z: 0.0)
        let bodyId = b3CreateBody(worldId, &bodyDef)
        #expect(b3Body_IsValid(bodyId))

        var dynamicBox = b3MakeCubeHull(1.0)
        var shapeDef = b3DefaultShapeDef()
        shapeDef.density = 1.0
        shapeDef.baseMaterial.friction = 0.3
        let dynamicShapeId = b3CreateHullShape(bodyId, &shapeDef, &dynamicBox.base)
        #expect(b3Shape_IsValid(dynamicShapeId))

        let initialPos = b3Body_GetPosition(bodyId)
        #expect(initialPos.y == 10.0)

        for _ in 0..<10 {
            b3World_Step(worldId, 1.0 / 60.0, 4)
        }

        let steppedPos = b3Body_GetPosition(bodyId)
        #expect(steppedPos.y < initialPos.y)
    }
}
