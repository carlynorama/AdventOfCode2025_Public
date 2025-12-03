
struct DialLite {
    var currentValue:Int
    var tickCount: UInt
    let range:ClosedRange<Int>
    
    mutating func update(_ another:DialLite) {
        currentValue = another.currentValue
        tickCount += another.tickCount
    }
}

enum SpinDirection {
    case clockwise
    case counterClockwise
}

extension SpinDirection {
    init(_ char:some StringProtocol) {
        switch char {
        case "L": self = .counterClockwise
        case "R": self = .clockwise
        default:
            fatalError("direction \(char) not defined.")
        }
    }
}

struct Instruction {
    let direction:SpinDirection
    let amount:Int
    
    var asValue:Int {
        direction == .clockwise ? amount : -amount
    }
}

extension Instruction {
    init(_ string:some StringProtocol) {
        self.direction = SpinDirection(string.prefix(1))
        guard let value = Int(string.dropFirst()) else {
            fatalError("instruction string did not contain an amount")
        }
        self.amount = value
    }
}



final class Dial {
    var currentIndex:Int
    let values: ClosedRange<Int>
    //let valuesArray:[Int]
    
    
    init(min:Int, max:Int, startPos: Int = 0) {
        self.values = min...max
        guard self.values.contains(startPos) else {
            fatalError("\(self.values) does not contain \(startPos)")
        }
        self.currentIndex = startPos - min
        //self.valuesArray = Array(self.values)
    }
    
    var min:Int {
        values.lowerBound
    }
    
    var max:Int {
        values.upperBound
    }
    
    var count:Int {
        values.count
    }
    
    var value:Int {
        value(for: currentIndex)
    }
    
    func value(for index:Int) -> Int {
        values[values.index(values.startIndex, offsetBy: index)]
    }
    
    func turn(instruction:Instruction) {
        turn(amount: instruction.asValue)
    }
    
    func turn(amount:Int) {
        
        let length = values.count
        let result = amount.quotientAndRemainder(dividingBy: length)
        print(result)
        currentIndex += result.remainder
        
        if currentIndex < 0 {
            currentIndex += length
        }
        if currentIndex > length-1 {
            currentIndex -= length
        }
    }
    
    func turnCountingThreshold(instruction:Instruction) -> Int {
        turnCountingThreshold(amount: instruction.asValue)
    }
    
    
    
    
    
    func turnCountingThreshold(amount:Int) -> Int {
        let length = values.count
        let startPos = currentIndex
        let result = amount.quotientAndRemainder(dividingBy: length)
        //print(amount, values)
        print(result)
        var zeroCount = Int((result.quotient).magnitude)
        
        currentIndex += result.remainder
        print("tmpIndex = \(currentIndex)")
        
        
        if currentIndex == 0 {
            zeroCount += 1
        } else if currentIndex < 0 {
            currentIndex += length
            if startPos != 0 {
                zeroCount += 1
            }
        }
        else if currentIndex >= length {
            currentIndex -= length
            zeroCount += 1
        }

        print("rolls over \(zeroCount) time(s).")
        return zeroCount
    }
}

