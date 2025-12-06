
public struct Coord:Hashable {
    public let location:GridPoint
    public let bearing:Direction
}

public extension Coord {
    init(_ l:GridPoint, _ b:Direction) {
        self.location = l
        self.bearing = b
    }
}
