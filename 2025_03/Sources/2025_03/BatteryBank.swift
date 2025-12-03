//
//  BatteryBank.swift
//  2025_03
//
//  Created by Carlyn Maw on 12/3/25.
//


struct BatteryBank {
    let values:String
    //let chars:[Int]
}

extension BatteryBank {
    init(_ string: some StringProtocol) {
        self.values = String(string)
        //self.chars = BatteryBank.makeNumArray(from: string)
    }
    
    static func makeNumArray(from string: some StringProtocol) -> [Int] {
        let number = Int(string)!
        return Array(sequence(state: number,
            next: { return $0 > 0 ? ($0 % 10, $0 = $0/10).0 : nil }
                                  ).reversed())
    }
}

extension BatteryBank {
    
    func findMaxValue() -> Int {
        let array = values
       
        let max = Slice(base: array, bounds: array.startIndex..<array.index(before:array.endIndex)).max()!
        let maxIndex = array.firstIndex(of: max)!
        let startHere = array.index(after: maxIndex)
        let theRest = Slice(base: array, bounds: startHere..<array.endIndex)
        let secondValue = theRest.max()!
        
        return Int("\(max)\(secondValue)")!
    }
    
    func findMegaMaxValue() -> Int {
        let array = values
        let cellCount = 12
        
        var found = ""
        var tapeHead = values.startIndex
        for i in stride(from: cellCount, to: 0, by: -1) {
            let currentSlice = Slice(base: array, bounds: tapeHead..<array.index(array.endIndex, offsetBy: -i+1))
            let max = currentSlice.max()!
            
            let maxIndex = currentSlice.firstIndex(of: max)! //since this of a slice it works?
            //print(maxIndex)
            //print("found \(max) at \(maxIndex)")
            found.append(max)
            tapeHead = array.index(after: maxIndex)
        }
        //print(found)
        return Int(found)!
    }
    
//    static func maxVals<Element:Comparable>(from array:Array<Element>) -> (Element, Element){
//     
//        let max = Slice(base: array, bounds: array.startIndex..<array.index(before:array.endIndex)).max()!
//        let maxIndex = array.firstIndex(of: max)!
//        let startHere = array.index(after: maxIndex)
//        let theRest = Slice(base: array, bounds: startHere..<array.endIndex)
//        let secondValue = theRest.max()!
//        
//        return (max, secondValue)
//    }
}


