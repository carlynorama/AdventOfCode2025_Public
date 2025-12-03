// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

//452 was too low

//pt 2: 3042 too low
//too high: 6851
//too high: 5856
@main
struct _025_01 {
    static let data = realData
    //static let length = 100
    
    
//
//    public static func extractInts(from string:some StringProtocol) -> [Int] {
//        string.components(separatedBy: CharacterSet.decimalDigits.inverted).compactMap({Int($0)})
//    }
    
    @MainActor static var dial = Dial(min: 0, max: 99, startPos: 50)
    
    
    static func main() {
        let instructions = data.split(separator:"\n").map({ Instruction($0)})
        var counter = 0
        for turn in instructions {
            print("----")
            print("instruction: \(turn.asValue)")
            counter += dial.turnCountingThreshold(instruction: turn)
            print("value & index: ",dial.value, dial.currentIndex)
        }
        print("----")
        print(counter)
        

        let counter2 = instructions.reduce(into: DialLite(currentValue: 50, tickCount: 0, range: 0...99)) { result, next in
            let tmp = turnWithThresholdTick(amount: next.asValue, from: result.currentValue, in:result.range)
            result.update(tmp)
        }
        
        print(counter2)
    }
    
    static func turnWithThresholdTick(amount:Int,
                                      from start:Int,
                                      in range:ClosedRange<Int>) -> DialLite {
        let length = range.count
        let startIndex = start - range.lowerBound
        var currentIndex = startIndex
        
        let values = amount.quotientAndRemainder(dividingBy: length)
        var zeroCount = values.quotient.magnitude
        
        currentIndex += values.remainder
        //print("tmpIndex = \(currentIndex)")
        
        if currentIndex == 0 {
            zeroCount += 1
        } else if currentIndex < 0 {
            currentIndex += length
            if startIndex != 0 {
                zeroCount += 1
            }
        }
        else if currentIndex >= length {
            currentIndex -= length
            zeroCount += 1
        }

        print("rolls over \(zeroCount) time(s).")
        let v = range[range.index(range.startIndex, offsetBy: currentIndex)]
        return DialLite(currentValue: v, tickCount: zeroCount, range: range)
    }
    
//
//    static func main() {
//        var currentNumber = 50
//        let max = 99
//        let min = 0
//        let range = Array(min...max)
//        //print(range)
//        let length = 100
//        var zeroClick = 0
//        // print(data)
//        let lines = data.split(separator:"\n")
//        //var dialValues:[Int] = []
//        for line in lines {
//            let direction = line.first!
//
//            var value = Int(line.dropFirst())!
//            //print(direction, value)
//            if value >= length {
//                //let oldValue = value
//                let newValues = value.quotientAndRemainder(dividingBy: length)
//                value = value % length//newValues.remainder
//                zeroClick += newValues.quotient
//                if newValues.remainder != value {
//                    fatalError("not the same \(newValues.remainder) and \(value)")
//                }
//                //print("r: \(newValues.remainder)")
//            }
//
//            
//                if direction == "L" {
//                    value = value * -1
//                }
//                
//                currentNumber = currentNumber + value
//                
//                if currentNumber < 0 {
//                    zeroClick += 1
//                    currentNumber = length + currentNumber
//                }
//                else if currentNumber > max {
//                    zeroClick += 1
//                    currentNumber = (currentNumber-length)
//                }
//                
//            //dialValues.append(currentNumber)
//            print(currentNumber)
//            
//       
//        }
//        print("---")
//        print(zeroClick)
//    }
}
//
//
