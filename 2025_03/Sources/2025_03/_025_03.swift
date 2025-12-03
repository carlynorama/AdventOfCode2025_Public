// The Swift Programming Language
// https://docs.swift.org/swift-book

@main
struct _025_03 {
    static let data = realData
    static func main() {
        let banks = data.split(separator: "\n").lazy.map({BatteryBank($0)})
        
        //partOne
//        print(banks.reduce(into: 0) { a, e in
//            a += e.findMaxValue()
//        })
        
        //partTwo
//        for bank in banks {
//            print(bank.findMegaMaxValue())
//        }
        
        //too low: 3121910778619
                print(banks.reduce(into: 0) { a, e in
                    a += e.findMegaMaxValue()
                })
    }
}
