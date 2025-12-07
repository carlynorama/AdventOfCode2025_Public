

extension GridPoint {
    static func shoelaceArea(points:[GridPoint]) -> Double {
        var sum = 0
        var looped = points 
        looped.append(points[0])
        let count = looped.count-1

        for i in 0..<count {
            sum = sum + ((looped[i].x * looped[i+1].y) - (looped[i+1].x * looped[i].y))
        }
        
        let area = (Double(sum))/2.0
        if area < 0 {
            return area * -1.0
        } else {
            return area
        }
    }
}
