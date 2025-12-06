//
//  operators.swift
//  2025_06
//
//  Created by Carlyn Maw on 12/5/25.
//

enum MathOperator {
    case plus
    case multiply
}

extension MathOperator {
    init(_ string: some StringProtocol) {
        switch string {
        case "+": self = .plus
        case "*": self = .multiply
        default: fatalError("undefined string")
        }
    }
    
    var operate:(Int, Int) -> Int {
        switch self {
        case .multiply: return { $0 * $1 }
        case .plus: return { $0 + $1 }
        }
    }
    
    var i:Int {
        switch self {
        case .multiply: return 1
        case .plus: return 0
        }
    }
    
}
