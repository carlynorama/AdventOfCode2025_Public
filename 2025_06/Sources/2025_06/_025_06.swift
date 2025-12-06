// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

//10189959087258

@main
struct _025_06 {
    static let data = realData
    
    
    static func main() {
        partTwo()
        
    }
    
    static func partTwo() {
        //TODO: redo with zip? popping last? (when operators has a value?)
        //TODO: also, 2024 day 4 transpose code
        /*
         scan the operators row
         every sindex that isn't a space, add the sindex to an array
         for each sindex take vertical slices until all values are a space
         */
        var rows = data.split(separator: "\n").map( {String($0)})
        let operators = String(rows.popLast()!)
        
        let operatorIndexes = operators.indices(where: { $0 != " " })
        
        //let count = operators.count
        var totals:[Int] = []
        for idx in operatorIndexes.ranges {
            var foundInt = true
            var values:[Int] = []
            var cursor = idx.lowerBound
            while foundInt == true {
                var value = ""
                for row in rows {
                    if cursor < row.endIndex {
                        value.append(row[cursor])
                    } else {
                        break
                    }
                }
                if let n = Int(value.trimmingCharacters(in: .whitespaces)) {
                    //print("got it: \(n)")
                    values.append(n)
                    cursor = operators.index(after: cursor)
                } else {
                    //print("rejected it")
                    foundInt = false
                }
                
            }
            //print("\(idx): \(values)")
            let op = MathOperator(operators[idx])
            totals.append(values.reduce(op.i, op.operate))
        }
        
        //print(totals)
        print(totals.reduce(0, +))
    }

    static func partOne() {
        var rows = data.split(separator: "\n").compactMap( { $0.split(separator: " ", omittingEmptySubsequences: true)})
        let operators = rows.popLast()!.compactMap( { MathOperator($0) })
        print(rows)
        print(operators)
        let count = operators.count
        
        var totals:[Int] = []
        for i in 0..<count {
            var values:[Int] = []
            for row in rows {
                values.append(Int(row[i])!)
            }
            let op = operators[i]
            totals.append(values.reduce(op.i, op.operate))
        }
        
        print(totals)
        
        print(totals.reduce(0, +))
        
    }
}

extension String {
    func inserting(separator: String, every n: Int) -> String {
        var result: String = ""
        let characters = Array(self)
        for i in stride(from: 0, to: characters.count, by: n) {
            result += String(characters[i..<min(i+n, characters.count)])
            if i+n < characters.count {
                result += separator
            }
        }
        return result
    }
}
