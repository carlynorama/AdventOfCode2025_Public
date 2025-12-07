public enum Direction:Hashable {
    case up
    case down
    case left
    case right
}

public extension Direction {
    init?(_ char:String.Element?) {
        switch char {
        case "U": self = .up
        case "D": self = .down
        case "L": self = .left
        case "R": self = .right
        case "<": self = .left
        case ">": self = .right
        case "^": self = .up
        case "V": self = .down
        case "v": self = .down
        default: return nil
        }
    }
    
    init?(_ char:(some StringProtocol)?) {
        switch char {
        case "U": self = .up
        case "D": self = .down
        case "L": self = .left
        case "R": self = .right
        case "<": self = .left
        case ">": self = .right
        case "^": self = .up
        case "V": self = .down
        case "v": self = .down
        default: return nil
        }
    }
    
    init?(_ byte:UInt8?) {
        switch byte {
        case 85: self = .up
        case 68: self = .down
        case 76: self = .left
        case 82: self = .right
        default: return nil
        }
    }
}

public extension Direction {
    var opposite:Direction {
        switch self {
        case .up: return .down
        case .down: return .up
        case .left:  return .right
        case .right:  return .left
        }
    }
    var turnCW:Direction {
        switch self {
            case .up: return .right
            case .down: return .left
            case .left:  return .up
            case .right:  return .down
        }
    }

    var turnCCW:Direction {
        //turnCW.opposite
        switch self {
            case .up: return .left
            case .down: return .right
            case .left:  return .down
            case .right:  return .up
        }
    }
}

public extension Direction {
    var text:String {
        switch self {
        case .up: return "up"
        case .down: return "down"
        case .left:  return "left"
        case .right:  return "right"
        }
    }

    var UInt8:UInt8 {
        switch self {
        case .up: return 112//"^"
        case .down: return 120//"V"
        case .left:  return 86//"<"
        case .right:  return 88//">"
        }
    }

    var asASCII:String.Element {
        switch self {
        case .up: return "^"
        case .down: return "V"
        case .left:  return "<"
        case .right:  return ">"
        }
    }
}